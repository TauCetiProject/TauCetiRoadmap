# Roadmap: function-field leading terms, part I: the incomplete L-function of an abelian scheme as a fraction, two cells and the twisted length test

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group and the
rank and leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One input,
that the formula follows once one primary part of `Ш` is finite, is reached through the four parts of
FunctionFieldLeadingTerms, which write its route over the torus `𝕋_p = Spec 𝔽_p[T, T⁻¹]` over the prime
field; FunctionFieldLeadingTermsPartIV deduces it over every base through TransferToTheTorus. This first
part studies the incomplete L-function of an abelian scheme `A` over `𝕋_p` (the Euler product over the
closed points of the torus only, in the variable `z = p^(1−s)`) as a quotient of two polynomials with
constant term one, with its ghost components and its `ℓ`-adic reading at the integers `1 + ℓ^m`.

The headline theorems are these.

- *Rationality and independence of `ℓ` on every base.* If `X` is a separated scheme of finite type
  over a finite field `k`, `A` an abelian scheme over `X` and `ℓ` a prime other than the
  characteristic, the product over the closed points `x` of `det(1 − T^(deg x)·σ_x | V_ℓ A_x̄)⁻¹`, `σ_x`
  the geometric Frobenius of `κ(x)`, has rational coefficients independent of `ℓ`, is the series of a
  quotient of two polynomials over `ℚ` with constant term one, and is the alternating product of the
  characteristic polynomials of Frobenius on `H^i_c(X ⊗ k̄, V_ℓ A)`. On `𝕋_p` this is the formal
  library's class of rationality, here with no hypothesis.
- *The length of a twisted square.* For a map `d : P¹ → P²` of finite free `ℤ_ℓ`-modules with
  endomorphisms `F₁`, `F₂` such that `d F₁ = F₂ d`, for all large `m`, with `n = m²` and `z = 1 + ℓ^m`,
  the `ℓ`-adic length of the kernel of `1 − zF₁` on `ker(d mod ℓ^n)` minus that of `1 − zF₂` on
  `coker(d mod ℓ^n)` is the `ℓ`-adic valuation of `det(1 − zF₁)/det(1 − zF₂)`.
- *The étale twisted length test.* If `U` is a smooth affine curve over `𝔽_q`, `A` an abelian scheme
  over `U` and `ℓ ∤ q`, then for all large `m`, with `n = m²` and `z = 1 + ℓ^m`, the length of the
  kernel of `1 − z·Frob` on `H¹_c(U ⊗ 𝔽̄_q, A[ℓ^n])` minus that on `H²_c` is the `ℓ`-adic valuation of
  the incomplete L-function at `z`, namely `v_ℓ(a) + r·m` with `r` the order of vanishing at `z = 1`
  (`s = 1`) and `a` the leading coefficient in powers of `1 − z`.
- *The formal library's route.* The class of cells, a functorial two-term form with Frobenius of the
  finite-coefficient trace formula on `𝕋_p`, gives the class of the twisted length test on Selmer
  frames, and with the tame class and the Frobenius-polynomial hypothesis the L-fraction of every
  abelian scheme over `𝕋_p`.

It rests on NeronModelsAndHeightsPartII for the trace of the geometric Frobenius polynomial of a
fibre; on CrystalsAndSyntomicWindowsPartVI for frames, pockets and Selmer conditions; on
CrystalsAndSyntomicWindowsPartVII for families over windows; on AbelianDualityOnTori for lisse sheaves
and tameness; on DeligneWeightsAndPurity for the cohomological Euler product; and on
EtaleCohomologyFoundations for compact cohomology with finite and `ℓ`-adic coefficients and its
Frobenius. Fractions, leads, trace sums and L-fractions, in which the later parts of
FunctionFieldLeadingTerms state their leading-term statements for those families, are set up here.

## How to read the build

Layer 1 below is the algebra of fractions: ghost components, the determinant fraction `det(1 − X·A)`
with Newton's identity, leads and their `ℓ`-adic reading, descent of rationality, trace sums and
L-fractions of a group over a scheme, families over windows, and the two classes on the torus. Layer 2
sets up traces modulo `n`, functors with an operator, fibre and compact models and the class of cells,
the formal library's form of the finite-coefficient trace formula on `𝕋_p`, with the cells of a cut of
the torus for its instance. Layer 3 is the linear algebra of lattices and lengths over `ℤ_ℓ`: towers of
lattices, inversion costs, the length of a square, lengths for two cells and the length identity for
two-term complexes. Layer 4 builds the tower of `ℓ^n`-torsion of an abelian scheme over `𝕋_p`, its fibre
traces and the moment identity, proves rationality on the torus by the library's route, and proves
rationality and independence of `ℓ` on every base. Layer 5 is the twisted length test: operations on
frames, the wide frame of a condition, the comparison of Selmer frames with compact cohomology of the
`ℓ^n`-torsion, the class of the test with its instance, and the étale test on every open curve.

## Conventions

- **Numbering.** The family cites this part as `§N(x)`, which is the section with minor id `N` in
  the layer that holds it, with its clause letters: Layer 1 holds 1.1–1.5 (`§§1–5`), Layer 2 holds
  2.6–2.8 (`§§6–8`), Layer 3 holds 3.9–3.11 (`§§9–11`), Layer 4 holds 4.12–4.15 (`§§12–15`) and Layer 5
  holds 5.16–5.20 (`§§16–20`); so `§20(a)` is 5.20(a) and `§10(b)` is 3.10(b). The two unlabelled
  classes of `§7` are 2.7(f) (bounds) and 2.7(g) (bridge). `§21`, what the manuscript states, is the
  section on provenance below, and the id 21 is not used. The sections 3.22, 4.23 and 5.24 and the
  clauses 1.1(d), 3.10(c), 4.12(e), 4.13(b), 4.14(b) and 5.20(c) are general forms beside the
  statements they generalise, which follow from them. Section 2.25 constructs the cells that the
  instance of the class of cells (2.7(e)) uses. Sections 1.26 (trace sums and L-fractions) and 1.27
  (families over windows) hold the vocabulary in which 1.5 states the two classes; they stand before
  1.5 in the text.
- **Primes and rings.** `p` is a prime, `G_p = 𝔽_p[T, T⁻¹]` and `𝕋_p = Spec G_p`, the torus, with its
  two ends `v ∈ {0, ∞}` and the end maps `ι_v` (`T ↦ T` at `0`, `T ↦ T⁻¹` at `∞`) into `𝔽_p((T))`
  (NeronModelsAndHeights §1.1). `k_p` is the algebraic closure of `𝔽_p`, `a` its arithmetic
  Frobenius `x ↦ x^p` and `φ = a⁻¹` the geometric Frobenius; `G_p^g = k_p[T, T⁻¹]`, and `L_p^g` is
  the field of Laurent series over `k_p` returning under the coefficientwise `a` (equivalently,
  with coefficients in one finite subfield of `k_p`), with `φ` acting on coefficients; `c` denotes the
  base change `G_p → G_p^g` (CrystalsAndSyntomicWindows §1.1). Bases and their function fields are
  those of the Conventions of DivisorClassesOnSurfacesOverFiniteFieldsPartIII, and windows those of its
  §1.1, clause (c).
- **Groups.** A commutative group over a scheme (a commutative group object over it, separated and of
  finite type), a Cartesian arrow, a good group (smooth with geometrically connected fibres) and a dual
  pair are those of AbelianDualityAndLifting (its Conventions and §1.1). An *abelian scheme over
  `𝕋_p`* is a projective abelian scheme over `𝕋_p`, that is a good projective commutative group over
  `𝕋_p`, the formal library's abelian variety over `𝕋_p`; by AbelianDualityAndLifting §1.1, clause
  (a3), it is an abelian scheme in the sense of AbelianSchemesAndArithmeticModuli §A0.1, Tau Ceti's
  `TauCeti.AlgebraicGeometry.AbelianScheme`. Sections 4.23 and 5.24, and the general form 4.12(e), use
  abelian schemes in the latter sense, projective or not, over any base.
- **Sheaves.** Sheaves are abelian sheaves on Mathlib's small étale site
  (`AlgebraicGeometry.Scheme.smallEtaleTopology`), except in 2.6(b) and 3.9(b), which are stated on
  every site with a conservative set of points and applied to that site. For a commutative group `A`
  over `S` and `s : X → S`, `A_s` is the sheaf of points of
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, with sections, stalks (points over strict
  localisations) and pull-back maps. For a morphism `f : X → Y`, an *arrow over `f`* from a sheaf `B` on
  `Y` to a sheaf `M` on `X` is a map `f⁻¹B → M`, equivalently `B → f_*M` (SchemeAndStackFoundations
  §2.1); it has stalk maps `B_(f x̄) → M_x̄` and arrows compose. A sheaf is *lisse* in the sense of
  AbelianDualityOnTori §1.2, clause (a): its underlying sheaf of sets is a finite local system.
- **Fractions.** Fractions over a commutative ring, their product, inverse, maps, cross-equality,
  series, logarithmic derivative, ghost components `gh_n` and values over a field are defined in
  1.1(a), leads in 1.3(a), trace sums and the predicate `IsL(p, A, L)` (`L` is an L-fraction of `A` for
  `p`) in 1.26, and the abelian scheme and the generic triple of a family over a window
  (CrystalsAndSyntomicWindowsPartVII §1.10) in 1.27. For a power series `S` with constant term `1`
  over a ring, `gh_n(S)` is the coefficient of `X^n` in `X·S′·S⁻¹`, so that
  `gh_n(L) = gh_n(series of L)`.
- **Valuations and lengths.** `ℓ` is a prime and `v_ℓ` the `ℓ`-adic valuation on `ℤ_ℓ ∖ 0`
  (Mathlib `PadicInt.valuation`), on `ℚ_ℓ ∖ 0` (Mathlib `Padic.valuation`) and on `ℚ` (Mathlib
  `padicValRat`, `0` at `0`); `Padic.valuation_ratCast` says that the last is the second on the image
  of `ℚ`. For a group `H`, commutative or not, `len_ℓ(H) = v_ℓ(#H)` if `H` is finite and `0` otherwise
  (the Lean file's `ellLength`). For finite groups `len_ℓ` is additive on short exact sequences (the
  order of the middle term is the product of the outer orders) and `len_ℓ(H) = len_ℓ(ker f) +
  len_ℓ(f(H))` for a homomorphism `f` on `H`: for `A₃ → S₃ → C₂` the lengths are `0, 1, 1` at `ℓ = 2`
  and `1, 1, 0` at `ℓ = 3`. For an endomorphism `f` of a finite abelian group `H`,
  `len_ℓ(ker f) = len_ℓ(coker f)`; the order of the `ℓ`-primary part of a finite abelian group is
  `ℓ^(len_ℓ)`.
- **Frobenius.** Throughout, the Frobenius acting on points, Tate modules and cohomology is the
  geometric one, the inverse of the `q`-th power map, as in EtaleCohomologyFoundations §F.10.1. The
  trace `tr(A_x)` of a fibre over a finite field is the trace of its geometric Frobenius polynomial
  (NeronModelsAndHeightsPartII §1.1, clause (a)); for an elliptic curve `E` over `𝔽_q` with
  `#E(𝔽_q) = q + 1 − a` it is `a/q`, not `a` (the Check of 4.13).
- **Statuses.** A route marked T1 is complete from Mathlib, the pinned Tau Ceti, the cited sections of
  other roadmaps and earlier sections, each identity and inequality it uses written out. "Proved in
  the collection's Lean development" is said only of a statement that a declaration with a closed
  term proves in the assembly file of the formal library; it refers to the library's own objects in
  universe `0` (its own étale site and complexes), which no statement here identifies with the
  objects of these Conventions, and nothing was built for it. A *class* is a proposition stated as a
  definition; a section that assumes a class says so in its statement.
- **Names.** "Cells" are the two functors with an operator of 2.7, not the congruence cells of
  CrystalsAndSyntomicWindowsPartVII; the "probe" `1 + ℓ^m` of 5.16 is an integer, not the
  ring-theoretic probe of CrystalsAndSyntomicWindowsPartVI; the "window of the line" is the torus with
  its two ends, not a window of CrystalsAndSyntomicWindows; a "twist" is the endomorphism
  `id − z·Φ` of 5.16.
- **Acceptance test.** The Lean file states what the pinned libraries can carry of the headlines with
  a few simple definitions: the second headline, the length identity for two-term complexes over
  `ℤ_ℓ` (3.22, `ellLength_twoTerm`), which is also the linear algebra of the third, and the last
  equality of the third headline (5.24(c)), the `ℓ`-adic reading `v_ℓ(a) + r·m` of a lead (1.3(b),
  `Fraction.IsLead.valuation_eval_probe`); it defines fractions (`Fraction`), their values
  (`Fraction.eval`), leads (`Fraction.IsLead`) and the `ℓ`-adic length (`ellLength`) for them. The other
  headlines speak of the
  geometric Frobenius on Tate modules of the points of fibres, the compactly supported `ℓ`-adic
  cohomology of a scheme over a finite field with its Frobenius, functors on étale sheaves, pockets and
  frames, and the Frobenius polynomials of fibres, which the pinned libraries do not carry; its
  docstring names them.

## Layer 1: Fractions and the two classes on the torus

### 1.1 Fractions, series and ghost components

(a) *Definitions.* For a commutative ring `R`, a *fraction* `L` over `R` is a pair `(num, den)` in
`R[X]` with `num(0) = den(0) = 1` (the Lean file's `Fraction`). Fractions form a commutative monoid
under `L·M = (num_L num_M, den_L den_M)` with unit `1 = (1, 1)`; the *inverse* of `L` is
`L⁻¹ = (den, num)`, so that `L·L⁻¹` is cross-equal to `1` but not equal to it; fractions map along
ring maps coefficientwise; `L` and `M` are *cross-equal* if `num_L·den_M = num_M·den_L`; and the
fraction of a polynomial `P` with `P(0) = 1` is `(P, 1)`. The *series* of `L` is `num·den⁻¹ ∈ R⟦X⟧`
(`den` is a unit there, its constant term being `1`), its *logarithmic derivative* is
`(series of L)′·(series of L⁻¹)`, and its *ghost components* are `gh_n(L)`, the coefficient of `X^n` in
`X·(series of L)′·(series of L)⁻¹`, for `n ≥ 0`. Over a field `K`, the *value* of `L` at `x ∈ K` is
`L(x) = num(x)/den(x)`, read as `0` when `den(x) = 0` (the Lean file's `Fraction.eval`).

(b) Prove: `gh_0(L) = 0`; `gh_n(L·M) = gh_n(L) + gh_n(M)`; `gh_n(L⁻¹) = −gh_n(L)`; `gh_n(1) = 0`; `gh_n`
of a finite product is the sum; `gh_n(L mapped along f) = f(gh_n(L))`; `L` and `M` are cross-equal if
and only if their series are equal, and cross-equal fractions have equal ghost components; and
*Newton's recurrence*: with `s_j` the coefficients of the series of `L`,
`(n + 1)·s_(n+1) = Σ_(i+j=n) gh_(i+1)(L)·s_j` for every `n ≥ 0`.

- The series of `L` is a unit of `R⟦X⟧` with constant term `1`, and `L ↦ series of L` is a monoid
  homomorphism from fractions to units; `gh_n(L)` is the coefficient of `X^n` in Tau Ceti's
  `PowerSeries.xLogDeriv` of that unit. Tau Ceti's `PowerSeries.signedLogDerivCoeff n` is a different
  normalisation: `gh_(n+1)(L) = (−1)^n` times it.

(c) If `R` is a domain of characteristic zero and `gh_n(L) = gh_n(M)` for all `n > 0`, then `L` and
`M` are cross-equal.

(d) *General form of (c).* If `R` is a commutative ring in which multiplication by every positive
integer is injective (Mathlib `HasUniqueDiv`) and `gh_n(L) = gh_n(M)` for all `n > 0`, then `L` and
`M` are cross-equal. A domain of characteristic zero is such a ring, so (c) follows.

Route. (b) The series `S` of `L` satisfies `S·den = num` and `S(0) = 1`, so `S` is a unit and the
logarithmic derivative is `S′/S`. Multiplicativity, inverses, the unit and finite products are Tau
Ceti's `PowerSeries.xLogDeriv` (a monoid homomorphism into `Multiplicative R⟦X⟧`) with
`PowerSeries.signedLogDerivCoeff_mul`, `PowerSeries.signedLogDerivCoeff_inv`,
`PowerSeries.signedLogDerivCoeff_one` and `PowerSeries.signedLogDerivCoeff_prod`; `X·S′/S` has no
constant term; maps commute with derivative and inverse. Cross-equality: `num_L·den_M = num_M·den_L`
in `R[X] ⊂ R⟦X⟧` if and only if `num_L/den_L = num_M/den_M`, the denominators being units. The
recurrence is the coefficient of `X^(n+1)` in `X·S′ = (X·S′/S)·S`. (c) Both series have constant term
`1`; if they agree up to degree `n`, the recurrence gives
`(n + 1)(s_(n+1) − t_(n+1)) = Σ_(i+j=n) gh_(i+1)·(s_j − t_j) = 0`, and `n + 1 ≠ 0` in a domain of
characteristic zero. (d) With `P = X·S′/S`, equal for both series because their ghost components
agree in every degree (`gh_0 = 0`), both series solve `X·f′ = f·P` with constant term `1`, so they are
equal by Tau Ceti's `PowerSeries.eq_of_X_mul_derivative_eq_mul`, and the fractions are cross-equal by
(b). Status: (a) definitions; (b)–(d) T1. (OAI26lib, LFunctions/Defs.lean, the fractions, their maps,
cross-equality, series, logarithmic derivative, ghost components and values; LFunctions/Ghost.lean,
cross_iff, ghost_mul, ghost_inv, ghost_map, ghost_recurrence, cross_of_ghost.)

*Needs:* Tau Ceti `PowerSeries.xLogDeriv`, `PowerSeries.signedLogDerivCoeff_mul`,
`PowerSeries.signedLogDerivCoeff_inv`, `PowerSeries.signedLogDerivCoeff_one`,
`PowerSeries.signedLogDerivCoeff_prod`, `PowerSeries.eq_of_X_mul_derivative_eq_mul`; Mathlib
`Polynomial`, `PowerSeries`, `PowerSeries.derivative`, `HasUniqueDiv`.

**Checks.**

- *The sign of an Euler factor.* For `L = (1, 1 − aX)`, the fraction of `(1 − aX)⁻¹`, the series is
  `Σ a^j X^j` and `X·S′/S = Σ_(n≥1) a^n X^n`, so `gh_0 = 0` and `gh_n = a^n`; for `(1 − aX, 1)` it is
  `−a^n`. Reading Tau Ceti's `PowerSeries.signedLogDerivCoeff 1` as `gh_2` would give `−a²` instead
  of `a²`, and reading the coefficients of `S′/S` without the factor `X` would give the value `a` in
  degree `0`.
- *Newton's recurrence.* For `L = (1 + X, 1)`, `s₀ = s₁ = 1`, `s_j = 0` for `j ≥ 2` and
  `gh_n = (−1)^(n−1)`; at `n = 1` the recurrence reads `2·s₂ = gh₁s₁ + gh₂s₀ = 1 − 1 = 0`.
- *Characteristic zero is needed in (c).* Over `𝔽_p`, `(1 − X^p, 1)` has `X·S′ = −pX^p = 0`, so all
  ghost components vanish, and it is not cross-equal to `1`; `𝔽_p` is not a ring of (d) either,
  since `p·1 = 0`.
- *The inverse is not an inverse in the monoid.* `L = (1 − X, 1)` has `L·L⁻¹ = (1 − X, 1 − X)`, which is
  cross-equal to `1` and not equal to `(1, 1)`; a definition making fractions a group would have to
  pass to cross-equality classes.
- *The value at a pole.* Over `ℚ`, `L = (1, 1 − X)` has `L(1) = 1/0`, read as `0`, while `L(2) = −1`.

### 1.2 The determinant fraction of a matrix

For a square matrix `A` over a commutative ring `R` indexed by a finite type, the determinant fraction
`Det(A)` is the fraction of the polynomial `det(1 − X·A)`, Mathlib's `Matrix.charpolyRev`, whose
constant term is `1` (`Matrix.eval_charpolyRev`). Prove: for `t ∈ R`, `det(1 − X·A)` evaluated at `t`
is `det(1 − t·A)`; and `gh_n(Det(A)) = −tr(A^n)` for every `n > 0`.

- `Det(A)` maps along ring maps to the determinant fraction of the image matrix, is invariant under
  conjugation by invertible matrices and reindexing, and the determinant fraction of a block-diagonal
  matrix is the product of those of the blocks.

Route. Write `P = det(1 − X·A) = Σ c_r X^r` and `p_j = tr(A^j)`. RepresentationTheory/SchurWeyl §7.8
gives `r·c_r = −Σ_(j=1)^r c_(r−j)·p_j` for `r > 0` over every commutative ring (Tau Ceti
`Matrix.mul_coeff_charpolyRev_eq_neg_sum`); its power-series form is Tau Ceti's
`Matrix.mk_trace_pow_succ_mul_charpolyRev`: `(Σ_k tr(A^(k+1)) X^k)·P = −P′`. Since `P(0) = 1`,
`X·P′/P = −Σ_(j≥1) p_j X^j`, whose `X^n`-coefficient is `−tr(A^n)`. Evaluation at `t` is a ring map, and
ring maps commute with the determinant (Mathlib `RingHom.map_det`). Status: T1. (OAI26lib,
LFunctions/Det.lean; LinearAlgebra/DeterminantDerivative.lean.)

*Needs:* §1.1; RepresentationTheory/SchurWeyl §7.8; Mathlib `Matrix.charpolyRev`,
`Matrix.eval_charpolyRev`, `RingHom.map_det`; Tau Ceti `Matrix.mul_coeff_charpolyRev_eq_neg_sum`,
`Matrix.mk_trace_pow_succ_mul_charpolyRev`.

**Checks.**

- For the swap `A = [[0, 1], [1, 0]]`, `det(1 − XA) = 1 − X²`; `X·P′/P = −2X²/(1 − X²)`, so
  `gh₁ = 0 = −tr(A)` and `gh₂ = −2 = −tr(A²)`.
- For `A = [[0, 1], [0, 0]]`, `det(1 − XA) = 1` and every `tr(A^n) = 0`; for the empty matrix
  `Det(A) = 1` and every trace is `0`.
- *The sign of `X·A`.* For `A = (a)` the fraction `(1 + aX, 1)` of `det(1 + X·A)` has `gh₁ = a`, while
  `gh₁(Det(A)) = −a = −tr(A)`.

### 1.3 Leads and their `ℓ`-adic reading

Let `K` be a field.

(a) *Leads.* For `r ∈ ℤ` and `a ∈ K`, `(r, a)` is a *lead* of a fraction `L` over `K` (the Lean file's
`Fraction.IsLead`) if `num = (1 − X)^m·P` and `den = (1 − X)^n·Q` with `m, n ∈ ℕ`, `P(1) ≠ 0 ≠ Q(1)`,
`r = m − n` and `a = P(1)/Q(1)`: `L` has order `r` at `X = 1` and leading coefficient `a` in powers of
`1 − X`. Prove: every fraction over `K` has a lead; cross-equal fractions have the same leads, so a lead
is unique; in a lead, `a ≠ 0`; leads `(r, a)` of `L` and `(s, b)` of `M` give the lead `(r + s, ab)` of
`L·M` and `(−r, a⁻¹)` of `L⁻¹`; a lead maps along a field map to a lead of the image; and if `L`, `M` are
cross-equal and both denominators are nonzero at `x`, then `L(x) = M(x)`.

(b) Let `L` be a fraction over `ℚ_ℓ` with lead `(r, a)`. For all large `m`, `L(1 + ℓ^m) ≠ 0` and
`v_ℓ(L(1 + ℓ^m)) = v_ℓ(a) + r·m` (the Lean file's `Fraction.IsLead.valuation_eval_probe`). The same holds
for `L` over `ℚ` with `padicValRat`.

(c) If `P ∈ ℚ_ℓ[X]` is nonzero and `c ∈ ℚ_ℓ` is nonzero, there is `C ∈ ℕ` with `P(c(1 + ℓ^m)) ≠ 0` and
`v_ℓ(P(c(1 + ℓ^m))) ≤ C·m` for all large `m`.

Route. (a) `num(0) = den(0) = 1` makes `num` and `den` nonzero. Take `m`, `n` the multiplicities of `1`
as a root of `num`, `den` (Mathlib `Polynomial.rootMultiplicity` and
`Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`); the cofactors `P`, `Q` are not divisible
by `X − 1`, so `P(1) ≠ 0 ≠ Q(1)`, and this is a lead, with `a ≠ 0` as a quotient of nonzero values.
Products and inverses multiply and swap the factorisations. If `L`, `M` are cross-equal,
`num_L·den_M = num_M·den_L`; comparing the multiplicities of `1` on both sides gives `r_L = r_M`, and
after dividing by the common power of `1 − X` the values of the cofactors at `1` give `a_L = a_M`. A
lead of the same `L` is a lead of a fraction cross-equal to it, hence unique. For values,
`num_L(x)den_M(x) = num_M(x)den_L(x)`; divide. (b) At `z = 1 + ℓ^m`, `1 − z = −ℓ^m` has valuation `m`. As
`m → ∞`, `z → 1` `ℓ`-adically, so `P(z) → P(1) ≠ 0` and, once `|P(z) − P(1)| < |P(1)|`,
`v_ℓ(P(z)) = v_ℓ(P(1))`; likewise `Q`. Then `den(z) = (−ℓ^m)^n Q(z) ≠ 0`, `num(z) ≠ 0` and
`v_ℓ(L(z)) = m·m₀ + v_ℓ(P(1)) − n·m − v_ℓ(Q(1)) = v_ℓ(a) + r·m`, with `m₀` the multiplicity of `1` in
`num`. Over `ℚ` apply this to the image in `ℚ_ℓ` (`Padic.valuation_ratCast`). (c) `P = (X − c)^k·R` with
`R(c) ≠ 0`; `P(c(1 + ℓ^m)) = (cℓ^m)^k·R(c(1 + ℓ^m))` and, as in (b), `v_ℓ(R(c(1 + ℓ^m))) = v_ℓ(R(c))` for
large `m`, so the valuation is `k·m + k·v_ℓ(c) + v_ℓ(R(c))`, at most `(k + 1)·m` once
`m ≥ k·v_ℓ(c) + v_ℓ(R(c))`; take `C = k + 1`. Status: (a) a definition and T1; (b), (c) T1. (OAI26lib,
LFunctions/Defs.lean, IsLead; LFunctions/Lead.lean, exists_lead, mul, inv, unique_cross, eval_eq;
LFunctions/Padic.lean, IsLead.padic, padic_rat, padic_poly.)

*Needs:* §1.1; Mathlib `Polynomial.rootMultiplicity`,
`Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`, `Padic.valuation`,
`Padic.valuation_ratCast`, `padicValRat`.

**Checks.**

- `L = ((1 − X)², 1 − 2X)` over `ℚ` has lead `(2, −1)`; `L(1 + ℓ^m) = ℓ^(2m)/(−1 − 2ℓ^m)` and
  `−1 − 2ℓ^m` is prime to `ℓ` for every `ℓ` and `m ≥ 1`, so the valuation is `2m = v_ℓ(−1) + 2m`.
- *"For all large `m`" is needed.* `L = (1 − 3X, 1)` has lead `(0, −2)`; at `ℓ = 2`,
  `L(1 + 2^m) = −2(1 + 3·2^(m−1))`, of valuation `3` at `m = 1` and `1 = v₂(−2)` for every `m ≥ 2`.
- `L = (1 − 4X, 1)` at `ℓ = 3` has `a = −3`, and `L(1 + 3^m) = −3(1 + 4·3^(m−1))` has valuation `1` for
  every `m ≥ 1`: the term `v_ℓ(a)` is not always `0`.
- *The lead is read in powers of `1 − X`, not of `X − 1`.* `L = (1, 1 − X)`, the fraction of the second
  Check of 1.26, has lead `(−1, 1)`; writing `den = (X − 1)·(−1)` would give the leading coefficient
  `−1`, changing the sign that 1.5(b) is about. (1.26 and 1.5(b) are named by this Check only; the
  statements of this section do not use them.)

### 1.4 Descent of rationality

Let `i : K → E` be a map of fields.

(a) If `F ∈ K⟦X⟧` and the image of `F` in `E⟦X⟧` is the series of a fraction over `E`, then `F` is
the series of a fraction over `K`.

(b) If `E` has characteristic zero and `L` is a fraction over `E` with `gh_n(L) ∈ i(K)` for every
`n > 0`, there is a fraction `M` over `K` whose image along `i` is cross-equal to `L`.

Route. (a) PadicDifferentialEquationsAndRigidCohomology §RD.6.24 states: for fields `k ⊆ L` and
`f ∈ k⟦t⟧` with `f = P/Q` in `L⟦t⟧`, `P, Q ∈ L[t]`, `Q(0) = 1`, `f = P₀/Q₀` with `P₀, Q₀ ∈ k[t]`,
`Q₀(0) = 1`. Apply it to `i` (a field map is injective). `F(0) = 1` since its image has constant
term `num(0)/den(0) = 1`, so `P₀(0) = F(0)·Q₀(0) = 1` and `(P₀, Q₀)` is a fraction. (b) `K` has
characteristic zero (`i` is injective). The series `S` of `L` has `S(0) = 1` and, by 1.1(b),
`(n + 1)·s_(n+1) = Σ_(i+j=n) gh_(i+1)(L)·s_j`; by induction every `s_n` lies in `i(K)` (divide by
`n + 1`, the image of `n + 1 ∈ K`). So `S` is the image of some `F ∈ K⟦X⟧`; (a) gives `M` with series
`F`, and the image of `M` has series `S`, hence is cross-equal to `L` by 1.1(b). Status: T1. (OAI26lib,
LFunctions/Descend.lean, descend_series, descend.)

*Needs:* §1.1; PadicDifferentialEquationsAndRigidCohomology §RD.6.24.

**Checks.**

- Over `E = ℚ₁₁`, which contains a square root of `5` (`4² ≡ 5 mod 11`), let `α`, `β` be the roots of
  `X² − X − 1`. `L = ((1 − αX)²(1 − βX), 1 − αX)` has coefficients outside `ℚ`, and
  `gh_n(L) = −(α^n + β^n)` is an integer (a Lucas number); `M = (1 − X − X², 1)` over `ℚ` has image
  cross-equal to `L`.
- *Characteristic zero is needed in (b).* For `K = 𝔽_p ⊂ E = 𝔽_p(t)` and `L = (1 − tX^p, 1)`, every
  `gh_n(L)` is `0 ∈ K`, but the series `1 − tX^p` is the image of no series over `K`, so no `M` exists.

### 1.26 Trace sums and L-fractions

Let `U` be a scheme, `A` a commutative group over `U` and `F` a field. For a morphism of schemes
`x : Spec F → U`, the fibre `A_x = x^*A` is the pull-back of `A` along `x` (Mathlib
`CategoryTheory.Limits.pullback`), a commutative group over `Spec F` with a Cartesian arrow `A_x → A`
along `x`, and `tr(A_x) ∈ ℚ` is the trace of its geometric Frobenius polynomial when `F` is finite
(NeronModelsAndHeightsPartII §1.1, clause (a)).

(a) *Trace sums.* The *trace sum* of `A` over a finite field `F` is `Σ_x tr(A_x)`, the sum over all
morphisms of schemes `x : Spec F → U`, read as `0` when infinitely many terms are nonzero (Mathlib
`finsum`). For a prime `p` and a fraction `L` over `ℚ`, `L` is an *L-fraction of `A` for `p`*, written
`IsL(p, A, L)`, if for every `n > 0`, `gh_n(L)` is the trace sum of `A` over the Galois field of order
`p^n` (Mathlib `GaloisField p n`). In the variable `z = p^(1−s)` this is the incomplete L-function of
`A` over `U`, with no factor at points outside `U` (4.23(a), (d)).

(b) Prove: two L-fractions of `A` for `p` are cross-equal; and if `U` is quasi-compact and locally of
finite type over a finite field, the trace sum over every finite field is a finite sum.

Route. (b) Two L-fractions have equal ghost components in every positive degree, so they are
cross-equal by 1.1(c) over the domain `ℚ` of characteristic zero. A scheme quasi-compact and locally of
finite type over a finite ring has finitely many points with values in a finite field
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, clause (c)), so only finitely many `x` occur.
Status: (a) definitions; (b) T1. (OAI26lib, LFunctions/L.lean, traceSum, IsL.)

*Needs:* §1.1; NeronModelsAndHeightsPartII §1.1 (clause (a)); AbelianDualityAndLifting §1.1 (with
the commutative groups and Cartesian arrows of its Conventions);
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; Mathlib `finsum`, `GaloisField`,
`CategoryTheory.Limits.pullback`.

**Checks.**

- *The zero group.* For `A = U` with the trivial group law every fibre has the Frobenius polynomial `1`
  of degree `0` and trace `0`, so every trace sum is `0` and `L = 1` is an L-fraction, with lead
  `(0, 1)`.
- *One point with eigenvalue `1`.* `L = (1, 1 − X)` has series `Σ X^n`, `gh_n = 1` for `n > 0` and lead
  `(−1, 1)`: it has the ghost components of a group with one point over every `𝔽_(p^n)` and trace `1`
  there.
- *A constant elliptic curve over a point.* For `U = Spec 𝔽_p` and `E` with `#E(𝔽_p) = p + 1 − a` and
  Frobenius roots `α`, `β`, the only morphism `Spec 𝔽_(p^n) → Spec 𝔽_p` gives the trace sum
  `tr(E_(𝔽_(p^n))) = α^(−n) + β^(−n) = (α^n + β^n)/p^n`, and `(1 − (a/p)X + X²/p)⁻¹` is an L-fraction;
  the arithmetic convention would give `α^n + β^n` and the fraction `(1 − aX + pX²)⁻¹`, whose `gh₁ = a`
  is not the trace sum `a/p`.
- *Points are morphisms, not closed points.* For `U = Spec 𝔽_(p²)` over `𝔽_p` and `A = E × U`, there are
  no morphisms `Spec 𝔽_p → U` and two over `𝔽_(p²)`; the trace sum over `𝔽_p` is `0`, and the sum over
  closed points would give one term at every level.

### 1.27 Families over windows

Let `B` be a base with function field `K` and generic point `η : Spec K → X` (the curve of `B`), and
`w = (U, j)` a window of `B` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, clause (c)), with
`η_w : Spec K → U` the factorisation of `η` through `j`.

(a) *Families.* A *family* `f` over `w` is a family over `w` in the sense of
CrystalsAndSyntomicWindowsPartVII §1.10: a dual pair `(A, D, P)` over `U` whose abelian schemes `A`,
`D` are projective over `U` (AbelianDualityAndLifting §1.1, clauses (a3) and (b): these are the dual
pairs of the formal library); commutative groups `A_η`, `D_η` over `Spec K`; Néron models `N` of `A_η`
and `M` of `D_η` (NeronModelsAndHeights §2.2, clause (a)), each a commutative group over the curve of
`B` with a Cartesian arrow from the generic group along `η`; and Cartesian arrows `A → N` and `D → M`
along `j`. The *abelian scheme of the family* is `A_f = A`. A family *over the window of the line* over
`𝔽_p` is a family over the window of `Line_p` (NeronModelsAndHeights §1.1, clause (b)), whose open is
`𝕋_p`.

(b) Prove: `A_f` is an abelian scheme over `U`, and for the window of the line an abelian scheme over
`𝕋_p` in the sense of the Conventions. The *generic triple* of the family is `(A_η, D_η, P_η)`, where
`a_η : A_η → A` and `d_η : D_η → D` are the unique Cartesian arrows along `η_w` whose composites with
the arrows `A → N`, `D → M` are the arrows of the Néron models, and `P_η` is the pull-back of `P` along
`a_η × d_η`; that these arrows exist and are unique, and that `A_η` and `D_η` are in duality by `P_η`,
is the theorem of CrystalsAndSyntomicWindowsPartVII §1.10.

Route. (b) By the definition of a family, `A_f = A` is an abelian scheme of a dual pair over `U` and
is projective over `U`. For the window of the line `U = 𝕋_p`, and a projective abelian scheme over
`𝕋_p` is what the Conventions call an abelian scheme over `𝕋_p`. Status: (a) definitions; (b) T1.
(OAI26lib, DualAbelianFamily.lean, Family, aη, dη, Pη, isDual.)

*Needs:* CrystalsAndSyntomicWindowsPartVII §1.10; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1;
AbelianDualityAndLifting §1.1 (clauses (a3) and (b), with the Cartesian arrows of its Conventions);
NeronModelsAndHeights §1.1 (clause (b)) and NeronModelsAndHeights §2.2 (clause (a)).

**Checks.**

- *The zero family.* `A = D = U` with `P = 0` is a dual pair (every fibre is the zero abelian variety,
  dual to itself), `A_η = D_η = Spec K`, and the curve of `B` with its identity is a Néron model of the
  zero group; the family exists over every window and `A_f` is the zero abelian scheme, whose trace sums
  vanish (Check of 1.26).
- *A constant elliptic curve.* For an elliptic curve `E` over `𝔽_p`, `E × 𝕋_p` with its dual (itself,
  by the principal polarisation), `E_η = E × Spec 𝔽_p(T)` and the Néron model `E × ℙ¹` gives a family over
  the window of the line, with `A_f = E × 𝕋_p`.

### 1.5 The two classes on the torus

(a) *The class of rationality on the torus*: for every prime `p` and every family `f` over the window
of the line over `𝔽_p` (1.27; its open is `𝕋_p`, NeronModelsAndHeights §1.1), there is a fraction `L`
over `ℚ` with `IsL(p, A_f, L)` (1.26), where `A_f` is the abelian scheme of the family. That is, the
ghost components of `L` are, for `n > 0`, the sums over the `𝔽_(p^n)`-points `x` of the torus of
`tr(A_x)`, the trace of the geometric Frobenius polynomial of the fibre (NeronModelsAndHeightsPartII
§1.1), the ghost components of the incomplete L-function over the torus in the variable `z = p^(1−s)`
(4.15(b), 4.23).

(b) *The class of the sign on the torus*: for every prime `p`, every abelian scheme `A` over `𝕋_p`,
every fraction `L` over `ℚ` with `IsL(p, A, L)` and every lead `(r, a)` of `L`, `a > 0`.

Status: (a) and (b) are statements (classes). The first is proved in 4.15(a), given the tame class,
the class of cells and the Frobenius-polynomial hypothesis, and in 4.23(d) with no hypothesis. The
second is stated here and proved in FunctionFieldLeadingTermsPartIV; in the collection's Lean its
instance is closed in the assembly file from five classes. (OAI26lib, LFunctions/Special.lean,
GmRational, GmSign; Assembly/BirchSwinnertonDyer.lean, GmSign.functionBSD, GmRational.functionBSD.)

*Needs:* §§1.3, 1.26 and 1.27; NeronModelsAndHeights §1.1; NeronModelsAndHeightsPartII
§1.1; AbelianDualityAndLifting §1.1.

**Checks.**

- *The zero abelian scheme.* For `A = 𝕋_p` with the trivial group law every `tr(A_x)` is `0`, so
  `IsL(p, A, L)` says that every `gh_n(L)`, `n > 0`, vanishes, that is (1.1(c)) that `L` is cross-equal
  to `1`, whose lead is `(0, 1)`; (b) holds.
- *A constant elliptic curve.* Let `E` over `𝔽_p` have `#E(𝔽_p) = p + 1 − a` and Frobenius roots `α`,
  `β` (`α + β = a`, `αβ = p`), and `A = E × 𝕋_p`. For `x ∈ 𝕋_p(𝔽_(p^n))`, `tr(A_x) = α^(−n) + β^(−n) =
  (α^n + β^n)/p^n`, so the trace sum is `(p^n − 1)(α^n + β^n)/p^n`. The fraction
  `L = (1 − (a/p)X + X²/p, 1 − aX + pX²)` has exactly these ghost components. Its numerator and
  denominator take the values `#E(𝔽_p)/p` and `#E(𝔽_p)` at `1`, both positive, so its lead is
  `(0, 1/p)` and `a = 1/p > 0`. For `p = 2` and `y² + xy = x³ + x² + 1` (two points, `a = 1`),
  `L = (1 − X/2 + X²/2, 1 − X + 2X²)` and `gh₁(L) = 1/2 = tr(E)`, the unique point of `𝕋₂(𝔽₂)` being
  `T = 1`.

### Examples

- The fractions `(1 − aX)^(±1)` and the determinant fraction of a diagonal matrix
  `diag(a₁, …, a_d)`, `∏(1 − a_iX)`, with ghost components `−Σ a_i^n`.
- The L-fraction of a constant elliptic curve over `𝕋_p`, with lead `(0, 1/p)`, and the family
  `E × 𝕋_p` over the window of the line that carries it.

### Dependencies

1.1 needs only Mathlib's polynomials and power series and Tau Ceti's logarithmic derivative of unit
power series; 1.2 needs 1.1, RepresentationTheory/SchurWeyl §7.8 and Tau Ceti's Newton identities for
`charpolyRev`; 1.3 needs 1.1 and Mathlib's root multiplicities and `p`-adic valuations; 1.4 needs 1.1
and PadicDifferentialEquationsAndRigidCohomology §RD.6.24; 1.26 needs 1.1, NeronModelsAndHeightsPartII
§1.1 (clause (a), the trace of a fibre), AbelianDualityAndLifting §1.1 (commutative groups and Cartesian arrows) and
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (finiteness of points); 1.27 needs
CrystalsAndSyntomicWindowsPartVII §1.10 (families over a window, their generic arrows and the duality
of the generic groups), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (windows),
AbelianDualityAndLifting §1.1 (clauses (a3) and (b), dual pairs) and NeronModelsAndHeights §1.1
(clause (b), the window of the line) and NeronModelsAndHeights §2.2 (clause (a), Néron models); 1.5
needs 1.3, 1.26, 1.27, NeronModelsAndHeights §1.1 (the torus and its window),
NeronModelsAndHeightsPartII §1.1 (the trace of a fibre) and AbelianDualityAndLifting §1.1 (abelian
schemes).

## Layer 2: Traces modulo `n`, functors with an operator and two cells

### 2.6 Traces modulo `n` and functors with an operator

(a) An abelian group `H` is *killed by `n`* if `n·x = 0` for all `x`; it is *`ℤ/n`-free* if some
`ℤ/n`-module structure makes it finite and free. For an additive endomorphism `f` of `H`,
`tr_n(f) ∈ ℤ/n` is the trace (Mathlib `LinearMap.trace`) of `f` for the `ℤ/n`-module structure if `H`
admits one, and `0` otherwise. Prove: a group killed by `n` has exactly one `ℤ/n`-module structure
(Mathlib `AddCommGroup.zmodModule`; the action factors through `ℤ → ℤ/n`); `tr_n` is additive,
invariant under conjugation by additive isomorphisms of `ℤ/n`-free groups, satisfies
`tr_n(fg) = tr_n(gf)` for additive `f`, `g` between two `ℤ/n`-free groups, and on `(ℤ/n)^I`, `I` finite,
is the matrix trace.

(b) Let `S` be a site with a conservative set of points: a category with a Grothendieck topology
(Mathlib `CategoryTheory.GrothendieckTopology`) and a set of points of it (Mathlib
`CategoryTheory.GrothendieckTopology.Point`) whose fibre functors jointly reflect isomorphisms (Mathlib
`CategoryTheory.ObjectProperty.IsConservativeFamilyOfPoints`), the stalk of a sheaf at a point being its
fibre there (Mathlib `CategoryTheory.GrothendieckTopology.Point.sheafFiber`); so a sheaf whose stalks
are all killed by `n` is killed by `n`, and exactness is tested on stalks. A *functor with an operator* on `S`
assigns to each abelian sheaf `A` on `S` an abelian group `D(A)`, to each map `f : A → B` an additive
map `D(f)`, additively in `f`, with `D(id) = id` and `D(fg) = D(f)D(g)`, and to each `A` an endomorphism
`φ_A` of `D(A)` with `φ_B D(f) = D(f) φ_A`; its `r`-th iterate at `A` is `φ_A^r`. A sheaf `A` on `S` is
*lisse* if its underlying sheaf of sets is locally constant with finite values (Tau Ceti
`CategoryTheory.Sheaf.IsLocallyConstantIn`, the values being finite sets); it is *lisse of exponent
`n`* if it is lisse with every stalk killed by `n`, and *locally `ℤ/n`-free* if it is lisse with every
stalk `ℤ/n`-free. `D` is *good at `n`* if `D(A)` is finite for every `A` lisse of exponent `n` and `D`
takes every short exact sequence of such sheaves to a short exact sequence. The small étale site of a
scheme, with the points given by geometric points at separable closures of the residue fields (Mathlib
`AlgebraicGeometry.Scheme.pointSmallEtale`, conservative by
`AlgebraicGeometry.Scheme.isConservativeFamilyOfPoints_pointSmallEtale'`), is such a site, on which
lisse is the notion of AbelianDualityOnTori §1.2, clause (a); 2.7, 2.25 and Layers 4 and 5 use this
case for `𝕋_p`.

Route. Definitions; the properties of `tr_n` are Mathlib's `LinearMap.trace` facts transported along
the unique module structure. Status: T1 (definitions and their elementary properties). (OAI26lib,
CompactSupportCohomology/ZTrace.lean, Kill, ZFree, ztr; CompactSupportCohomology/Obs.lean, Obs,
LisseMod, LocalFree, Good; CompactSupportCohomology/CellTrace.lean, iter.)

*Needs:* AbelianDualityOnTori §1.2 (clause (a)); Mathlib `LinearMap.trace`,
`AddCommGroup.zmodModule`, `CategoryTheory.GrothendieckTopology.Point`,
`CategoryTheory.GrothendieckTopology.Point.sheafFiber`,
`CategoryTheory.ObjectProperty.IsConservativeFamilyOfPoints`,
`AlgebraicGeometry.Scheme.smallEtaleTopology`, `AlgebraicGeometry.Scheme.pointSmallEtale`,
`AlgebraicGeometry.Scheme.isConservativeFamilyOfPoints_pointSmallEtale'`; Tau Ceti
`CategoryTheory.Sheaf.IsLocallyConstantIn`.

**Checks.**

- The identity of `(ℤ/n)^r` has `tr_n = r mod n`; the swap of `(ℤ/2)²` has `tr₂ = 0`.
- *The junk value.* `ℤ/4` is not killed by `2`, so `tr₂` of every endomorphism of `ℤ/4` is `0`;
  `ℤ/4 ⊕ ℤ/2` is killed by `4` but is not `ℤ/4`-free, so `tr₄` of its identity is `0`, while a trace
  taken on a set of generators would give `2`.
- *The points are conservative.* On the small étale site of `Spec k_p` with the empty set of points the
  constant sheaf `ℤ/ℓ²` would be lisse of exponent `ℓ`, while global sections, a functor good at every
  `n` there, take it to `ℤ/ℓ²`, not killed by `ℓ`. With its one geometric point, a conservative set, the
  stalk `ℤ/ℓ²` is not killed by `ℓ`, and the sheaf is lisse of exponent `ℓ²` only.
- *Goodness is exactness on lisse sheaves.* On the same site with its point, `A ↦ A[ℓ]` with the
  identity operator is good at `ℓ` but not at `ℓ²`: it takes `0 → ℤ/ℓ → ℤ/ℓ² → ℤ/ℓ → 0` to
  `ℤ/ℓ → ℤ/ℓ → ℤ/ℓ` with zero second map, which is not short exact.

### 2.7 Two cells, fibre and compact models, and the class of cells

Let `p`, `ℓ` be primes and `A` an abelian sheaf on the small étale site of `𝕋_p`.

(a) For `r ∈ ℕ`, `Fix(p, r)` is the set of `k_p`-points `x : Spec k_p → 𝕋_p` with `x∘Spec(φ^r) = x`
(points fixed by the `r`-th power of geometric Frobenius).

(b) A *fibre model* of `A` at `x ∈ Fix(p, r)` is a sheaf `M` on the small étale site of `Spec k_p`, an
arrow `i : A → M` over `x` that is bijective on every stalk, and an arrow `F : M → M` over
`Spec(φ^r)` with `F∘i = i`. Its *fibre trace at level `k`* is `tr_(ℓ^k)` of the map `F` induces on
`H⁰(M)`, the global sections.

(c) A *compact model* of `A` is `(B, F, i)` where `B` is a pocket over the geometric torus and its two
ends (CrystalsAndSyntomicWindowsPartVI §1.1, clause (e): a sheaf `B_U` on `Spec G_p^g`, sheaves `B_v`
on `Spec L_p^g` and restriction arrows over the ends), with compact cohomology `H^j_c(B)`, the
cohomology of its compact complex (the fibre of the restriction from `B_U` to the ends); `F : B → B`
a map of pockets; and `i : A → B_U` an arrow, such that `i` lies over `Spec c` and is bijective on
stalks, `F_U` lies over `Spec φ` with `F_U∘i = i`, `B` pulls along the two ends (AbelianDualityOnTori
§1.3, clause (a): its restriction arrows are bijective on stalks), and each `F_v` lies over `Spec φ`
on `L_p^g`.

(d) *Cells for `(p, ℓ)`* are: two functors with an operator `C₁`, `C₂` on the small étale site of
`𝕋_p`, good at `ℓ^k` for every `k`, with `C_i(A)` `ℤ/ℓ^k`-free whenever `A` is locally `ℤ/ℓ^k`-free; an
additive `d_A : C₁(A) → C₂(A)`, natural in `A` and commuting with the operators; and, for every `k`:
- (present) for `A` lisse of exponent `ℓ^k` and every compact model `(B, F, i)` of `A`, maps
  `e : H¹_c(B) → C₁(A)` and `q : C₂(A) → H²_c(B)` with `0 → H¹_c(B) → C₁(A) → C₂(A) → H²_c(B) → 0`
  exact (maps `e`, `d_A`, `q`), `e∘H¹(F) = φ∘e` and `q∘φ = H²(F)∘q`;
- (vanish) for such `A` and `(B, F, i)`, `H^j_c(B) = 0` for `j ≠ 1, 2`; (finite) every `H^j_c(B)` is
  finite;
- (fixed) `Fix(p, r)` is finite for `r > 0`;
- (trace) for `A` locally `ℤ/ℓ^k`-free, `r > 0` and a fibre model `M_x` of `A` at each
  `x ∈ Fix(p, r)`: `Σ_(x ∈ Fix(p, r))` (fibre trace of `M_x` at level `k`)
  `= −tr_(ℓ^k)(φ^r on C₁(A)) + tr_(ℓ^k)(φ^r on C₂(A))`.

(e) *The class of cells*: for all primes `p`, `ℓ` with `ℓ ≠ p`, cells for `(p, ℓ)` exist.

(f) *The bounds class*, stated here only. For a sheaf `A` on `Spec G_p^g`, `P_A` is the pocket of `A`
and its pull-backs along the two ends to `Spec k_p((X))`, the field of all Laurent series. The class
says: for primes `ℓ ≠ p`, `j ∈ ℕ` and `A` lisse of exponent `ℓ^j` on `Spec G_p^g`, (i) every `Hⁱ(A)`,
`i ∈ ℤ`, is finite; (ii) `Hⁱ(A) = 0` for `i ≠ 0, 1`; (iii) every `Hⁱ_c(P_A)` is finite; (iv)
`Hⁱ_c(P_A) = 0` for `i ≠ 1, 2`; (v) for `0 → A → B → C → 0` exact with terms lisse of exponent `ℓ`,
`H²_c(P_B) → H²_c(P_C)` is onto.

(g) *The bridge class*, stated here only. A *witness* for a finite `g : V → U` and an abelian group `R`
is a pair `w = (A, e)` of a sheaf `A` on `U` and an arrow `e` over `g` from `A` to the constant sheaf
`R` on `V` that maps each stalk `A_x̄` bijectively to the maps from the geometric points of `V` over
`x̄` to `R`. The class asserts isomorphisms `s`, `b` in every degree `i ∈ ℤ` with:
1. `s_w : Hⁱ(U, A) ≅ Hⁱ(V, R)` for every finite `g`, `R` and witness `w`;
2. `s_(w′)∘Hⁱ(a) = ψ_*∘r^*∘s_w` for a witness `w′ = (A′, e′)` of `g′ : V′ → U′` and `R′`, a map
   `a : A → A′`, a morphism `r : V′ → V` and an additive `ψ : R → R′` with `e′∘a = ψ∘r^*∘e`;
3. for `k` algebraically closed, `U` affine with an open immersion `j_U : U → P` into a connected `P`
   smooth of relative dimension `1`, separated and quasi-compact over `k`, whose complement is two
   distinct `k`-points `x_0`, `x_∞`; for each `v ∈ {0, ∞}` a disk `d_v : Spec k⟦X⟧ → P` with centre
   `x_v` that is standard in a chart (*the chart condition*: for some scheme `Y`, morphism `h : P → Y`
   and open immersion `c : 𝔸¹_k → Y`, `h∘d_v` is `c` composed with the formal disk
   `Spec k⟦X⟧ → 𝔸¹_k` at the origin, given by `k[X] → k⟦X⟧`) and a morphism `t_v : Spec k((X)) → U`
   with `j_U∘t_v` equal to `d_v` composed with the puncture `Spec k((X)) → Spec k⟦X⟧`; a finite
   `f : X → P` with `X` smooth of relative dimension `1` over `k` and `V = f⁻¹(U)` dense; and a
   witness `w` of `V → U`: `b_w` from `Hⁱ_c` of the pocket of `A` and its pull-backs along the `t_v`
   to `Hⁱ` of the fibre of the restriction of the cochains of `R` from `X` to its pull-backs to the
   two disks;
4. `b_(w′)∘Hⁱ_c(a) = ψ_*∘b_w` for `w′` of the same `g` and a map `a` of these pockets with
   `e′∘a_U = ψ∘e`;
5. `b_(w′)∘Hⁱ_c(a) = ψ_*∘t^*∘b_w` for a ring map `σ : k → k`, a `σ`-semilinear endomorphism of
   `(U, P)` acting on each disk by `σ` on coefficients, a lift `t` of it to `(V, X)` and an arrow `a` of
   these pockets over it with `e′∘a_U = ψ∘t^*∘e`.

Route. (a)–(d) are definitions. (e) is the finite-coefficient Grothendieck–Lefschetz formula for lisse
sheaves on the affine curve `𝕋_p` with a perfect two-term representative of compact cohomology:
InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 states, for separated `X` of finite type over a
finite field `k`, finite commutative `Λ` of order prime to `p`, `K ∈ Dᵇ_ctf(X, Λ)` descended over `k`
and every `r ≥ 1`, `Σ_(x ∈ X(k_r)) tr(Frob_x, K_x̄) = tr(Frob^r, RΓ_c(X_k̄, K))`, both perfect-complex
traces (`RΓ_c` is perfect by EtaleCohomologyFoundations §F.3). For `Λ = ℤ/ℓ^k`, `X = 𝕋_p` and `A`
locally `ℤ/ℓ^k`-free, `H^j_c(𝕋_k̄, A)` is finite (EtaleCohomologyFoundations §F.3), zero for `j > 2`
(EtaleCohomologyFoundations §F.3.0, on the compactification) and for `j = 0` (a section of a lisse sheaf
has open and closed support, and a connected affine curve is not proper, so a section with proper
support is `0`; EtaleDualityAndPerverseSheaves §0.6, clause (b)); the same holds for `A/ℓ`, whose
`RΓ_c` is the derived reduction modulo `ℓ` of `RΓ_c(𝕋_k̄, A)`, which is therefore represented by free
modules `C₁ → C₂` in degrees `1`, `2`; with the sign `−1` in degree `1` this gives (vanish), (finite),
(trace) and the sequence of (present) for `H^j_c(𝕋_k̄, A)`. The two specialisations that (d) asks are
cells functorial and exact in all `A` at once, which are the cells of a cut of the torus (2.25, for one
nonempty finite set of closed points of `𝕋_p`, for instance the point `T = 1`): their complex
`C₁(A) → C₂(A)` is such a two-term representative of `RΓ_c(𝕋_k̄, A)` with Frobenius, chosen naturally
in every `A` and at every level `ℓ^k` at once; and (present) for every compact model, which needs the
comparison of the compact cohomology of a pocket that pulls with `H^j_c(𝕋_k̄, ·)` over the constant
field `k_p` and naturally for maps over `Spec φ`. AbelianDualityOnTori §1.13 states that comparison
over `𝔽_p` and for maps of pockets over a fixed base only; 2.25(d) states the form used here, with its
route over `k_p`. (f) Known: (i) and (iii) are the finiteness theorems of EtaleCohomologyFoundations
§F.3, (ii) its affine vanishing above the dimension; (iv) is EtaleCohomologyFoundations §F.3.0 on the
compactification for `i > 2` and, for `i = 0`, the vanishing shown for (e); (v) follows from (iv) at
`i = 3` by the long exact sequence (CrystalsAndSyntomicWindowsPartVI §1.1, clause (e)); (iii)–(v) pass
through the comparison 2.25(d) with the end fields `k_p((X))`. (g) Known: clauses 1 and 2 by exactness of
finite direct images (SchemeAndStackFoundations §2.11, its exactness of finite direct images); for
torsion `R`, clauses 3 and 4 by that, excision at the two points (EtaleCohomologyFoundations §0.7) and
the comparison of henselian with complete local cohomology (the route of AbelianDualityOnTori §1.13:
EtaleCohomologyFoundations §F.9, compact support as a fibre over the henselian local fields, and the
step to the completions after it). That section is stated for a proper curve, and `P`
need not be proper, so the comparison is used in its local form, from the inputs of the same route:
local cohomology at a point is that of the spectrum of its henselian local ring by passage to the limit
(SchemeAndStackFoundations §2.15, its limit theorem), a henselian or complete local ring with
algebraically closed residue field has the cohomology of its closed point (SchemeAndStackFoundations
§2.15, Gabber's theorem for henselian pairs), and a henselian discretely valued field and its completion
have the same absolute Galois group (DefectOfValuedFields §4.1), hence the same étale cohomology
(SchemeAndStackFoundations §2.15, its comparison of the étale cohomology of a field with Galois
cohomology).

Status: (a)–(d) definitions; (e) a class, applied in 4.14, 4.15 and 5.20 (its instance a known theorem,
by the route above through 2.25, and not a target of this roadmap: no section states that the cells of a
cut are cells for `(p, ℓ)`; the formal library's term is closed in its assembly file, building the
cells from a skeleton of the curve by finite monodromy, permutation sheaves and detection of traces on
the regular representation); (f) and (g) classes stated here only, class arguments of the library's term
for (e). (OAI26lib, CompactSupportCohomology/CellTrace.lean, Fix, FiberModel, CompactModel, Cells,
CellTheory; CompactSupportCohomology/Bounds.lean; CompactSupportCohomology/Bridge.lean;
CompactSupportCohomology/Coast.lean, Coast (the chart condition and the punctured-disk maps);
Assembly/BirchSwinnertonDyer.lean, BridgeTheory.functionBSD, BoundsTheory.functionBSD,
SkeletonTrace.functionBSD, CellTheory.functionBSD.)

*Needs:* §§2.6 and 2.25; CrystalsAndSyntomicWindowsPartVI §1.1 (clause (e));
CrystalsAndSyntomicWindows §1.1 (clause (a)); AbelianDualityOnTori §§1.1,
1.3 and 1.13; InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2; EtaleCohomologyFoundations §§0.7,
F.2.5, F.3.0 and F.3; EtaleDualityAndPerverseSheaves §0.6; SchemeAndStackFoundations §§2.11 and 2.15;
DefectOfValuedFields §4.1.

**Checks.**

- *The sign of (trace).* For the constant sheaf `ℤ/ℓ^k` on `𝕋_p` every fibre trace is `1` and
  `Fix(p, r)` has `p^r − 1` points; `H¹_c(𝔾_m ⊗ k_p, ℤ/ℓ^k) = ℤ/ℓ^k` with trivial Frobenius (the two
  ends are rational) and `H²_c = ℤ/ℓ^k(−1)` with geometric Frobenius `p`, all free, so
  `−tr(φ^r on C₁) + tr(φ^r on C₂) = −1 + p^r`. The opposite sign gives `1 − p^r`.
- *`r > 0` in (fixed).* `Fix(p, 0)` is the set of all `k_p`-points of `𝕋_p`, which is infinite.
- *The chart condition of the bridge class is needed.* Let `k` be algebraically closed of
  characteristic `3`, `P = ℙ¹`, `U = 𝔾_m`, `f = id`, `R = ℤ/2` with the constant witness, and take at
  `0` and `∞` the disks `T ↦ X²` and `T⁻¹ ↦ X²`, with the punctured disks mapping into `U`. The Kummer
  class of `T` generates `H¹(𝔾_m, ℤ/2) = ℤ/2` and restricts to `0` on both punctured disks, `X²` being
  a square, so `H¹_c` of the pocket is an extension of `ℤ/2` by `coker(ℤ/2 → (ℤ/2)²) = ℤ/2`, of
  order `4`; the fibre of the cochains of `ℤ/2` from `ℙ¹` to the two disks has
  `H¹ = coker(ℤ/2 → (ℤ/2)²)`, of order `2`. No isomorphism exists, and these disks fail the chart
  condition: no regular function `g` near `0` has `g(X²) = X`. With the standard disks `T ↦ X`,
  `T⁻¹ ↦ X` the Kummer class restricts to the class of the uniformiser at both ends, the restriction
  is injective on `H¹`, and both groups have order `2`.

### 2.8 Points fixed by powers of Frobenius

For `r > 0` and a finite field `K` of order `p^r` with a field map `i : K → k_p`, `x ↦ x∘Spec(i)` is a
bijection from `𝕋_p(K)` onto `Fix(p, r)`; the Galois field of order `p^r` has such a map.

Route. The image of `i` is the fixed field of `φ^r`: `φ^r` and `a^r = φ^(−r)` have the same fixed
points, the fixed field of `a^r` has `p^r` elements (Tau Ceti
`TauCeti.natCard_fixedField_zpowers_frobeniusAlgEquivOfAlgebraic_pow`), and it contains `i(K)`, which
has as many elements, since `y^(p^r) = y` on `K`. Tau Ceti's `RingHom.fromSpecEquivOfRangeEq`, with
`S = {φ^r}`, is then the bijection, for every scheme in place of `𝕋_p`; its count is
EtaleCohomologyFoundations §F.10.1. The Galois field embeds in `k_p` because `k_p` is algebraically
closed (Mathlib `GaloisField`, `IsAlgClosed.lift`). Status: T1. (OAI26lib,
IntegralCellularCohomology/FixEquiv.lean.)

*Needs:* §2.7; CrystalsAndSyntomicWindows §1.1 (clause (a)); EtaleCohomologyFoundations
§F.10.1; Tau Ceti `RingHom.fromSpecEquivOfRangeEq`,
`TauCeti.natCard_fixedField_zpowers_frobeniusAlgEquivOfAlgebraic_pow`; Mathlib `GaloisField`,
`IsAlgClosed.lift`.

**Checks.**

- For `p = 2`, `𝕋₂(𝔽₄)` is `𝔽₄^×`, with three points, and `Fix(2, 2)` is the set of `x ∈ k₂^×` with
  `x⁴ = x`, again three; for `r = 1` both are `{1}`.

### 2.25 Cells of a cut of the torus

Let `p`, `ℓ` be primes with `ℓ ≠ p`, and view `𝕋_p` as the complement of the two ends in
`ℙ¹ = ℙ¹_(𝔽_p)` (NeronModelsAndHeights §1.1, clause (b)), with `j : 𝕋_p → ℙ¹` the inclusion. A *cut*
is a nonempty finite set `Z` of closed points of `𝕋_p`. Put `X_Z = ℙ¹ ∖ Z`, which is affine (the
complement of the zeros of a homogeneous form of positive degree), `U_Z = 𝕋_p ∖ Z` and
`j_Z : U_Z → X_Z` the inclusion, and write `Y_k̄` for the base change to `k_p` of an `𝔽_p`-scheme `Y`.
For an abelian sheaf `A` on the small étale site of `𝕋_p` put

    C₁^Z(A) = H¹(X_Z,k̄, j_Z!(A|U_Z)),    C₂^Z(A) = H²_(Z_k̄)(ℙ¹_k̄, j_!A),

the second with supports in `Z_k̄`, and let `d_A : C₁^Z(A) → C₂^Z(A)` be the connecting map of the
localisation sequence of `j_!A` for the closed `Z_k̄ ⊂ ℙ¹_k̄` and its complement `X_Z,k̄`, on which
`j_!A` restricts to `j_Z!(A|U_Z)` (EtaleCohomologyFoundations §0.7). The operators `φ_A` are induced by
pull-back along `Spec φ`, which fixes `ℙ¹`, `Z`, the ends and the pull-back of `A`, all defined over
`𝔽_p`.

(a) Prove: `C₁^Z` and `C₂^Z` are functors with an operator on the small étale site of `𝕋_p` (2.6(b)),
and `d` is natural in `A` and commutes with the operators.

(b) Prove, for every `k` and every `A` lisse of exponent `ℓ^k`: `Hⁱ(X_Z,k̄, j_Z!A) = 0` for `i ≠ 1` and
`Hⁱ_(Z_k̄)(ℙ¹_k̄, j_!A) = 0` for `i ≠ 2`; `C₁^Z` and `C₂^Z` are good at `ℓ^k`; and the localisation
sequence is an exact sequence `0 → H¹_c(𝕋_k̄, A) → C₁^Z(A) → C₂^Z(A) → H²_c(𝕋_k̄, A) → 0`, natural in
`A` and compatible with the operators and the geometric Frobenius, in which the complex
`C₁^Z(A) → C₂^Z(A)` in degrees `1`, `2` is isomorphic to `RΓ_c(𝕋_k̄, A)` compatibly with Frobenius.

(c) Prove: if `A` is locally `ℤ/ℓ^k`-free, `C₁^Z(A)` and `C₂^Z(A)` are `ℤ/ℓ^k`-free.

(d) *Pockets that pull compute compact cohomology over `k_p`.* Let `E_v` be, at each end `v`, either
`L_p^g` or the field `k_p((X))` of all Laurent series, with the end map `G_p^g → E_v` induced by `ι_v`.
Prove: for every pocket `B` over `Spec G_p^g` and the two ends `Spec E_v`
(CrystalsAndSyntomicWindowsPartVI §1.1, clause (e)) that pulls along the ends (AbelianDualityOnTori
§1.3, clause (a)) and whose global sheaf `B_U` is torsion, there are isomorphisms
`H^j(C(B)) ≅ H^j_c(𝕋_k̄, B_U)` for every `j`, where `C(B)` is the compact complex of `B` and `H^j_c` is
compact-support cohomology for `𝕋_k̄ → Spec k_p` (EtaleCohomologyFoundations §F.2.5); they are natural in
maps of such pockets and compatible with maps of pockets lying over `Spec φ`, with `φ` acting
coefficientwise on `G_p^g` and on each `E_v` (on `H^j_c`, pull-back along `Spec φ`). In particular, if `A` is lisse of exponent `ℓ^k` on
`𝕋_p`, `B` is such a pocket over `L_p^g`, `i : A → B_U` is an arrow over `Spec c` bijective on stalks and
`F : B → B` is a map of pockets with `F_U` over `Spec φ`, `F_U∘i = i` and each `F_v` over `Spec φ`, then
`H^j(C(B)) ≅ H^j_c(𝕋_k̄, A)` carries `H^j(F)` to the geometric Frobenius (EtaleCohomologyFoundations
§F.10.2).

Route. (a) Cohomology with and without supports is additive and functorial in the sheaf, extension by
zero and restriction are exact, and the localisation triangle is natural (EtaleCohomologyFoundations
§0.7); `Spec φ` acts on all of it. (b) `X_Z,k̄` is an affine curve over the algebraically closed `k_p`,
so `Hⁱ(X_Z,k̄, ·) = 0` for `i ≥ 2` on torsion sheaves (EtaleCohomologyFoundations §F.3, affine Artin
vanishing). A global section of `j_Z!A` restricts on the connected `U_Z,k̄` to a section of the lisse
`A`, whose support is open and closed; it vanishes near the ends, where `j_Z!A` has zero stalks, and
the ends lie in the closure of `U_Z,k̄`, so the section is `0`. By excision `Hⁱ_(Z_k̄)(ℙ¹_k̄, j_!A)` is the
sum over the points `z` of `Z_k̄` of `Hⁱ_z(𝕋_k̄, A)`, and smooth purity for the point `z` of the smooth
curve `𝕋_k̄` (EtaleCohomologyFoundations §F.6), applied where `A` is constant, gives `Hⁱ_z = 0` for
`i ≠ 2` and `H²_z ≅ A_z(−1)`, finite. So a short exact sequence of sheaves lisse of exponent `ℓ^k` gives
long exact sequences in which only the degree of `C₁^Z`, and only that of `C₂^Z`, survives: both
functors are exact on such sequences. `C₂^Z(A)` is finite, and `C₁^Z(A)` lies between the finite
`H¹_c(𝕋_k̄, A)` (EtaleCohomologyFoundations §F.3) and `C₂^Z(A)`. Since `RΓ(ℙ¹_k̄, j_!A) = RΓ_c(𝕋_k̄, A)`
(EtaleCohomologyFoundations §F.2.5), the localisation triangle with the two concentrations gives the
sequence and identifies `RΓ_c(𝕋_k̄, A)` with `C₁^Z(A) → C₂^Z(A)` in degrees `1`, `2`; the geometric
Frobenius on these groups (EtaleCohomologyFoundations §F.10.2) is the operator, `Z`, the ends and `A`
coming from `𝔽_p`. (c) `C₂^Z(A)` is a sum of twisted stalks, which are free. For `C₁^Z`, the kernel of
`ℓ` on a locally `ℤ/ℓ^k`-free `A` is `ℓ^(k−1)A`, and `ℓ^(k−1)A`, `ℓA` are lisse of exponent `ℓ^k`;
exactness on `0 → ℓ^(k−1)A → A → ℓA → 0` and on the inclusion `ℓ^(k−1)A → A` gives `M[ℓ] = ℓ^(k−1)M`
for `M = C₁^Z(A)`, and a finite `ℤ/ℓ^k`-module with this property is free. (d) The route of
AbelianDualityOnTori §1.13, with `k_p` in place of `𝔽_p`: `C(B)` is the fibre of restriction from a
complex computing `RΓ(𝕋_k̄, B_U)` to complexes computing `RΓ(Spec E_v, B_v)`. `𝕋_k̄` is the complement in
the proper curve `ℙ¹_k̄` over `k_p` of the closed points `0` and `∞`, whose local rings are discrete
valuation rings, so compact support on `𝕋_k̄` is, naturally in the torsion sheaf `B_U`, the fibre of the
restriction from `RΓ(𝕋_k̄, B_U)` to `RΓ(Spec K^h_v, B_U)`, `K^h_v` the fraction field of the
henselisation at the end `v` (EtaleCohomologyFoundations §F.9, compact support on a curve as a fibre
over the henselian local fields, for the field `k_p`, `X = ℙ¹_k̄` and the two ends). Each `E_v` is henselian (`L_p^g` is the union of the complete fields
`𝔽_(p^n)((T))`, and `k_p((X))` is complete), and it contains `K^h_v`, the henselisation of `k_p(T)` at
the end `v`, as a dense subfield, so the end map `Spec E_v → 𝕋_k̄` factors through `Spec K^h_v`; by
DefectOfValuedFields §4.1 (Krasner's lemma, and separable algebraic closedness of a henselian field in
its completion) restriction `G_(E_v) → G_(K^h_v)` of absolute Galois groups is an isomorphism, and the
étale cohomology of a field is the continuous cohomology of its absolute Galois group with coefficients
in the stalk (SchemeAndStackFoundations §2.15, its comparison with Galois cohomology), so the étale
cohomology of the
torsion sheaf `B_v`, the inverse image of `B_U` because `B` pulls, is that of `B_U` on `Spec K^h_v`. Every
step is natural for automorphisms of the constant field `k_p`, which gives the compatibility with maps
over `Spec φ`. For the last sentence, `i` identifies `B_U` with the pull-back of `A` along `Spec c`,
a map bijective on stalks being an isomorphism (Mathlib
`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`), and `F_U∘i = i` says that under this
identification `F_U` is the pull-back along `Spec φ`, which induces the geometric Frobenius. Status: T1.
(OAI26lib, CompactSupportCohomology/BuildSkeleton.lean, skeleton: the library's cells are the first
compact cohomology of a cut of the curve and the second cohomology of the fibre of restriction to the
cut; CompactSupportCohomology/CellTheory.lean, the instance of CellTheory.)

*Needs:* §2.6; NeronModelsAndHeights §1.1 (clause (b)); CrystalsAndSyntomicWindows §1.1
(clause (a)); CrystalsAndSyntomicWindowsPartVI §1.1 (clause (e));
AbelianDualityOnTori §§1.3 and 1.13; EtaleCohomologyFoundations §§0.7, F.2.5, F.3, F.6 and
F.10.2; EtaleCohomologyFoundations Layer EC.5 (its section on compact support on a curve as a fibre
over the henselian local fields); DefectOfValuedFields §4.1; SchemeAndStackFoundations §2.15; Mathlib
`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`.

**Checks.**

- *The cut at `T = 1` and the constant sheaf.* For `Z = {1}` and `A = ℤ/ℓ^k`, `X_Z,k̄ ≅ 𝔸¹` and `j_Z!A`
  is `A` extended by zero across `0` and `∞`, so `C₁^Z(A) = coker(A → A ⊕ A) ≅ A` with operator `1`,
  the two ends being rational, and `C₂^Z(A) = A(−1)` with operator `p`; `H¹_c(𝕋_k̄, A) → C₁^Z(A)` is
  an isomorphism, so `d = 0`. These are the cells of the Example of this layer.
- *The cells depend on the cut, the alternating trace does not.* For `p = 2`, `Z` the points `T = 1`
  and `T² + T + 1 = 0`, and `A = ℤ/ℓ^k`: `C₂^Z(A)` has rank `3`, and so has `C₁^Z(A)` (Euler
  characteristic `(2 − 3) − 2 = −3`, concentrated in degree `1`). `φ` acts by `2` on the summand at
  `1` and exchanges the two summands at the conjugate points of degree two, `φ²` acting on each by `4`,
  so `tr(φ | C₂^Z) = 2` and `tr(φ² | C₂^Z) = 12`. By the exact sequence
  `tr(φ^r | C₁^Z) = 1 + tr(φ^r | C₂^Z) − 2^r`, so `−tr(φ^r | C₁^Z) + tr(φ^r | C₂^Z) = 2^r − 1`, which is
  `1` and `3`, the numbers of points of `𝕋₂` over `𝔽₂` and `𝔽₄`, as for the cut at `1` with ranks
  `(1, 1)`.
- *The cut is nonempty.* For `Z = ∅`, `ℙ¹` is proper and `H²(ℙ¹_k̄, j_!A) = H²_c(𝕋_k̄, A) = A(−1) ≠ 0`
  for `A = ℤ/ℓ^k`, `k ≥ 1`, while `C₂^∅ = 0` cannot map onto it.
- *`ℓ ≠ p` is needed.* For `ℓ = p`, `A = ℤ/p` and `Z = {1}`, `C₁^Z(A)` maps onto `H¹(𝔸¹_k̄, ℤ/p)`, which
  is infinite by the Artin–Schreier sequence; `C₁^Z` is not good at `p`.
- *The comparison of (d) for the constant pocket.* For the pocket of `ℤ/ℓ^k` on `Spec G_p^g` and its
  pull-backs to `Spec L_p^g` at both ends, `H⁰(C(B))` is the kernel of the diagonal
  `ℤ/ℓ^k → (ℤ/ℓ^k)²`, which is `0`, and `H¹(C(B))` is an extension of the kernel of
  `H¹(𝔾_m ⊗ k_p, ℤ/ℓ^k) → ⊕_v H¹(Spec L_p^g, ℤ/ℓ^k)` by the cokernel `ℤ/ℓ^k` of the diagonal. That
  kernel is `0`: `H¹(𝔾_m ⊗ k_p, ℤ/ℓ^k)` is generated by the Kummer class of `T`, which restricts to the
  class of a uniformiser, of order `ℓ^k`, at each end. So `H¹(C(B)) ≅ ℤ/ℓ^k = H¹_c(𝕋_k̄, ℤ/ℓ^k)`, and
  pull-back along `Spec φ` fixes it, the two ends being rational.

### Examples

- For the constant sheaf `ℤ/ℓ^k` the two-term complex `ℤ/ℓ^k → ℤ/ℓ^k` with zero differential and
  operators `1` and `p` has the cohomology and traces of `H¹_c` and `H²_c` of `𝔾_m ⊗ k_p`.

### Dependencies

2.6 needs AbelianDualityOnTori §1.2 (clause (a), lisse sheaves), Mathlib's traces and points of sites
and Tau Ceti's locally constant sheaves; 2.7 needs 2.6, CrystalsAndSyntomicWindowsPartVI §1.1 (clause
(e), pockets and their compact complexes), CrystalsAndSyntomicWindows §1.1 (clause (a), `k_p`, `G_p^g`,
`L_p^g`, `φ`), AbelianDualityOnTori §1.3 (clause (a), pulling) and, for the routes of its classes, 2.25
(the cells of a cut and the comparison of its clause (d)), AbelianDualityOnTori §§1.1 and 1.13 (the
comparison over `𝔽_p` that 2.25(d) extends), DefectOfValuedFields §4.1 and SchemeAndStackFoundations
§§2.11 and 2.15 (finite direct images, and henselian and complete local fields, for the bridge class),
InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2, EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0 and
F.3 and EtaleDualityAndPerverseSheaves §0.6; 2.8 needs 2.7 (clause (a)), CrystalsAndSyntomicWindows §1.1,
EtaleCohomologyFoundations §F.10.1 and Tau Ceti's points over a fixed field; 2.25 needs 2.6,
NeronModelsAndHeights §1.1 (clause (b), the torus in the line), CrystalsAndSyntomicWindows §1.1
(clause (a)), CrystalsAndSyntomicWindowsPartVI §1.1 (clause (e), pockets), AbelianDualityOnTori §1.3
(clause (a), pulling) and AbelianDualityOnTori §1.13 (the comparison over `𝔽_p`, whose route (d)
follows), EtaleCohomologyFoundations §§0.7, F.2.5, F.3, F.6 and F.10.2, EtaleCohomologyFoundations
Layer EC.5 (its section on compact support on a curve as a fibre over the henselian local fields),
DefectOfValuedFields §4.1 and SchemeAndStackFoundations §2.15 (for the comparison (d)).

## Layer 3: Lattices and lengths over `ℤ_ℓ`

### 3.9 Towers of lattices

(a) A *tower for `ℓ`* is a family `(H_n)_(n ∈ ℕ)` of abelian groups, `H_n` killed by `ℓ^n`, with
transitions `H_(n+1) → H_n`; it is *the tower of a lattice* if its limit `H_∞` is a finite free
`ℤ_ℓ`-module, an element of `H_∞` whose image in `H_n` vanishes is `ℓ^n` times an element of `H_∞`, and
every `H_∞ → H_n` is onto, that is, `H_n = H_∞/ℓ^n`. Prove the *criterion*: if every `H_n` is finite,
every transition is onto, and for all `n`, `m` there is an injective map `H_n → H_(n+m)` whose image is
the kernel of the transition `H_(n+m) → H_m` and such that the transition `H_(n+m) → H_n` followed by
it is multiplication by `ℓ^m` on `H_(n+m)`, the tower is the tower of a lattice. For the tower of a
lattice and a basis `b` of `H_∞` there are isomorphisms `H_n ≅ (ℤ/ℓ^n)^rank` compatible with reduction;
an endomorphism of such a tower (additive endomorphisms of the `H_n` commuting with the transitions)
acts at level `n` by the reduction modulo `ℓ^n` of its matrix on `H_∞`; and `tr_(ℓ^n)` at level `n` is
the reduction of the trace on `H_∞`.

(b) A *locally free lisse `ℤ_ℓ`-sheaf* on a site `S` with a conservative set of points (2.6(b)), given
by its reductions, is a family of sheaves `F_n`, lisse of exponent `ℓ^n`, with transitions
`F_(n+1) → F_n` (identities and composites compatible), such that for all `n`, `m` some map
`F_n → F_(n+m)` makes `F_n → F_(n+m) → F_m` short exact and the transition `F_(n+m) → F_n` followed by
it is `ℓ^m` on `F_(n+m)`. Prove: if `D` is a functor with an operator good at every `ℓ^n`, `n ↦ D(F_n)`
is the tower of a lattice with the operator `φ`, and each `F_n` is locally `ℤ/ℓ^n`-free. Known:
`F_(n+m)/ℓ^m ≅ F_m` by the transition (its kernel, the image of `F_n`, is `ℓ^m·F_(n+m)`, as
`F_(n+m) → F_n` is onto), so on the small étale site of a scheme `(F_n)_(n ≥ 1)` is a `ℤ_ℓ`-local system
in the sense of InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 and, placed in degree `0` (its terms
are flat), an adic system for `(ℤ_ℓ, (ℓ))` in the sense of EtaleCohomologyFoundations §F.4.1 (a remark,
not in the formal library).

(c) *Coordinates* of `D` on a lisse `ℤ_ℓ`-sheaf `F = (F_n)` are a rank `s`, a matrix `Φ ∈ M_s(ℤ_ℓ)` and
isomorphisms `e_n : D(F_n) ≅ (ℤ/ℓ^n)^s` with `e_n∘φ = (Φ mod ℓ^n)∘e_n`. Prove: they exist when `D` is
good at every `ℓ^n`, and then `tr_(ℓ^n)(φ^r on D(F_n)) = tr(Φ^r) mod ℓ^n`.

Route. (a) Write `j` for the injective map and `π` for transitions; as `π` is onto and `j∘π = ℓ^m`, also
`π∘j = ℓ^m` on `H_n`. Strictness: if `x ∈ H_∞` has `x_n = 0`, then for every `m`, `x_(m+n) = j(z)` with
`z ∈ H_m` (exactness) and `x_m = π(j(z)) = ℓ^n z`; the sets `{z ∈ H_m : ℓ^n z = x_m}` are finite,
nonempty and compatible, so (Mathlib `nonempty_sections_of_finite_inverse_system`) `x = ℓ^n y`. Hence
`ker(H_∞ → H_n) = ℓ^n H_∞` (`H_n` is killed by `ℓ^n`), `H_∞` is `ℓ`-adically separated and complete, and
`H_∞/ℓ` embeds in the finite `H₁`, so `H_∞` is finitely generated (Mathlib
`surjective_of_mkQ_comp_surjective`). `H_∞ → H_n` is onto by the same compactness. `ℓ^m` is injective on
`H_∞`: `ℓ^m x = ℓ^m y` gives `j(x_n) = ℓ^m x_(n+m) = ℓ^m y_(n+m) = j(y_n)`. So `H_∞` is finitely
generated and torsion-free over `ℤ_ℓ`, hence free (Mathlib `Module.free_of_finite_type_torsion_free'`),
and `H_n ≅ H_∞/ℓ^n ≅ (ℤ/ℓ^n)^rank` in a basis `b`; maps and traces reduce (2.6(a)). (b) `F_n` is killed
by `ℓ^n`, its stalks being so and the points conservative, and `D` is additive, so `D(F_n)` is killed by
`ℓ^n` and `D` carries multiplication by `ℓ^m` to multiplication by `ℓ^m`; `D` is good at `ℓ^(n+m)`, and
`F_n`, `F_(n+m)`, `F_m` have exponent `ℓ^(n+m)`: the short exact sequences of sheaves become those of
the criterion, with finiteness; local freeness is the same argument for the stalk functor at each point
of `S`, with the identity operator, which is good at every `ℓ^n`: it is exact, Mathlib's fibre functor
of a point commuting with finite limits and finite colimits, and finite on lisse sheaves (Tau Ceti
`CategoryTheory.Sheaf.IsLocallyConstantIn.exists_sheafFiber_iso`). (c) Take `Φ` the matrix of the limit
of `φ` in a basis of `H_∞` (Mathlib `Module.finBasis`); `e_n∘φ^r = (Φ^r mod ℓ^n)∘e_n` by induction on
`r`, and 2.6(a) gives the trace. Status: T1. (OAI26lib, IntegralCellularCohomology/Lattice.lean,
IsLattice, of_ses, coord, coord_hom, ztr_eq; IntegralCellularCohomology/ShLattice.lean;
IntegralCellularCohomology/Moment.lean, Coordinates, coordinates, trace;
NumberTheory/Transcendence/Deep/ATower.lean and ATower/Finite.lean.)

*Needs:* §2.6; AbelianDualityOnTori §1.2 (clause (a)); Mathlib
`nonempty_sections_of_finite_inverse_system`,
`surjective_of_mkQ_comp_surjective`, `Module.free_of_finite_type_torsion_free'`, `Module.finBasis`,
`PadicInt.toZModPow`, `CategoryTheory.GrothendieckTopology.Point.sheafFiber`; Tau Ceti
`CategoryTheory.Sheaf.IsLocallyConstantIn.exists_sheafFiber_iso`; for the remark in (b),
InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 and EtaleCohomologyFoundations §F.4.1.

**Checks.**

- `H_n = ℤ/ℓ^n` with the reductions is the tower of the lattice `ℤ_ℓ`; `H_n = ℤ/ℓ` for `n ≥ 1` (and
  `H₀ = 0`) with identity transitions is a tower whose limit `ℤ/ℓ` is not free: the criterion fails,
  the transition `H_(n+1) → H_1` having kernel `0` while `H_n ≠ 0`.
- *One level does not determine the trace.* On `H_∞ = ℤ_ℓ²` the endomorphisms `diag(1, 1)` and
  `diag(1, 1 + ℓ^r)` agree at level `r` (`tr_(ℓ^r) = 2`) and have traces `2` and `2 + ℓ^r` on `H_∞`.

### 3.10 Matrices modulo `ℓ^n`: cost of inversion and the length of a square

For `A ∈ M_ι(ℤ_ℓ)`, `ι` finite, `A mod ℓ^n` denotes the additive endomorphism of `(ℤ/ℓ^n)^ι` given by
the reduced matrix (Mathlib `PadicInt.toZModPow`). `A` has *inversion cost* `t` if `A·B = B·A = ℓ^t·1`
for some `B ∈ M_ι(ℤ_ℓ)`.

(a) If `det A ≠ 0` and `v_ℓ(det A) ≤ t`, `A` has inversion cost `t`; cost `t ≤ n` gives cost `n`; if `A`
has cost `n`, `len_ℓ(ker(A mod ℓ^n)) = v_ℓ(det A)`.

(b) *The length of a square.* Let `A ∈ M_ι(ℤ_ℓ)`, `B ∈ M_κ(ℤ_ℓ)`, `u, v : (ℤ/ℓ^n)^ι → (ℤ/ℓ^n)^κ`
additive with `v∘(A mod ℓ^n) = (B mod ℓ^n)∘u`, and `A`, `B` of inversion cost `⌊n/2⌋`. Then
`len_ℓ(ker(A mod ℓ^n) ∩ ker u) − len_ℓ((ℤ/ℓ^n)^κ/(im(B mod ℓ^n) + im v)) = v_ℓ(det A) − v_ℓ(det B)`. No
lift of `u`, `v` to `ℤ_ℓ` is assumed.

(c) *General form over a discrete valuation ring.* Let `O` be a discrete valuation ring with
uniformiser `ϖ` and valuation `v`, inversion cost defined with `ϖ^t` in place of `ℓ^t`, and lengths
of `O`-modules (Mathlib `Module.length`) in place of `len_ℓ`. Then (a) holds verbatim, and (b) holds for
`O`-linear `u`, `v` between the `O/ϖ^n`-modules `(O/ϖ^n)^ι` and `(O/ϖ^n)^κ`. (a) and (b) are the case
`O = ℤ_ℓ`, where every additive map of `ℤ/ℓ^n`-modules is `ℤ_ℓ`-linear and the length of a finite
`ℤ_ℓ`-module `H` is `len_ℓ(H)`.

Route. (a) `B = ϖ^(t − v(det A))·(unit)·adj(A)` inverts with cost `t`, by `A·adj(A) = adj(A)·A = det A`;
`ϖ^(n−t)` times an inverse of cost `t` has cost `n`. At cost `n`, `ϖ^n O^ι ⊆ A·O^ι`, so the cokernel of
`A mod ϖ^n` is `O^ι/A·O^ι`, of length `v(det A)` by Tau Ceti's
`Matrix.length_quotient_span_range_eq_addVal_det` (for `ℤ_ℓ`, `#(ℤ_ℓ^ι/Aℤ_ℓ^ι) = ℓ^(v(det A))`, Smith
normal form, Mathlib `Submodule.smithNormalForm`), and kernel and cokernel of an endomorphism of a
module of finite length have equal lengths. (b) With `t = ⌊n/2⌋`, `A·A′ = A′·A = ϖ^t`, `B·B′ = B′·B = ϖ^t`,
put `a = ϖ^(n−t)A′`, `b = ϖ^(n−t)B′`, so `Aa = aA = ϖ^n` and `Bb = bB = ϖ^n` (`n − t ≥ t`). Over `O/ϖ^n`,
`ker(A mod ϖ^n) = im(a mod ϖ^n)` and `ker(b mod ϖ^n) = im(B mod ϖ^n)`, by the argument of (a). Also
`u∘a = b∘v`: `ϖ^t·u(A′x) = B′B·u(A′x) = B′·v(AA′x) = ϖ^t·B′v(x)`, and multiply by `ϖ^(n−2t)`. Write
`f = A mod ϖ^n`, `g = B mod ϖ^n`, `S = im g + im v`. Then `b` maps `S` onto `b(im v) = u(im a) = u(ker f)`
with kernel `ker b = im g ⊆ S`, so `len S = len(im g) + len u(ker f) = len(im g) + len ker f −
len(ker f ∩ ker u)`; with `len((O/ϖ^n)^κ/S) = len((O/ϖ^n)^κ) − len S` and `len((O/ϖ^n)^κ) − len(im g) =
len ker g`, `len(ker f ∩ ker u) − len((O/ϖ^n)^κ/S) = len ker f − len ker g`, and (a) at cost `n` gives the
determinants. (c) is the same argument; `O`-linearity of `u`, `v` makes their images submodules.
Status: T1. (OAI26lib, LeadingCoefficient/DetSquare.lean, redMat, InvCost, invCost_of_det,
InvCost.of_le, len_red_ker, len_square.)

*Needs:* Mathlib `PadicInt.toZModPow`, `PadicInt.valuation`, `Submodule.smithNormalForm`,
`Module.length`, `Matrix.adjugate`; Tau Ceti `Matrix.length_quotient_span_range_eq_addVal_det`.

**Checks.**

- `A = (ℓ)`, `n ≥ 1`: cost `n` with `B = (ℓ^(n−1))`; `ker(ℓ on ℤ/ℓ^n) = ℓ^(n−1)ℤ/ℓ^n` has `len_ℓ = 1 =
  v_ℓ(ℓ)`. *The cost hypothesis is needed:* for `A = (ℓ⁵)` and `n = 2`, `A mod ℓ² = 0`, its kernel has
  `len_ℓ = 2 ≠ 5`, and `A` has no inversion cost `2`.
- *The square.* `ι = κ` of size one, `A = (ℓ)`, `B = (1)`, `n ≥ 2`, `u = ℓ·` and `v = id` (so
  `v(Ax) = ℓx = B(ux)`): `ker(A mod ℓ^n) ∩ ker u` has order `ℓ`, and `im B + im v` is everything, so
  the left side is `1 − 0 = v_ℓ(ℓ) − v_ℓ(1)`.
- *`O`-linearity in (c).* Over `O = 𝔽_p⟦t⟧` and `n ≥ 2`, the additive map `x ↦ x^p` of `O/t^n` has an
  image that is not an `O`-submodule (it contains `1` but not `t`), so its length is not defined.

### 3.11 Lengths for two cells

Let `0 → H₁ → X → Y → H₂ → 0` be exact (maps `i`, `d`, `q`) with commuting endomorphisms `h`, `f`, `g`,
`k` (`i∘h = f∘i`, `d∘f = g∘d`, `q∘g = k∘q`), additive isomorphisms `s : X ≅ (ℤ/ℓ^n)^ι`,
`t : Y ≅ (ℤ/ℓ^n)^κ` and `F ∈ M_ι(ℤ_ℓ)`, `G ∈ M_κ(ℤ_ℓ)` with `s∘f = (F mod ℓ^n)∘s` and
`t∘g = (G mod ℓ^n)∘t`. For `z ∈ ℕ` write `1 − zh` and so on. If `1 − zF` and `1 − zG` have inversion cost
`⌊n/2⌋`, then `len_ℓ(ker(1 − zh)) − len_ℓ(ker(1 − zk)) = v_ℓ(det(1 − zF)) − v_ℓ(det(1 − zG))`. Also, an
additive isomorphism carrying one endomorphism to another preserves `len_ℓ(ker(1 − z·))`.

Route. Transport to `(ℤ/ℓ^n)^ι`, `(ℤ/ℓ^n)^κ`; `(1 − zF) mod ℓ^n = 1 − z(F mod ℓ^n)`. As `i` is injective
with image `ker d`, `ker(1 − zh) ≅ ker(1 − zf) ∩ ker d`. As `q` is onto with kernel `im d`,
`H₂ ≅ Y/im d`, finite, and `len ker(1 − zk) = len coker(1 − zk) = len(Y/(im(1 − zg) + im d))`. Apply
3.10(b) with `A = 1 − zF`, `B = 1 − zG`, `u = v = d` (transported), the square commuting since `d`
commutes with `f`, `g`. Status: T1. (OAI26lib, IntegralCellularCohomology/Square.lean, fixator,
fixator_len, len_cells.)

*Needs:* §3.10.

**Checks.**

- *Zero differential.* `X = Y = ℤ/ℓ^n`, `d = 0`, `F = (1)`, `G = (c)` with `c` prime to `ℓ`, `z = 1 + ℓ^m`
  with `m ≤ n/2`: `ker(1 − z)` on `ℤ/ℓ^n` is `ker(−ℓ^m)`, of length `m = v_ℓ(1 − z)`, and
  `len ker(1 − zc) = v_ℓ(1 − zc)` whenever that is at most `⌊n/2⌋`.

### 3.22 The length identity for two-term complexes over `ℤ_ℓ`

Let `P¹`, `P²` be finite free `ℤ_ℓ`-modules, `d : P¹ → P²` `ℤ_ℓ`-linear, and `F₁`, `F₂` endomorphisms
with `d∘F₁ = F₂∘d`. For `n ≥ 1` let `H¹_n = ker(d mod ℓ^n)` and `H²_n = coker(d mod ℓ^n)`, with the
endomorphisms `h_n`, `k_n` induced by `F₁`, `F₂`, and let `R` be the image in `ℚ_ℓ` of the fraction
`Det(F₁)·Det(F₂)⁻¹` (1.2, in any bases). Prove: there is `m₀`, depending only on `F₁` and `F₂`, such that
for every `d` as above and every `m ≥ m₀`, with `n = m²` and `z = 1 + ℓ^m`, `det(1 − zF₁)` and
`det(1 − zF₂)` are nonzero and
`len_ℓ ker(1 − z h_n) − len_ℓ ker(1 − z k_n) = v_ℓ(R(z)) = v_ℓ(det(1 − zF₁)) − v_ℓ(det(1 − zF₂))`.

In coordinates, `P¹ = ℤ_ℓ^ι` and `P² = ℤ_ℓ^κ` for finite sets `ι`, `κ`, and `d`, `F₁`, `F₂` are matrices;
`ker(1 − z h_n)` is the intersection of `ker(d mod ℓ^n)` with `ker((1 − zF₁) mod ℓ^n)` in `(ℤ/ℓ^n)^ι`, and
`k_n` is the endomorphism of the cokernel whose composite with the projection from `(ℤ/ℓ^n)^κ` is the
projection composed with `F₂ mod ℓ^n`. This is the Lean file's `ellLength_twoTerm`, with the first
equality and the nonvanishing of the two determinants.

Route. The polynomials `det(1 − XF_i)` have constant term `1`, so they are nonzero, and 1.3(c) with
`c = 1` gives `C` with `det(1 − zF_i) ≠ 0` and `v_ℓ(det(1 − zF_i)) ≤ C·m` for all large `m`; take `m₀`
beyond that and with `m₀ ≥ 2C`, so that `C·m ≤ ⌊m²/2⌋` (`2Cm ≤ m²` and `C·m` is an integer). By 1.2
the values are `det(1 − zF_i)`, and by 3.10(a) `1 − zF_i` has inversion cost `⌊n/2⌋`. In bases,
`0 → H¹_n → (ℤ/ℓ^n)^ι → (ℤ/ℓ^n)^κ → H²_n → 0` is exact with commuting endomorphisms, and 3.11 gives the
difference of lengths; `v_ℓ(R(z))` is the difference of the valuations of the two determinants
(1.3(a)). Status: T1, from 1.2, 1.3, 3.10 and 3.11; it is the linear algebra of the route of 5.20(b),
free of sheaves, and the general form of those steps of the formal library. (OAI26lib,
IntegralCellularCohomology/Twist.lean, estimate, cost, ratio_value.)

*Needs:* §§1.2, 1.3, 3.10 and 3.11.

**Checks.**

- *Zero differential.* `P¹ = ℤ_ℓ`, `F₁ = (1)`, `P² = 0`: `R = 1 − X`, `v_ℓ(R(z)) = v_ℓ(−ℓ^m) = m`, and
  `H¹_n = ℤ/ℓ^(m²)` with `1 − z h_n = −ℓ^m`, whose kernel has order `ℓ^m`.
- *An isomorphism.* For `d = id` and `F₁ = F₂ = F`, both cohomology groups vanish and
  `R = (det(1 − XF), det(1 − XF))` is cross-equal to `1` (for `F = (1)` it is `(1 − X, 1 − X)`, not
  `1`), so `v_ℓ(R(z)) = 0` wherever `det(1 − zF) ≠ 0`, in particular for every `m ≥ m₀`.

### Examples

- The tower `(ℤ/ℓ^n)^r` with a matrix `Φ ∈ M_r(ℤ_ℓ)` acting by reduction, its coordinates and its traces.
- The two-term complex `ℤ_ℓ → 0` with `F₁ = (1)`, where the identity of 3.22 reads `m = m`.

### Dependencies

3.9 needs 2.6, AbelianDualityOnTori §1.2 (clause (a)), Mathlib's inverse systems, adic completion and fibres at
points of sites, and Tau Ceti's fibres of locally constant sheaves, with
InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 and EtaleCohomologyFoundations §F.4.1 for the
remark of (b); 3.10 needs only Mathlib's `p`-adic integers, adjugates and Smith normal form
and Tau Ceti's cokernel length over a discrete valuation ring; 3.11 needs 3.10; 3.22 needs 1.2, 1.3,
3.10 and 3.11.

## Layer 4: The tower of `ℓ^n`-torsion and rationality

### 4.12 The tower of `ℓ^n`-torsion with its supports

Let `A` be a commutative group over `𝕋_p`. `A` is *ready at `ℓ`* if `A` is tame for `ℓ^n` for every `n`
(AbelianDualityOnTori §1.3, clause (b): `ℓ^n` is onto on stalks over every scheme over the torus, the
`ℓ^n`-torsion is lisse, and pull-back is bijective on `ℓ^n`-torsion).

(a) If the tame class of AbelianDualityOnTori §1.3 (clause (c)) holds, `ℓ ≠ p` and `A` is an abelian
scheme, `A` is ready at `ℓ`.

Let `A` be ready at `ℓ`.

(b) The sheaves `F_n = A_id[ℓ^n]`, the `ℓ^n`-torsion of the sheaf of points of `A` on the small étale
site of `𝕋_p` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; the first sheaf of the pocket of
`A`, CrystalsAndSyntomicWindowsPartVI §1.1, clause (f)), with transitions `F_m → F_n` multiplication by
`ℓ^(m−n)` (`n ≤ m`), form a lisse `ℤ_ℓ`-sheaf (3.9(b)): the inclusion `F_n → F_(n+m)` and
multiplication by `ℓ^n`, `F_(n+m) → F_m`, are short exact, and the transition `F_(n+m) → F_n` followed
by the inclusion is `ℓ^m` on `F_(n+m)`.

(c) The `ℓ^n`-torsion of the geometric pocket of `A` (CrystalsAndSyntomicWindowsPartVI §1.1, clause
(f)), with the `ℓ^n`-torsion of its Frobenius map and of its base map, is a compact model of `F_n`
(2.7(c)).

(d) For `x ∈ Fix(p, r)`, the `ℓ^n`-torsion of the sheaf `A_x` of points of `A` on `Spec k_p` through
`x`, with the `ℓ^n`-torsion of the pull-back arrow and of the pull-back along `Spec(φ^r)` (defined as
`x∘Spec(φ^r) = x`), is a fibre model of `F_n` at `x` (2.7(b)).

(e) *General form of (a).* Every abelian scheme over `𝕋_p` in the sense of
AbelianSchemesAndArithmeticModuli §A0.1, projective or not, is ready at every prime `ℓ ≠ p`; in
particular every abelian scheme over `𝕋_p` in the sense of the Conventions is.

Route. (a) is the tame class's clause for abelian schemes with `ℓ^n` prime to `p`. (b) The kernel of
multiplication by `ℓ^n` on `F_(n+m)` is `F_n`; it maps `F_(n+m)` into `F_m` since `ℓ^m·ℓ^n a = 0`; it is
onto on stalks because a section `b` of `F_m` is `ℓ^n·c` with `c` a stalk element (tameness), and then
`ℓ^(n+m)c = ℓ^m b = 0`; the composite is `a ↦ ℓ^m a`; lisseness is tameness. (c), (d) The bases are
those of the definitions, bijectivity on stalks is the pull-back clause of tameness on torsion, pulling
along the ends is AbelianDualityOnTori §2.7 (clause (b)) for the geometric pocket, and `F∘i = i` is the
compatibility of the pocket's Frobenius with its base map (CrystalsAndSyntomicWindowsPartVI §1.1, clause
(f)) and of pull-backs with composition (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, clause
(c)). (e) Every abelian scheme over `𝕋_p`, projective or not, is tame for every `n` prime to `p`
(AbelianDualityOnTori §1.3, clause (e)), and `ℓ^n` is prime to `p`. Status: T1.
(OAI26lib, IntegralCellularCohomology/Kummer.lean, Ready, ready, lattice, compact, fiber.)

*Needs:* §§2.7 and 3.9; AbelianDualityOnTori §§1.1, 1.3 and 2.7;
CrystalsAndSyntomicWindowsPartVI §1.1 (clause (f)); DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2; AbelianSchemesAndArithmeticModuli §A0.1; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`.

**Checks.**

- For the zero abelian scheme every `F_n` is `0`, `A` is ready at every `ℓ`, and the lattice has rank
  `0`.
- For a constant elliptic curve `A = E × 𝕋_p` and `ℓ ≠ p`, the stalks of `F_n` are `E(k_p)[ℓ^n] ≅
  (ℤ/ℓ^n)²`, and the lattice has rank `2 = 2·dim E`, the rank `ℓ^(2gn)` of
  AbelianSchemesAndArithmeticModuli §A3.2 at level `n` (a comparison made by this Check only; the
  statement does not use that section).

### 4.13 Fibre traces

Assume the Frobenius-polynomial hypothesis (NeronModelsAndHeightsPartII §1.1, clause (c)). Let `A` be
ready at `ℓ` and good (smooth with geometrically connected fibres) over `𝕋_p`, `K` a finite field of
order `p^r` with `i : K → k_p`, `ℓ ≠ 0` in `K`, and `x ∈ 𝕋_p(K)` with fibre `A_x` over `K`.

(a) There is `t ∈ ℤ_ℓ` whose image in `ℚ_ℓ` is `tr(A_x)`, and such that for every `n` the fibre trace at
level `n` (2.7(b)) of the fibre model of 4.12(d) at the point of `Fix(p, r)` corresponding to `x` (2.8)
is `t mod ℓ^n`.

(b) *General form.* The hypothesis holds (NeronModelsAndHeightsPartII §1.6), so (a) holds for every `A`
ready at `ℓ` and good over `𝕋_p`, without it.

Route (the formal library's steps in order). Write `B = A_x` and `B(k_p)` for its points over `i`. (1)
`ℓ : B → B` is étale (AbelianDualityAndLifting §2.3, its clause on étale multiplication: `B` is smooth
over `K` and `ℓ ≠ 0` in `K`). Its kernel is then étale and of finite type over `K`, hence finite over
`K`, so `B(k_p)[ℓ]` is finite. An étale map is open, and a nonempty scheme of finite type over the
algebraically closed `k_p` has a `k_p`-point, so `ℓ·B(k_p)` is the set of `k_p`-points of an open subset
of `B` over `k_p`; it is a subgroup, its complement is a union of cosets, open likewise, and `B` is
geometrically connected: `ℓ` is onto on `B(k_p)`. Neither fact uses the hypothesis. (2) The tower
`n ↦ B(k_p)[ℓ^n]`, with transitions multiplication by `ℓ`, is the tower of a lattice, its limit the Tate
module of the group `B(k_p)` (Tau Ceti `TauCeti.TateModule` with
`TauCeti.TateModule.proj_eq_zero_iff`, `TauCeti.TateModule.proj_surjective` and
`TauCeti.TateModule.nonempty_linearEquiv_of_natCard`): by (1) the transitions are onto and
`#B(k_p)[ℓ^n] = (#B(k_p)[ℓ])^n = (ℓ^n)^d`, where `ℓ^d = #B(k_p)[ℓ]`. (3) `φ^r∘i = i`, since `φ^r(y)^(#K) = y`
on `k_p`; so `φ^r` induces `g` on `B(k_p)`, and `t` is the trace of `g` on the limit. (4) The theorem of
NeronModelsAndHeightsPartII §1.1 for `B` (clause (b)(iv), `σ = φ^r`) with its clause (d) gives
`t = tr(A_x)` in `ℚ_ℓ`. (5) Level `n`: let `y = x∘Spec(i) ∈ Fix(p, r)` (2.8). `B` is the fibre product of
`A` with `Spec K` over `x`, so a point of `B` over `i` is the same as a `𝕋_p`-morphism `Spec k_p → A`
over `y`, additively, and `g` becomes composition with `Spec(φ^r)` (which fixes `y`). These morphisms
are the global sections of the sheaf `A_y` on `Spec k_p`, that is its `H⁰`
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, clauses (a) and (c)), and composition with
`Spec(φ^r)` is the action on global sections of the pull-back arrow along `Spec(φ^r)`. The sequence
`0 → A_y[ℓ^n] → A_y → A_y → 0`, the last map `ℓ^n`, is short exact (AbelianDualityOnTori §2.7, clause
(b), `A` being tame for `ℓ^n`); its long exact sequence of cohomology, natural for arrows and with
`H^(−1) = 0`, identifies `H⁰(A_y[ℓ^n])` with the kernel of `ℓ^n` on `H⁰(A_y)`, that is with
`B(k_p)[ℓ^n]`, the `ℓ^n`-torsion of the arrow going to `g`. Both groups are `ℤ/ℓ^n`-free ((2) and
3.9(a)), so by the invariance under isomorphisms of 2.6(a) the fibre trace at level `n` is
`tr_(ℓ^n)(g on B(k_p)[ℓ^n])`, which is `t mod ℓ^n` by 3.9(a). `tr(A_x)` is the trace of a polynomial
chosen among the fitted ones (NeronModelsAndHeightsPartII §1.1, clause (a)), so (a) has content only
where the theorem of its clause (b) holds for `A_x`; the hypothesis asserts it, and (b) uses that it
holds for every good group. Status: T1 given the hypothesis; (b) T1. (OAI26lib,
IntegralCellularCohomology/Fiber.lean, trace_fiber; FrobeniusPolynomials/Spec.lean, Division.lean,
Tate.lean; NumberTheory/Transcendence/MixedTate/AV/Division.lean; IntegralCellularCohomology/FixEquiv.lean.)

*Needs:* §§2.6, 2.7, 2.8, 3.9 and 4.12; NeronModelsAndHeightsPartII §§1.1 and 1.6;
AbelianDualityAndLifting §2.3 (the clause on étale multiplication); AbelianDualityOnTori §§1.3 and 2.7;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; Tau Ceti
`TauCeti.TateModule`, `TauCeti.TateModule.proj_eq_zero_iff`, `TauCeti.TateModule.proj_surjective`,
`TauCeti.TateModule.nonempty_linearEquiv_of_natCard`.

**Checks.**

- *The geometric convention.* For a constant elliptic curve `A = E × 𝕋_p` with `#E(𝔽_p) = p + 1 − a`,
  `r = 1` and `x ∈ 𝕋_p(𝔽_p)`, `g = φ` acts on `T_ℓE` as the inverse of the Frobenius endomorphism, with
  eigenvalues `α⁻¹`, `β⁻¹`, so `t = (α + β)/(αβ) = a/p ∈ ℤ_ℓ` (`ℓ ≠ p`), which is `tr(A_x)`; the arithmetic
  Frobenius would give `a`. For `p = 2`, `y² + xy = x³ + x² + 1` (`a = 1`) and `ℓ = 3`, `t = 1/2` and the
  fibre trace at level `1` is `2 mod 3`.

### 4.14 Coordinates and the moment identity

For square matrices `Φ₁`, `Φ₂` over `ℤ_ℓ`, `ratio(Φ₁, Φ₂)` is the image in `ℚ_ℓ` of the fraction
`Det(Φ₁)·Det(Φ₂)⁻¹` (1.2), that is `(det(1 − XΦ₁), det(1 − XΦ₂))`.

(a) Assume the Frobenius-polynomial hypothesis. Let `ℓ ≠ p`, `A` ready at `ℓ` and good over `𝕋_p`, cells
`(C₁, C₂, d)` for `(p, ℓ)` (2.7(d)) and coordinates `(Φ₁, e¹)`, `(Φ₂, e²)` of `C₁`, `C₂` on the lisse
`ℤ_ℓ`-sheaf of 4.12(b) (3.9(c)). For `r > 0`, `gh_r(ratio(Φ₁, Φ₂)) = Σ_(x ∈ 𝕋_p(𝔽_(p^r))) tr(A_x)`, the
trace sum of 1.26 for the Galois field of order `p^r`, read in `ℚ_ℓ`.

(b) *General form.* By NeronModelsAndHeightsPartII §1.6 the identity holds without the hypothesis.

Route. Let `t_x ∈ ℤ_ℓ` be as in 4.13 for `K` the Galois field of order `p^r` (`ℓ ≠ 0` in `K` as `ℓ ≠ p`).
Claim `−tr(Φ₁^r) + tr(Φ₂^r) = Σ_x t_x` in `ℤ_ℓ`; it suffices modulo every `ℓ^n`. By 3.9(c),
`tr(Φ_i^r) mod ℓ^n = tr_(ℓ^n)(φ^r on C_i(F_n))`; `F_n` is locally `ℤ/ℓ^n`-free (3.9(b)), so (trace) of
2.7(d) with the fibre models of 4.12(d) gives `−tr_(ℓ^n)(φ^r on C₁(F_n)) + tr_(ℓ^n)(φ^r on C₂(F_n)) =
Σ_(y ∈ Fix(p, r))` (fibre trace at level `n`), a finite sum by (fixed); by 2.8 and 4.13 this is
`Σ_x (t_x mod ℓ^n)`. Then by 1.1(b) and 1.2, `gh_r(ratio) = gh_r(Det Φ₁) − gh_r(Det Φ₂) = −tr(Φ₁^r) +
tr(Φ₂^r) = Σ_x t_x = Σ_x tr(A_x)`. (b) as in 4.13(b). Status: T1 given 4.13; (b) T1. (OAI26lib,
IntegralCellularCohomology/Moment.lean, Coordinates, coordinates, trace, ratio, moment.)

*Needs:* §§1.1, 1.2, 1.26, 2.6, 2.7, 2.8, 3.9, 4.12 and 4.13; NeronModelsAndHeightsPartII §1.6.

**Checks.**

- For a constant elliptic curve over `𝕋_p` both sides at `r = 1` are `(p − 1)·a/p`, the first ghost
  component of the fraction of the Check of 1.5.

### 4.15 Rationality on the torus

(a) Assume the tame class, the class of cells and the Frobenius-polynomial hypothesis. For every prime
`p` and every abelian scheme `A` over `𝕋_p` there is a fraction `L` over `ℚ` with `IsL(p, A, L)`. Hence the
class of rationality on the torus (1.5(a)) holds: the abelian scheme of a family over the window of the
line is an abelian scheme over `𝕋_p` (1.27(b)).

(b) *Comparison with the Euler product* (a remark: the formal library has no comparison of `L` with an
L-function defined otherwise). (i) The incomplete L-function
`L_(𝕋_p)(A, T) = ∏_x det(1 − T^(deg x)σ_x | V_ℓA_x̄)⁻¹`, over the closed points `x` of `𝕋_p` with `σ_x` the
geometric Frobenius of `κ(x)`, has as `n`-th ghost component `Σ_(d | n) Σ_(deg x = d) d·tr(σ_x^(n/d))`,
since `X` times the logarithmic derivative of `det(1 − X^dσ)⁻¹` is `Σ_(k ≥ 1) d·tr(σ^k)X^(dk)` (as in
FunctionFieldArithmetic §5.1); a closed point of degree `d | n` gives `d` points over `𝔽_(p^n)`, each
with geometric Frobenius `σ_x^(n/d)`, whose trace is `tr` of the fibre (NeronModelsAndHeightsPartII
§1.1, clause (d), given the theorem of its clause (b) for the fibre); so this power series has constant
term `1` and the ghost components of `IsL`, and by the recurrence of 1.1(b) over `ℚ_ℓ` it is the series
of `L`, in the variable of 1.26. This is 4.23(a) for `X = 𝕋_p`. (ii)
DeligneWeightsAndPurity §1.10 states that the Euler product of a constructible finite-model
coefficient sheaf (finite-model in the sense of DeligneWeightsAndPurity §5.2: on each stratum where the
sheaf is lisse it has a lisse integral lattice over the ring of integers of a finite extension of
`ℚ_ℓ`; for `V_ℓA` the lattice `T_ℓA` serves on all of `𝕋_p`, as in the route of 4.23(b)) on a
separated scheme of finite type over a finite field is
`∏_i det(1 − Tσ | H^i_c)^((−1)^(i+1))`, rational over the coefficient field, and over `ℚ` when the
coefficients of its Euler series lie in `ℚ` (the descent of 1.4(a)); for `V_ℓA`, the `ℚ_ℓ`-sheaf of the
system `(A[ℓ^n])_n` (`A[ℓ^n]` finite étale of rank `ℓ^(2gn)`, `g` the relative dimension,
AbelianSchemesAndArithmeticModuli §A3.2; a lisse system of fixed rank, normalised in the sense of
EtaleCohomologyFoundations §F.4.1), this is the classical form of (a), proved as 4.23(b), (c). If the
complexes `C₁(F_n) → C₂(F_n)` of 4.14 represent `RΓ_c(𝕋_k̄, A[ℓ^n])` with Frobenius compatibly in `n`
(beyond (present) of 2.7(d): the comparison of 2.25(d)), their limit computes
`H^i_c(𝕋_k̄, V_ℓA)` with Frobenius after `⊗ ℚ_ℓ` (EtaleCohomologyFoundations §§F.4.2, F.4.4, F.4.5 and
F.10.2b), and the product is `ratio(Φ₁, Φ₂)` (FunctionFieldArithmetic §5.7).

Route. (a) Choose a prime `ℓ > p`. `A` is ready at `ℓ` (4.12(a)); the class of cells gives cells for
`(p, ℓ)`; they are good at every `ℓ^n`, so coordinates exist (3.9(c)). By 4.14, `gh_r(ratio(Φ₁, Φ₂))` is
the image of the rational number `Σ_x tr(A_x)` for every `r > 0`. 1.4(b), along `ℚ → ℚ_ℓ`
(characteristic zero), gives `M` over `ℚ` whose image is cross-equal to the ratio; by 1.1(b) the image
of `gh_r(M)` is `gh_r(ratio)`, and `ℚ → ℚ_ℓ` is injective, so `gh_r(M) = Σ_x tr(A_x)` for every `r > 0`,
which is `IsL(p, A, M)`. In the collection's Lean, the class of rationality on the torus is closed in
the assembly file from the tame class, the class of cells and the Frobenius-polynomial hypothesis
(instances on the known side), so it is proved in the collection's Lean development. (b) (i) is the
computation written, given NeronModelsAndHeightsPartII §1.1 (clause (b)) for the fibres; (ii) is
cited, and its last sentence is conditional on the hypothesis stated.

Status: (a) T1 given 4.13; (b) a remark, not in the formal library. The class of rationality also
holds with no hypothesis, 4.23(d). (OAI26lib, IntegralCellularCohomology/Rational.lean, rational and
the instance of GmRational; Assembly/BirchSwinnertonDyer.lean, GmRational.functionBSD.)

*Needs:* §§1.1, 1.4, 1.5, 1.26, 1.27, 2.7, 2.25, 3.9, 4.12, 4.14 and 4.23; FunctionFieldArithmetic §§5.1
and 5.7; NeronModelsAndHeightsPartII §1.1; DeligneWeightsAndPurity §§1.10 and 5.2;
EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5 and F.10.2b; AbelianSchemesAndArithmeticModuli
§A3.2.

**Checks.**

- The fraction of the Check of 1.5 for a constant elliptic curve is the L-fraction of (a); its
  numerator and denominator are `det(1 − Tσ)` on `H¹_c(𝔾_m ⊗ k_p, V_ℓE) = V_ℓE` and on
  `H²_c = V_ℓE(−1)`, where `σ` has eigenvalues `α⁻¹, β⁻¹` and `p/α = β, p/β = α`.

### 4.23 The incomplete L-function of an abelian scheme over a scheme of finite type over a finite field

Let `k` be a finite field with `q` elements and characteristic `p`, `k̄` an algebraic closure, `k_n ⊂ k̄`
the subfield with `q^n` elements, `X` a separated scheme of finite type over `k`, `A` an abelian scheme
over `X` (AbelianSchemesAndArithmeticModuli §A0.1) and `ℓ ≠ p` a prime. For a closed point `x` of `X`
with residue field `κ(x)` of degree `deg x` over `k`, a geometric point `x̄` over it and `σ_x` the
geometric Frobenius of `κ(x)`, let `V_ℓA_x̄` be the rational Tate module of the group of points of `A`
over `x̄` (AbelianSchemesAndArithmeticModuli §A4.1). Define
`L_ℓ(X, A, T) = ∏_x det(1 − T^(deg x)·σ_x | V_ℓA_x̄)⁻¹ ∈ ℚ_ℓ⟦T⟧`, the product over the closed points of `X`
(each coefficient involves finitely many of them; the factor does not depend on `x̄`).

(a) For `n ≥ 1`, `gh_n(L_ℓ(X, A, T)) = Σ_(y ∈ X(k_n)) tr(σ_(k_n) | V_ℓA_ȳ)`, the sum over the `k`-morphisms
`y : Spec k_n → X` of the trace of the geometric Frobenius of `k_n`; and this is `Σ_y tr(A_y)`, a
rational number independent of `ℓ`, where `tr(A_y)` is the trace of the geometric Frobenius polynomial
of the abelian variety `A_y` over `k_n` (NeronModelsAndHeightsPartII §1.1).

(b) `L_ℓ(X, A, T) = ∏_i det(1 − T·F | H^i_c(X_k̄, V_ℓA))^((−1)^(i+1))`, where `V_ℓA` is the rational lisse
sheaf of the normalised system `(A[ℓ^n])_(n ≥ 1)` with transitions multiplication by `ℓ`
(EtaleCohomologyFoundations §§F.4.1 and F.4.5) and `F` is the geometric Frobenius
(EtaleCohomologyFoundations §F.10.2b); the groups are finite-dimensional and vanish for `i > 2 dim X`.

(c) The coefficients of `L_ℓ(X, A, T)` are rational and independent of `ℓ`, and it is the series of a
fraction `L(X, A)` over `ℚ`, unique up to cross-equality and independent of `ℓ`.

(d) For `k = 𝔽_p` and `X = 𝕋_p`, every abelian scheme `A` over `𝕋_p` (in the sense of
AbelianSchemesAndArithmeticModuli §A0.1) has `IsL(p, A, L(𝕋_p, A))` (1.26). Hence the class of rationality
on the torus (1.5(a)) holds with no hypothesis.

Route. (a) For a closed point `x` of degree `d`, `X` times the logarithmic derivative of
`det(1 − T^dσ_x)⁻¹` is `Σ_(j≥1) d·tr(σ_x^j)T^(dj)` (1.2 for a matrix of `σ_x`, with `T^d` in place of `T`;
DeligneWeightsAndPurity §0.10), so `gh_n = Σ_(d | n) Σ_(deg x = d) d·tr(σ_x^(n/d))` (1.1(b) for products).
A closed point of degree `d | n` is the image of exactly `d` morphisms `Spec k_n → X`, the
`k`-embeddings `κ(x) → k_n`, and the geometric Frobenius of `k_n` acts on `V_ℓA_ȳ` as a conjugate of
`σ_x^(n/d)` (EtaleCohomologyFoundations §F.10.1; Tau Ceti `AlgEquiv.fromSpecFixedFieldEquiv`); points of
degree not dividing `n` have no `k_n`-points. The fibre `A_y` is an abelian variety over `k_n`, a good
group, so the theorem of NeronModelsAndHeightsPartII §1.1 holds for it (its §1.6) and its clause (d)
gives `tr(σ_(k_n) | V_ℓA_ȳ) = tr(A_y)`. Rationality and independence of `ℓ` also follow without the
family's polynomial: `σ_(k_n)` acts on `V_ℓA_ȳ` as the inverse of the Frobenius endomorphism of `A_y`
(WeightsInEtaleCohomology §2.1), whose characteristic polynomial on `V_ℓ` has integer coefficients
independent of `ℓ` (AbelianSchemesAndArithmeticModuli §A6.11), so the inverse has a characteristic
polynomial with rational coefficients independent of `ℓ` (Mathlib `Matrix.charpoly_inv`). (b) What
this section verifies is that `V_ℓA` is a sheaf to which the cohomological Euler product of
DeligneWeightsAndPurity §1.10 applies. The relative dimension `g` of `A` is locally constant on `X`,
and over each of the finitely many open and closed parts of `X` where it is constant `A[ℓ^n]` is finite
étale of rank `ℓ^(2gn)` (AbelianSchemesAndArithmeticModuli §A3.2); multiplication by `ℓ` maps
`A[ℓ^(n+1)]` onto `A[ℓ^n]` with kernel `A[ℓ] = ℓ^n·A[ℓ^(n+1)]`, the stalks are free over `ℤ/ℓ^(n+1)`, so
`A[ℓ^(n+1)] ⊗ ℤ/ℓ^n ≅ A[ℓ^n]` and the derived tensor product is the ordinary one: the system is
normalised and lisse, of constant rank on each of those parts (EtaleCohomologyFoundations §F.4.1),
defined over `k`, with stalk
`T_ℓA_x̄` at `x̄` (AbelianSchemesAndArithmeticModuli §A4.1). So `V_ℓA` is a lisse `ℚ_ℓ`-sheaf with the
integral lattice `T_ℓA` on all of `X`, a constructible finite-model coefficient sheaf whose Euler factor
at `x` is `det(1 − T^(deg x)·σ_x | V_ℓA_x̄)⁻¹`, and DeligneWeightsAndPurity §1.10 gives the determinant
formula of (b) (its route is the rational trace formula of InverseGaloisAndArithmeticFundamentalGroups
§IG.0.T3; the formula is Grothendieck's cohomological expression of the L-function of a `ℚ_ℓ`-sheaf on a
variety over a finite field: Deligne, *La conjecture de Weil. I*, (1.14.1)–(1.14.3), p. 279).
Finiteness and the vanishing are EtaleCohomologyFoundations §§F.4.5 and F.10.2b. (c) By (a)
the ghost components are rational and independent of `ℓ`, and Newton's recurrence (1.1(b)) over `ℚ_ℓ`
determines the coefficients from them, so the coefficients lie in `ℚ` and do not depend on `ℓ`. By (b),
`L_ℓ` is the series of the fraction over `ℚ_ℓ` whose numerator is the product of the `det(1 − TF | H^i_c)`
with `i` odd and whose denominator is the product with `i` even; as its Euler-series coefficients lie in
`ℚ`, DeligneWeightsAndPurity §1.10 gives rationality over `ℚ`, that is a fraction over `ℚ` with this
series; fractions with equal series are cross-equal (1.1(b)). (d) An abelian scheme over `𝕋_p` in the sense of the Conventions is one in the
sense of AbelianSchemesAndArithmeticModuli §A0.1 (AbelianDualityAndLifting §1.1, clause (a3)). The
morphisms `Spec 𝔽_(p^n) → 𝕋_p` are the `𝔽_p`-morphisms, so by (a) `gh_n(L(𝕋_p, A))` is the trace sum of
1.26 over the Galois field of order `p^n`, which is `IsL(p, A, L(𝕋_p, A))`; for a family `f` over the window
of the line, apply this to `A_f`, an abelian scheme over `𝕋_p` (1.27(b)). Status: T1. (OAI26TCD, Lemma 13.12
and its proof (p. 70), obtains the shape of the complete L-function of an abelian variety over a global
function field from the Kummer sequence and the curve trace formula with `ℚ_ℓ` coefficients; 4.23 is
the form of that argument for the incomplete product over every scheme of finite type.)

*Needs:* §§1.1, 1.2, 1.5, 1.26 and 1.27; DeligneWeightsAndPurity §§0.10 and 1.10; EtaleCohomologyFoundations
§§F.4.1, F.4.5, F.10.1 and F.10.2b; AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1 and A6.11;
WeightsInEtaleCohomology §2.1; NeronModelsAndHeightsPartII §§1.1 and 1.6;
AbelianDualityAndLifting §1.1 (clause (a3)); Mathlib `Matrix.charpoly_inv`; Tau Ceti
`AlgEquiv.fromSpecFixedFieldEquiv`, `TauCeti.AlgebraicGeometry.AbelianScheme`.

**Checks.**

- *A point.* For `X = Spec k` and an elliptic curve `E` with `#E(k) = q + 1 − a`, `σ` has eigenvalues
  `α⁻¹`, `β⁻¹` on `V_ℓE`, so `L = (1 − (a/q)T + T²/q)⁻¹`, with `gh₁ = a/q = tr(E)`; `H⁰_c = V_ℓE` and the
  sign `(−1)^(0+1) = −1` give the same.
- *The affine line.* For `X = 𝔸¹_k` and `A = E × 𝔸¹`, `gh_n = q^n·(α^n + β^n)/q^n = α^n + β^n`, and
  `L = (1 − aT + qT²)⁻¹`, the inverse of `det(1 − TF)` on `H²_c(𝔸¹_k̄, V_ℓE) = V_ℓE(−1)`, with eigenvalues
  `β`, `α`.
- *The arithmetic convention is excluded.* With the arithmetic Frobenius in place of `σ_x`, the factor
  at `Spec k` of `E` would be `(1 − aT + qT²)⁻¹`, whose first ghost component `a` is not the trace sum
  `a/q` of 1.26.
- *Degenerate cases.* For `X` empty, or `A` of relative dimension `0`, `L_ℓ(X, A, T) = 1`, and `L(X, A)`
  is cross-equal to `1`.

### Examples

- For a constant elliptic curve over `𝕋_p`, `F_n = E[ℓ^n]`, the fibre traces are `(α^r + β^r)/p^r mod ℓ^n`
  at points of degree `r`, and the L-fraction is that of the Check of 1.5.
- Over `𝔸¹_𝔽_q` and over `Spec 𝔽_q`, the L-fractions of a constant elliptic curve computed in the
  Checks of 4.23.

### Dependencies

4.12 needs 2.7 (models), 3.9(b) (lisse `ℤ_ℓ`-sheaves), AbelianDualityOnTori §§1.1, 1.3 and 2.7 (the
geometric pocket, tameness and its clause (e) for every abelian scheme, torsion with supports),
CrystalsAndSyntomicWindowsPartVI §1.1 (clause (f), the pockets of a group),
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (the sheaf of points) and, for (e),
AbelianSchemesAndArithmeticModuli §A0.1;
4.13 needs 2.6, 2.7 (fibre traces), 2.8, 3.9, 4.12, NeronModelsAndHeightsPartII §§1.1 and 1.6,
AbelianDualityAndLifting §2.3,
AbelianDualityOnTori §§1.3 and 2.7, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 and Tau Ceti's
Tate modules; 4.14 needs 1.1, 1.2, 1.26 (trace sums), 2.6, 2.7, 2.8, 3.9, 4.12, 4.13 and
NeronModelsAndHeightsPartII §1.6; 4.15 needs 1.1, 1.4, 1.5, 1.26, 1.27 (the abelian scheme of a family),
2.7, 3.9, 4.12, 4.14, and for its remark 4.23, 2.25 (clause (d)), FunctionFieldArithmetic §§5.1 and 5.7,
NeronModelsAndHeightsPartII §1.1, DeligneWeightsAndPurity §§1.10 and 5.2, EtaleCohomologyFoundations
§§F.4.1, F.4.2, F.4.4, F.4.5 and F.10.2b and AbelianSchemesAndArithmeticModuli §A3.2; 4.23 needs 1.1, 1.2,
DeligneWeightsAndPurity §0.10 (traces of powers) and DeligneWeightsAndPurity §1.10 (the cohomological
Euler product and its descent to `ℚ`), EtaleCohomologyFoundations §§F.4.1, F.4.5, F.10.1 and F.10.2b,
AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1 and A6.11, WeightsInEtaleCohomology §2.1,
NeronModelsAndHeightsPartII §§1.1 and 1.6, and for (d) 1.5 (the class it proves), 1.26, 1.27 and
AbelianDualityAndLifting §1.1.

## Layer 5: The twisted length test

### 5.16 The twisted length test

Let `F` be a frame (CrystalsAndSyntomicWindowsPartVI §1.1, clause (a): an arithmetic complex, a
geometric complex with a Frobenius `Φ`, and a restriction from the first to the second with
`Φ∘res = res`). For `v ∈ ℕ`, `T(F, v)` is the fibre of multiplication by `v` on the geometric complex,
and `TΦ(F, v)` the endomorphism `Φ` induces on it. For `z ∈ ℕ` and `i ∈ ℤ`, the *twist* at `(v, z, i)` is
`id − z·Hⁱ(TΦ(F, v))` on `Hⁱ(T(F, v))`. The *probe* at `(ℓ, m)` is the integer `1 + ℓ^m`. `F` is *tame at
`ℓ`* if for every `k > 0` and every `i`, `Hⁱ(T(F, ℓ^k))` is finite, and zero for `i ≠ 1, 2`. For `w ∈ ℤ`,
`F` *passes the test at `(ℓ, m)` with value `w`* if
`len_ℓ(ker of the twist at (ℓ^(m²), 1 + ℓ^m, 1)) − len_ℓ(ker of the twist at (ℓ^(m²), 1 + ℓ^m, 2)) = w`.

Status: definitions. (OAI26lib, LeadingCoefficient/Tests.lean, T, TΦ, twist, probe, Tame, pass.)

*Needs:* CrystalsAndSyntomicWindowsPartVI §1.1 (clause (a)).

**Checks.**

- The zero frame is tame at every `ℓ` and passes every test with value `0`.
- *The level is `ℓ^(m²)` and the twist uses `1 + ℓ^m`.* For the frame with `ar = 0` and `geo = ℤ`
  in degree `0` with `Φ = id`, `T(F, v)` is `ℤ → ℤ` (multiplication by `v`) in degrees `0`, `1`, so
  `H¹(T(F, ℓ^(m²))) = ℤ/ℓ^(m²)`, on which the twist is `−ℓ^m`, with kernel of length `m`; the other
  groups vanish, so the frame is tame and passes with value `m`, which is `v_ℓ` of the fraction
  `(1 − X, 1)` at `1 + ℓ^m`. With `geo = ℤ` in degree `1` instead, `T(F, v)` is `ℤ → ℤ` in degrees
  `1`, `2` and the group `ℤ/ℓ^(m²)` moves to `H²`, giving the value `−m`.

### 5.17 Operations on frames

Let `f : F → G` be a map of frames (CrystalsAndSyntomicWindowsPartVI §1.1, clause (c)).

(a) The fibre frame `fib(f)` has as arithmetic and geometric complexes the fibres of `f` on them, with
the induced Frobenius and restriction; the shift `F[i]` shifts both complexes; the inclusion
`G[−1] → fib(f)` and the projection `fib(f) → F` are maps of frames and form a short exact sequence of
frames (short exact on both complexes). The product of a pair of frames indexed by the two ends is
taken complexwise.

(b) Goodness (CrystalsAndSyntomicWindowsPartVI §1.1, clause (a)): a frame whose two complexes are
acyclic is good; `F` good gives `F[−1]` good; `F` and `G` good give `fib(f)` good; a pair of good frames
has a good product.

Route. (a) is the short exact sequence of a mapping fibre, compatibly with `Φ` and `res`. (b) The
comparison map defining goodness is a map between acyclic complexes, a quasi-isomorphism modulo every
`n`. In a short exact sequence of frames the first term is good if the other two are, and the middle
term if the outer two are (CrystalsAndSyntomicWindowsPartVI §1.1, clause (c)): `F[−1]` is the first
term of `F[−1] → fib(id_F) → F`, whose middle term is acyclic; `fib(f)` is the middle term between
`G[−1]` and `F`; the product is the middle term of `0 → X₀ → X₀ × X_∞ → X_∞ → 0`. Status: T1.
(OAI26lib, SelmerComplexes/FrameOps.lean.)

*Needs:* CrystalsAndSyntomicWindowsPartVI §1.1 (clauses (a) and (c)).

**Checks.**

- `fib(id_F)` has acyclic complexes, so it is good for every frame `F`; for `F` the frame with
  `ar = geo = ℤ` in degree `0`, `res = id` and `Φ = id`, it is good while `F` is not: the Weil complex
  is `ℤ → ℤ` with zero differential, and `hs ⫽ n` fails to be a quasi-isomorphism on `H²`, where
  `W ⫽ n` has `ℤ/n` and `ar ⫽ n` has `0`.

### 5.18 The wide frame of a condition

Let `D` be a condition on `A` over `𝕋_p` (CrystalsAndSyntomicWindowsPartVI §1.1, clause (g)) and `D`'s
frame its Selmer frame (CrystalsAndSyntomicWindowsPartVI §1.1(h): the total complexes of the arithmetic and geometric cospans of `D`).

(a) For a cospan (CrystalsAndSyntomicWindowsPartVI §1.1(e)), its complex `C`, its total complex and the product of the `D_v` form a
short exact sequence; for the two cospans of `D` the `D_v` are groups in degree `0`, so the last term has
cohomology only in degree `0`.

(b) The maps `C → tot` of the two cospans form a map of frames from the compact frame of `A` (CrystalsAndSyntomicWindowsPartVI
§1.1(i)) to `D`'s frame, the *wide map*; the *ends frame* of `D` is the product over the two ends of the
point frames of the local groups of `D` (CrystalsAndSyntomicWindowsPartVI §1.1(d): the arithmetic and geometric local groups in degree
`0` with base and Frobenius); the projections form a map from `D`'s frame to the ends frame, and wide
map and projection are short exact.

(c) If the compact frame of `A` and the ends frame of `D` are good, `D`'s frame is good; if the compact
frame of `A` is good and `D` is sound (CrystalsAndSyntomicWindowsPartVI §1.1(g)), `D`'s frame is good.

(d) For `i ≥ 2` the wide map is bijective on `Hⁱ` of the arithmetic complexes.

Route. (a) The total complex is the fibre of `U ⊕ ∏_v D_v → ∏_v L_v`; projecting to `∏_v D_v` has kernel
the fibre of `U → ∏_v L_v`, the compact complex, and is onto in each degree. (b) by (a) on both
cospans, compatibly with base and Frobenius. (c) The middle term of a short exact sequence of frames
with good outer terms is good (CrystalsAndSyntomicWindowsPartVI §1.1(c)); soundness gives the
injectivity, exactness and cokernel conditions of the point-frame criterion of
CrystalsAndSyntomicWindowsPartVI §1.1(d) at each end, and 5.17(b) the product. (d) In the
long exact sequence of (a) for the arithmetic cospan, `H^(i−1)` and `Hⁱ` of the degree-`0` term vanish
for `i ≥ 2`. Status: T1. (OAI26lib, SelmerComplexes/Wide.lean.)

*Needs:* §5.17; CrystalsAndSyntomicWindowsPartVI §1.1 (clauses (c)–(i)).

**Checks.**

- For the condition with all local groups `0`, the ends frame is `0`, the total complexes are the
  compact complexes, and the wide map is the identity.
- *`i ≥ 2` is needed in (d).* For the cospan with `U = 0`, `L_v = ℤ` and `D_v = ℤ` with `inc_v = id`, in
  degree `0`, `H¹(C) = ℤ²` while the total complex, the fibre of an isomorphism, is acyclic.

### 5.19 Selmer frames and compact cohomology of the `ℓ^n`-torsion

Let `A` be ready at `ℓ` (4.12) and `D` a condition on `A` with multiplication by `ℓ` bijective on the
geometric local group `D_v^g` at both ends. For every `n` and `i` there is an additive isomorphism `e` from
`Hⁱ_c` of the `ℓ^n`-torsion of the geometric pocket of `A` (4.12(c)) onto `Hⁱ(T(D's frame, ℓ^n))` with
`e∘Hⁱ(Frobenius map) = Hⁱ(TΦ)∘e`.

Route. Multiplication by `ℓ^n` is bijective on each `D_v^g` (induction from `ℓ`). The Kummer sequence
`0 → A[ℓ^n] → A → A → 0` of the geometric pocket is short exact (tameness, AbelianDualityOnTori §2.7,
clause (b)), so the compact complex of the torsion maps quasi-isomorphically to the fibre of `ℓ^n` on
the compact geometric complex of `A` (for a short exact `0 → X → Y → Y → 0` with second map `ℓ^n`,
`X → fibre(ℓ^n on Y)` is a quasi-isomorphism). By 5.18(a) the fibre of `ℓ^n` on the inclusion into the
total complex of the geometric cospan has as cokernel the fibre of `ℓ^n` on `∏_v D_v^g` in degree `0`,
which is acyclic; so the inclusion is a quasi-isomorphism after taking fibres of `ℓ^n`, and the total
complex is `D`'s geometric complex. Frobenius compatibility is the naturality of both maps. Status:
T1. (OAI26lib, IntegralCellularCohomology/Compact.lean, compare.)

*Needs:* §§4.12, 5.16 and 5.18; AbelianDualityOnTori §2.7 (clause (b));
CrystalsAndSyntomicWindowsPartVI §1.1.

**Checks.**

- *The Kummer step needs `ℓ^n` onto.* For `Y = ℚ_ℓ/ℤ_ℓ` in degree `0`, `ℓ^n` is onto with kernel
  `X = ℤ/ℓ^n`, and `X → fibre(ℓ^n on Y)` is a quasi-isomorphism (`H⁰ = ℤ/ℓ^n`, `H¹ = 0`); for
  `Y = ℤ/ℓ^(2n)` and `X` its `ℓ^n`-torsion it is bijective on `H⁰`, but `H¹` of the fibre is `ℤ/ℓ^n`.

### 5.20 The class of the twisted length test and its instance

(a) *The class of the twisted length test*: (tame) for primes `p`, `ℓ` with `ℓ ≠ p`, every abelian scheme
`A` over `𝕋_p` and every condition `D` on `A` with multiplication by `ℓ` bijective on `D_v^g` at both
ends, `D`'s frame is tame at `ℓ`; (length) for such `p`, `ℓ`, `A` and every fraction `L` over `ℚ` with
`IsL(p, A, L)` (1.26), for all large `m` and every such `D`, `D`'s frame passes the test at `(ℓ, m)` with
value `padicValRat_ℓ(L(1 + ℓ^m))`.

(b) The tame class, the class of cells and the Frobenius-polynomial hypothesis give the class of the
twisted length test.

(c) *General form of (b).* The class of cells alone gives the class of the twisted length test.

Route. (b) Fix `p`, `ℓ`, `A`; `A` is ready at `ℓ` (4.12(a)); choose cells (the class of cells). (tame) For
`k > 0` and every `i`, `Hⁱ(T(D's frame, ℓ^k))` is isomorphic to `Hⁱ_c` of the `ℓ^k`-torsion of the
geometric pocket (5.19), which is finite and zero for `i ≠ 1, 2` by (finite) and (vanish) of 2.7(d) for
the compact model of 4.12(c). (length) Take coordinates `Φ₁`, `Φ₂` (3.9(c)). By 4.14 and `IsL`,
`gh_r(ratio(Φ₁, Φ₂)) = gh_r(image of L in ℚ_ℓ)` for all `r > 0` (1.1(b)), so by 1.1(c) they are cross-equal.
The numerator and denominator of the ratio, `det(1 − XΦ_i)`, and the denominator of the image of `L`
are nonzero; by 1.3(c) with `c = 1` there is `C` with `v_ℓ(P(1 + ℓ^m)) ≤ C·m` for each of them and all
large `m`, and `C·m ≤ ⌊m²/2⌋` once `m ≥ 2C`. Fix such `m`, `z = 1 + ℓ^m`, `n = m²`. By 1.2,
`det(1 − zΦ_i) ≠ 0` with valuation at most `⌊n/2⌋`, so `1 − zΦ_i` has inversion cost `⌊n/2⌋` (3.10(a)); by
1.3(a) the image of `L(z)` is `det(1 − zΦ₁)/det(1 − zΦ₂)`, so `padicValRat_ℓ(L(z)) = v_ℓ(det(1 − zΦ₁)) −
v_ℓ(det(1 − zΦ₂))`. For any `D` as in (length) and `i = 1, 2`, 5.19 and the invariance in 3.11 give
`len_ℓ(ker of the twist at (ℓ^n, z, i)) = len_ℓ(ker(1 − z·Hⁱ(Frobenius map)))` on `Hⁱ_c` of the
`ℓ^n`-torsion. (present) of 2.7(d) for the compact model of 4.12(c) gives
`0 → H¹_c → C₁(F_n) → C₂(F_n) → H²_c → 0` exact with commuting operators, and the coordinates `e¹_n`,
`e²_n` carry `φ` to `Φ_i mod ℓ^n`; 3.11 gives the difference of the two lengths as
`v_ℓ(det(1 − zΦ₁)) − v_ℓ(det(1 − zΦ₂))`. In the collection's Lean, the class of the twisted length test is
closed in the assembly file from the tame class, the class of cells and the Frobenius-polynomial
hypothesis (instances on the known side), so it is proved in the collection's Lean development. (c)
The tame class is AbelianDualityOnTori §1.3 (clause (d)) and the Frobenius-polynomial hypothesis is
NeronModelsAndHeightsPartII §1.6; apply (b).

Status: (a) a class; (b) T1 given 4.13; (c) T1. (OAI26lib, LeadingCoefficient/TwistTheory.lean,
TwistTheory; IntegralCellularCohomology/Twist.lean, estimate, cost, ratio_value, instTwistTheory;
Assembly/BirchSwinnertonDyer.lean, TwistTheory.functionBSD.)

*Needs:* §§1.1, 1.2, 1.3, 1.26, 2.7, 3.9, 3.10, 3.11, 4.12, 4.13, 4.14, 5.16 and 5.19;
CrystalsAndSyntomicWindowsPartVI §1.1; AbelianDualityOnTori §1.3;
NeronModelsAndHeightsPartII §1.6.

**Checks.**

- For the zero abelian scheme every L-fraction is cross-equal to `1`, `padicValRat_ℓ(L(1 + ℓ^m)) = 0`,
  and the frame of every condition with `ℓ` bijective on the geometric local groups passes with value
  `0` (5.19: the compact cohomology of the zero pocket vanishes).
- *The value can be nonzero.* The fraction `(1 − X, 1)`, the determinant fraction of the identity on
  one copy of `ℤ_ℓ`, has lead `(1, 1)` and value `v_ℓ(−ℓ^m) = m = v_ℓ(1) + 1·m` at `1 + ℓ^m`, the value
  of the frame of the second Check of 5.16.

### 5.24 The étale twisted length test on an open curve

Let `k` be a finite field with `q` elements and characteristic `p`, `U` a smooth affine curve over `k`
(separated, of finite type and of pure dimension `1`), `A` an abelian scheme over `U` (AbelianSchemesAndArithmeticModuli §A0.1), `ℓ ≠ p`
a prime and `L(U, A)` the fraction of 4.23(c). For `n ≥ 1` let `Hⁱ_n = Hⁱ_c(U_k̄, A[ℓ^n])` with the
geometric Frobenius `F` (EtaleCohomologyFoundations §F.10.2).

(a) For every `n ≥ 1`, every `Hⁱ_n` is finite and `Hⁱ_n = 0` for `i ≠ 1, 2`.

(b) There is `m₀` such that for every `m ≥ m₀`, with `n = m²` and `z = 1 + ℓ^m`,
`len_ℓ ker(1 − zF | H¹_n) − len_ℓ ker(1 − zF | H²_n) = padicValRat_ℓ(L(U, A)(z))`.

(c) If `(r, a)` is the lead of `L(U, A)`, the common value in (b) is `v_ℓ(a) + r·m` for all large `m`.

Route. (1) For the normalised system `K = (A[ℓ^n])_(n ≥ 1)` of 4.23(b), `RΓ_c(U_k̄, K_(ℤ_ℓ))` is a bounded
perfect complex `T` of `ℤ_ℓ`-modules with finitely generated cohomology and `T ⊗^L ℤ/ℓ^n ≅
RΓ_c(U_k̄, A[ℓ^n])` for every `n` (EtaleCohomologyFoundations §F.4.4), compatibly with Frobenius
(EtaleCohomologyFoundations §F.10.2b). (2) (a): `Hⁱ_n` is finite (EtaleCohomologyFoundations §F.3);
`H⁰_n = 0` (EtaleDualityAndPerverseSheaves §0.6, clause (b), on each connected component of `U_k̄`, a
smooth connected affine curve, `A[ℓ^n]` being locally constant constructible); `Hⁱ_n = 0` for `i > 2`, because on a compactification `Ū` of
dimension `1` it is `Hⁱ(Ū_k̄, j_!A[ℓ^n])` (EtaleCohomologyFoundations §F.2.5), zero above `2`
(EtaleCohomologyFoundations §F.3.0); negative degrees vanish. (3) Over the principal ideal domain
`ℤ_ℓ`, the universal coefficient sequences `0 → Hⁱ(T)/ℓ → Hⁱ(T ⊗^L 𝔽_ℓ) → H^(i+1)(T)[ℓ] → 0` and (2) for
`n = 1` give `Hⁱ(T)/ℓ = 0`, hence `Hⁱ(T) = 0` (Nakayama), for `i ∉ {1, 2}`, and `H¹(T)[ℓ] = 0`. (4) By
EtaleCohomologyFoundations §F.10.3 the Frobenius of `T` lifts to a chain endomorphism of a bounded
complex `P` of finite free `ℤ_ℓ`-modules representing `T`. The truncation `[P¹/im d⁰ → ker d²]` in degrees
`1`, `2` is quasi-isomorphic to `P` through `τ_(≤2)P`, compatibly with the lift; its terms are finite free
(`ker d² ⊆ P²`, and `P¹/im d⁰` is torsion-free: if `ℓy ∈ im d⁰` then `d¹y = 0` and the class of `y` in
`H¹(T)` is killed by `ℓ`, hence zero), and the comparisons, maps of bounded complexes of free modules
with acyclic cones, remain quasi-isomorphisms after `⊗ ℤ/ℓ^n`. So there are `d : P¹ → P²` and `F₁`, `F₂`
with `d∘F₁ = F₂∘d` and, for every `n`, `H¹_n ≅ ker(d mod ℓ^n)` and `H²_n ≅ coker(d mod ℓ^n)`, carrying `F`
to the maps induced by `F₁`, `F₂`. (5) 3.22 gives, for all large `m`, the identity (b) with
`R = Det(F₁)·Det(F₂)⁻¹` in place of `L(U, A)`. (6) The sequence
`0 → H¹(T)_(ℚ_ℓ) → P¹_(ℚ_ℓ) → P²_(ℚ_ℓ) → H²(T)_(ℚ_ℓ) → 0` is Frobenius-equivariant, so
`det(1 − TF₁)/det(1 − TF₂) = det(1 − TF | H¹_c(U_k̄, V_ℓA))/det(1 − TF | H²_c(U_k̄, V_ℓA))`
(DeligneWeightsAndPurity §0.8; `Hⁱ_c(U_k̄, V_ℓA) = Hⁱ(T) ⊗ ℚ_ℓ`, EtaleCohomologyFoundations §F.4.5), which
by 4.23(b) (the other degrees vanish rationally) is the series of the image of `L(U, A)`; by 1.3(a) the
values at `z` agree once both denominators are nonzero, and `v_ℓ` of the image of a rational number is
its `padicValRat` (`Padic.valuation_ratCast`). (7) (c) is 1.3(b). Status: T1. (OAI26lib,
LeadingCoefficient/TwistTheory.lean, the class of the twisted length test, of which (b) is the étale form
on every smooth affine curve, with no class.)

*Needs:* §§1.2, 1.3, 3.22 and 4.23; EtaleCohomologyFoundations §§F.2.5, F.3, F.3.0, F.4.4, F.4.5, F.10.2, F.10.2b and F.10.3;
EtaleDualityAndPerverseSheaves §0.6; AbelianSchemesAndArithmeticModuli §§A0.1 and A3.2; DeligneWeightsAndPurity §0.8;
Mathlib `Padic.valuation_ratCast`.

**Checks.**

- *A constant elliptic curve on `𝔾_m`.* For `k = 𝔽₃`, `U = 𝔾_m`, `E : y² = x³ − x` (four points, `a = 0`)
  and `ℓ = 2`: `H¹_n = E[2^n]` with `F = σ` and `H²_n = E[2^n](−1)` with `F = 3σ`, `σ` of eigenvalues
  `±i/√3` on `V₂E`. `det(1 − zσ) = 1 + z²/3` and `det(1 − 3zσ) = 1 + 3z²`; at `z = 1 + 2^m`, `m ≥ 2`, both
  have `2`-adic valuation `2` (they are `4(1 + 2^(m−1) + 2^(2m−2))/3` and `4(1 + 3·2^(m−1) + 3·2^(2m−2))`), so
  both kernels have length `2`, the length of `E(𝔽₃)[2^∞] = E(𝔽₃)`, and the value is `0 = v₂` of
  `L(U, E)(z) = (1 + z²/3)/(1 + 3z²)`.
- *Affineness is needed.* For `U = ℙ¹_k` (proper) and `A = E × ℙ¹`, `H⁰_c(ℙ¹_k̄, E[ℓ^n]) = E[ℓ^n] ≠ 0`, so
  (a) fails.

### Examples

- The frames of the conditions on the zero group, and the étale test for a constant elliptic curve on
  `𝔾_m` over `𝔽₃` at `ℓ = 2`.

### Dependencies

5.16 needs CrystalsAndSyntomicWindowsPartVI §1.1 (clause (a), frames and fibres); 5.17 needs
CrystalsAndSyntomicWindowsPartVI §1.1 (clauses (a), (c)); 5.18 needs 5.17 and
CrystalsAndSyntomicWindowsPartVI §1.1 (clauses (c)–(i)); 5.19 needs 4.12, 5.16, 5.18, AbelianDualityOnTori §2.7
(clause (b)) and CrystalsAndSyntomicWindowsPartVI §1.1; 5.20 needs 1.1, 1.2, 1.3, 2.7, 3.9, 3.10, 3.11,
4.12, 4.13, 4.14, 5.16, 5.19, 1.26 (L-fractions) and CrystalsAndSyntomicWindowsPartVI §1.1, and for
(c) AbelianDualityOnTori §1.3 (clause (d)) and NeronModelsAndHeightsPartII §1.6; 5.24 needs
1.2, 1.3, 3.22, 4.23, EtaleCohomologyFoundations §§F.2.5, F.3, F.3.0, F.4.4, F.4.5, F.10.2, F.10.2b and F.10.3,
EtaleDualityAndPerverseSheaves §0.6, AbelianSchemesAndArithmeticModuli §§A0.1 and A3.2 and
DeligneWeightsAndPurity §0.8.

## Downstream consumers

- FunctionFieldLeadingTermsPartII uses the families over the window of the line, with their Néron
  models and generic triples (1.27(a), (b)), throughout, and the goodness of fibres, shifts and products
  of frames (5.17(b)) and the wide map of a condition (5.18(b)–(d)) for the arithmetic package of a
  sound condition.
- FunctionFieldLeadingTermsPartIII uses Newton's recurrence (1.1(b)), the determinant fraction (1.2),
  the lead calculus and the `ℓ`-adic reading (1.3(a)–(c)), the two classes (1.5(a), (b)), inversion cost
  and the length of a square (3.10(a), (b)), the test (5.16) and the class of the twisted length test
  (5.20(a)) for its probe calculus and the input over the torus; its general forms use rationality with
  no hypothesis (4.23(d)), the class of the test from the class of cells (5.20(c)), and the class of cells
  with the route of its instance (2.7(e)) through the cells of a cut (2.25); its probe calculus can apply
  3.22 directly.
- FunctionFieldLeadingTermsPartIV uses fractions and the ghost calculus (1.1), the determinant fraction
  (1.2), leads (1.3(a)), trace sums and L-fractions (1.26), families over windows with their abelian
  schemes and generic triples (1.27) and the class of the sign (1.5(b)), which it proves; it names the
  classes of cells
  (2.7), of rationality on the torus (4.15) and of the twisted length test (5.20) as the homes of the
  formal library's terms in its assembly; and through it the family reaches the formal library's form of
  the joint of DivisorClassesOnSurfacesOverFiniteFields.
- TransferToTheTorus is to state its leading-term statement of a family in terms of the fractions and
  leads of 1.1(a) and 1.3(a), the trace sums and L-fractions of 1.26 and the families over windows of
  1.27, citing these sections rather than stating them again.
- AbelianDualityOnTori names the bounds and bridge classes of 2.7 as provenance of class arguments of
  the formal library, in prose.

## Provenance: the formal library and the manuscript

The statements of Layers 1–5 restate, in their own words and on the objects of the Conventions,
declarations of the formal library OAI26lib, folder `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, at
the commit the references give; each section names its files and declarations. The classes of
rationality, of cells and of the twisted length test are closed in the library's assembly file
(Assembly/BirchSwinnertonDyer.lean): GmRational.functionBSD and TwistTheory.functionBSD from the tame
class, the class of cells and the Frobenius-polynomial hypothesis, CellTheory.functionBSD from the bridge
and bounds classes and classes of the library's étale cohomology, and the class of the sign
(GmSign.functionBSD) from five classes, among them the library's resolution class.

The manuscript *The Tate conjecture for divisors in positive characteristic* (OAI26TCD) states in
Theorem 1.2 (p. 2) finiteness of `Ш` and the rank and leading-coefficient formula for every abelian
variety over a global function field, with `L(A, s)` the product of all local factors
`det(1 − TΦ_v | H¹(A_K̄, ℚ_ℓ)^(I_v))⁻¹` at `T = q_v^(−s)`, continued rationally by its Lemma 13.12. Its
Definition 13.5 (p. 64) defines the rational Tate module `V_l D` of a divisible group for every prime
`l`, `p` included, and the polynomials `P₀(t)` and `N(t) = det(1 − qtΦ | V_ℓD)` for `ℓ ≠ p`; its Lemma
13.12 (p. 70) states that `N(t)` is independent of `ℓ ≠ p`, lies in `ℤ[t]` with inverse roots of absolute
value `q`, and that `L(A, s) = det(1 − qtΦ | M ⊗ ℚ)·N(t)/(P₀(t)P₀(qt))` at `t = q^(−s)`, proved by the
Kummer sequence and the curve trace formula with `ℚ_ℓ` coefficients. Against this roadmap: (i) the
manuscript treats the complete L-function of `A` over `K` with every Euler factor; this roadmap treats
the incomplete L-function of an abelian scheme over the torus over `𝔽_p`, points of the torus only, in
the variable of 1.26, and over every scheme of finite type over a finite field (4.23); (ii) the
manuscript obtains the shape of `L(A, s)` as a quotient of determinants from the curve trace formula over
`ℚ_ℓ`; the formal library's route obtains rationality over `ℚ` from integral cells modulo `ℓ^n`, the
moment identity and descent from `ℚ_ℓ` (4.14, 4.15), with no statement on independence of `ℓ` or
integrality, which 4.23 adds; (iii) the manuscript has Tate modules for every prime, `p` included; here
`ℓ ≠ p` only; (iv) the `ℓ`-adic reading at `1 + ℓ^m` (1.3(b)), inversion costs and the length of a square
(3.10, 3.11, 3.22), the twisted length test and the comparison of Selmer frames with compact cohomology
of the `ℓ^n`-torsion (5.16–5.20, 5.24) have no counterpart in the manuscript.

## Scope and ownership

This roadmap owns, above: fractions over a commutative ring with their product, inverse, maps,
cross-equality, series, logarithmic derivative, ghost components and values (1.1(a)), and the calculus
of ghost components (1.1(b)–(d)); leads with their existence and uniqueness and their `ℓ`-adic reading
(1.3); the determinant fraction (1.2); descent (1.4); trace sums and L-fractions of a commutative group
over a scheme (1.26); the abelian scheme of a family over a window and the family over the window of
the line (1.27); the two classes on the torus as statements (1.5); traces modulo `n`, functors with an
operator, fibre and compact models, cells and the bounds and bridge classes (2.6, 2.7); points fixed by
powers of Frobenius on the torus (2.8); the cells of a cut of the torus and the comparison of pulling
pockets over `k_p` with compact cohomology (2.25); towers of lattices, inversion costs, lengths of
squares and of two cells and the length identity for two-term complexes (3.9–3.11, 3.22); the tower
of `ℓ^n`-torsion of a commutative group over the torus with its models, fibre traces, the moment
identity and rationality on the torus (4.12–4.15); the incomplete L-function of an abelian scheme over a
separated scheme of finite type over a finite field with its rationality and independence of `ℓ`
(4.23); and the twisted length test on frames and on open curves (5.16–5.20, 5.24).

It leaves to named roadmaps:

- NeronModelsAndHeights: the torus over `𝔽_p`, its two ends, the line and its window (§1.1), and Néron
  models over a base (§2.2);
- NeronModelsAndHeightsPartII: Frobenius polynomials of groups over finite fields, their trace, the
  Frobenius-polynomial hypothesis (§1.1) and its proof (§1.6);
- CrystalsAndSyntomicWindows: the geometric torus, `L_p^g` and `φ` (§1.1);
- CrystalsAndSyntomicWindowsPartVI: frames, maps and short exact sequences of frames with their
  goodness, point frames, cospans and pockets, the pockets of a group, conditions, Selmer frames and the
  compact frame (§1.1);
- CrystalsAndSyntomicWindowsPartVII: families over a window of a base, with the unique Cartesian arrows
  of the generic groups into the abelian schemes and the duality of the generic groups by the
  pulled-back class (§1.10);
- AbelianDualityOnTori: lisse sheaves, pulling, tameness and the tame class for every abelian scheme,
  torsion with supports, and the comparison of the compact complex of a pulling pocket over `𝔽_p` with
  étale compact support (§§1.1–1.3, 1.13, 2.7);
- AbelianDualityAndLifting: commutative groups, Cartesian arrows, abelian schemes and dual pairs over a
  base, and étale multiplication (§§1.1, 2.3);
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII: bases, windows and the finiteness of points over
  finite rings (§1.1), and the étale sheaf of points of a commutative group (§1.2);
- InverseGaloisAndArithmeticFundamentalGroups: the finite-coefficient trace formula (§IG.0.T2);
- DeligneWeightsAndPurity: the cohomological Euler product of a coefficient sheaf and its descent to `ℚ`
  (§1.10), and finite models (§5.2);
- EtaleCohomologyFoundations: compact supports, finiteness, adic and rational realisations, Frobenius
  and perfect-complex traces, with compact support on a curve as a fibre over the henselian local
  fields (§F.9);
- SchemeAndStackFoundations: images on sites, finite direct images and the étale cohomology of fields
  and henselian pairs (§§2.1, 2.11, 2.15);
- AbelianSchemesAndArithmeticModuli: abelian schemes, multiplication maps and Tate modules;
- FunctionFieldLeadingTermsPartIV: the proof of the class of the sign (1.5(b)), and the link to the
  joint of DivisorClassesOnSurfacesOverFiniteFields, which is prose there.

Already in the library, and not restated: the identity `(Σ_k tr(A^(k+1))X^k)·det(1 − XA) =
−d/dX det(1 − XA)` over every commutative ring (Tau Ceti `Matrix.mk_trace_pow_succ_mul_charpolyRev`),
which 1.2 reads on fractions; the uniqueness of a power series with given constant term and given
`X·f′/f` over a ring with unique division by positive integers (Tau Ceti
`PowerSeries.eq_of_X_mul_derivative_eq_mul`), which 1.1(d) reads on fractions; and the bijection between
the points of every scheme over a fixed field and the points over a larger field fixed by a set of
automorphisms (Tau Ceti `RingHom.fromSpecEquivOfRangeEq` and `AlgEquiv.fromSpecFixedFieldEquiv`), whose
case `𝕋_p` is 2.8. The class of cells is stated and applied; its instance needs cells functorial and
exact in every lisse sheaf at once, which 2.25 constructs from a cut of the torus; 4.23 and 5.24 give
rationality and the length identity without it.

## Exact supplier contracts

### From Mathlib

- `Polynomial`, `PowerSeries`, `PowerSeries.derivative`, `HasUniqueDiv` (1.1); `Matrix.charpolyRev`,
  `Matrix.eval_charpolyRev`, `RingHom.map_det` (1.2); `Polynomial.rootMultiplicity`,
  `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`, `Padic.valuation`,
  `Padic.valuation_ratCast`, `padicValRat` (1.3, 5.24); `finsum`, `GaloisField`,
  `CategoryTheory.Limits.pullback` (1.26); `LinearMap.trace`, `AddCommGroup.zmodModule`,
  `CategoryTheory.GrothendieckTopology.Point` (points of a site),
  `CategoryTheory.GrothendieckTopology.Point.sheafFiber` (stalks at a point, commuting with finite
  limits and finite colimits), `CategoryTheory.ObjectProperty.IsConservativeFamilyOfPoints` (fibre
  functors jointly reflecting isomorphisms), `AlgebraicGeometry.Scheme.smallEtaleTopology`,
  `AlgebraicGeometry.Scheme.pointSmallEtale` (the point of the small étale site given by a geometric
  point) and `AlgebraicGeometry.Scheme.isConservativeFamilyOfPoints_pointSmallEtale'` (geometric points
  at separable closures of the residue fields form a conservative family) (2.6, 3.9);
  `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale` (a map of étale sheaves bijective on stalks
  is an isomorphism) (2.25); `GaloisField`, `IsAlgClosed.lift` (2.8); `nonempty_sections_of_finite_inverse_system`,
  `surjective_of_mkQ_comp_surjective`, `Module.free_of_finite_type_torsion_free'`, `Module.finBasis`,
  `PadicInt.toZModPow` (3.9); `PadicInt.valuation`, `Submodule.smithNormalForm`, `Module.length`,
  `Matrix.adjugate` (3.10); `Matrix.charpoly_inv` (4.23).

### From Tau Ceti

- `PowerSeries.xLogDeriv`, `PowerSeries.signedLogDerivCoeff_mul`, `PowerSeries.signedLogDerivCoeff_inv`,
  `PowerSeries.signedLogDerivCoeff_one`, `PowerSeries.signedLogDerivCoeff_prod`,
  `PowerSeries.eq_of_X_mul_derivative_eq_mul` (RingTheory/PowerSeries/Derivative.lean; 1.1).
- `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (LinearAlgebra/Matrix/Charpoly/Newton.lean) and
  `Matrix.mk_trace_pow_succ_mul_charpolyRev` (LinearAlgebra/Matrix/Charpoly/Zeta.lean), over every
  commutative ring (1.2).
- `RingHom.fromSpecEquivOfRangeEq`, `AlgEquiv.fromSpecFixedFieldEquiv`
  (AlgebraicGeometry/RationalPoint/FixedField.lean) and
  `TauCeti.natCard_fixedField_zpowers_frobeniusAlgEquivOfAlgebraic_pow`
  (FieldTheory/Finite/SepClosedSubfield.lean) (2.8, 4.23).
- `Matrix.length_quotient_span_range_eq_addVal_det` (RingTheory/DiscreteValuationRing/Length.lean): over
  a discrete valuation ring the rows of a square matrix span a submodule of colength the valuation of
  the determinant (3.10).
- `TauCeti.TateModule`, `TauCeti.TateModule.proj_eq_zero_iff`, `TauCeti.TateModule.proj_surjective`,
  `TauCeti.TateModule.nonempty_linearEquiv_of_natCard` (Algebra/Module/Torsion/TateModule.lean) (4.13).
- `TauCeti.AlgebraicGeometry.AbelianScheme` (AlgebraicGeometry/AbelianScheme/Basic.lean), the abelian
  schemes of AbelianSchemesAndArithmeticModuli §A0.1 (4.12(e), 4.23, 5.24).
- `CategoryTheory.Sheaf.IsLocallyConstantIn` and
  `CategoryTheory.Sheaf.IsLocallyConstantIn.exists_sheafFiber_iso`
  (CategoryTheory/Sites/LocallyConstant/Basic.lean): sheaves on any site that are locally constant with
  values in a given class, and their fibres at a point lie in that class (2.6, 3.9).

### From TauCetiRoadmap.NeronModelsAndHeights

§1.1, clauses (a) and (b): `G_p`, the end maps, the torus with its two ends, the line `Line_p` and its
window, the torus being the complement of the ends in the projective line, for 1.5, 1.27, 2.25 and the
Conventions; §2.2, clause (a): Néron models of a commutative group over the function field of a base,
for 1.27.

### From TauCetiRoadmap.NeronModelsAndHeightsPartII

§1.1, clauses (a)–(d): the geometric Frobenius polynomial of a commutative group over a finite field
and its trace, the theorem for a group in six clauses, the Frobenius-polynomial hypothesis and its
consequences (the trace of the polynomial is the trace of geometric Frobenius on `V_ℓ`); §1.6: the
theorem holds for every good group over every finite field. For 1.5, 1.26, 4.13, 4.14, 4.15, 4.23 and
5.20.

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

§1.1, clause (a): `k_p`, its geometric Frobenius `φ`, `G_p^g`, `L_p^g` and the base change `c`, for 2.7,
2.8, 2.25 and the Conventions.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI

§1.1, clauses (a)–(i): frames and good frames with the fibre and its sign, maps and short exact
sequences of frames with the two cases of goodness, point frames and their criterion, banks, cospans and
pockets with their compact and total complexes, the pockets of a commutative group over the torus with
their base and Frobenius maps, conditions and sound conditions, the frame of a condition and the compact
frame; for 2.7, 2.25, 4.12 and 5.16–5.19.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVII

§1.10: a family over a window `w = (U, j)` of a base is a dual pair of projective abelian schemes over
`U`, commutative groups over the function field, their Néron models over the base with their Cartesian
arrows along the generic point, and Cartesian arrows of the two abelian schemes into the Néron models
along `j`; and the theorem that there is exactly one Cartesian arrow of each generic group into its
abelian scheme along the factorisation of the generic point through `U` compatible with the Néron
models, the two generic groups being in duality by the pull-back of the class of the pair. For 1.27,
and through it 1.5.

### From TauCetiRoadmap.AbelianDualityOnTori

§1.1 (the pockets recalled there), §1.2 clause (a) (lisse sheaves), §1.3 clauses (a)–(e) (pulling,
tameness for `n`, the tame class, the tame class as a theorem, and tameness of every abelian scheme over
`U_p`, projective or not, for every `n` prime to `p`), §1.13 (the comparison of the compact complex of a
pocket over the torus over `𝔽_p` that pulls, with torsion coefficients, with étale compact support,
natural in maps of pockets; 2.25(d) follows its route over `k_p`, and the remark on the bridge class of
2.7 uses the local form of its route), §2.7 clause (b) (torsion with supports: Kummer sequences of a
tame group and pulling of its torsion pockets); for 2.6, 2.7, 2.25, 3.9, 4.12, 4.13, 5.19 and 5.20.

### From TauCetiRoadmap.AbelianDualityAndLifting

its Conventions (commutative groups over a base, Cartesian arrows, good groups and abelian schemes),
§1.1 (clause (a3), comparing projective abelian schemes with the good projective groups of the formal
library; clause (b), pairings and dual pairs, whose fibres over fields are in duality) and §2.3, its
clause on étale multiplication (multiplication by an integer invertible on the base is étale on a smooth
commutative group), for 1.5, 1.26, 1.27, 4.13 and 4.23.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

its Conventions: bases, their function fields and generic points; §1.1: the properties of bases, windows
(clause (c)), and the finiteness of the points of a scheme quasi-compact and locally of finite type over
a finite ring with values in a finite local ring (clause (c)), for 1.26, 1.27 and the Conventions; §1.2,
clauses (a)–(c): the sheaf `A_s` of a commutative group scheme, its sections and stalks, functoriality and
pull-back over a morphism, for 4.12, 4.13 and the Conventions.

### From TauCetiRoadmap.RepresentationTheory/SchurWeyl

§7.8: the integral recurrence `r·c_r(A) = −Σ_(j=1)^r c_(r−j)(A)·tr(A^j)` for the coefficients of
`Matrix.charpolyRev` over every commutative ring, for 1.2.

### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology

§RD.6.24: rationality of a power series descends along field extensions, for 1.4.

### From TauCetiRoadmap.InverseGaloisAndArithmeticFundamentalGroups

§IG.0.T2 (the finite-coefficient Grothendieck–Lefschetz formula, for the instance of the class of cells
in 2.7), §IG.0.3 (local systems, for the remark of 3.9(b)).

### From TauCetiRoadmap.EtaleCohomologyFoundations

§0.7 (localisation with supports), §F.2.5 (compact supports computed on a compactification), §F.3.0 (the
dimension bound), §F.3 (finiteness and perfectness of `RΓ_c`, and affine Artin vanishing), §F.4.1
(normalised adic systems), §F.4.2 (realisation and limits), §F.4.4 (integral finiteness, perfectness and
derived reduction), §F.4.5 (rational realisation, finite-dimensional `Hⁱ_c`), §F.10.1 (rational points
as Frobenius-fixed points), §§F.10.2 and F.10.2b (Frobenius on cohomology, at finite level and through
realisation), §F.10.3 (lifts of endomorphisms of perfect complexes to bounded finite-projective
representatives), §F.6 (smooth purity: local cohomology at a closed point of a smooth curve, with
coefficients killed by an invertible integer, is the twisted stalk in degree `2`); for 2.7, 2.8, 2.25,
3.9, 4.15, 4.23 and 5.24. §F.9 (compact support on a curve as a fibre over the henselian local
fields): for a field `k`, a proper
`k`-scheme `X`, closed points of `X` whose local rings are discrete valuation rings, their open
complement `U` and an abelian sheaf `F` on `U` with torsion stalks, `RΓ_c(U, F)` is, naturally in `F`,
the fibre of restriction from `RΓ(U, F)` to the sum of the `RΓ(Spec K^h_i, F)`, `K^h_i` the fraction
field of the henselisation at the `i`-th point; for 2.25(d), with `k = k_p`, `X = ℙ¹` over `k_p` and
the two ends.

### From TauCetiRoadmap.EtaleDualityAndPerverseSheaves

§0.6, clause (b): `H⁰_c(X, F) = 0` for a smooth, separated, connected and affine `X` of dimension
`d ≥ 1` over a separably closed field `k` and a locally constant constructible sheaf `F` of
`O/π^m`-modules, `O` a discrete valuation ring of residue characteristic `ℓ` invertible in `k` and
`m ≥ 1` (or a lisse `ℚ_ℓ`-sheaf); 2.7 and 5.24 apply it with `O = ℤ_ℓ` to connected smooth affine curves
over `k̄`. The bound `d ≥ 1` excludes `X = Spec k`, where `H⁰_c(X, ℤ/ℓ) = ℤ/ℓ`.

### From TauCetiRoadmap.DefectOfValuedFields

§4.1 (Krasner's lemma over a henselian field, and separable algebraic closedness of a henselian field in
its completion), for 2.25(d) and the route of the bridge class of 2.7: the end fields `L_p^g` and
`k_p((X))` over `k_p` are henselian and contain the henselisations of `k_p(T)` at the ends as dense
subfields, so their absolute Galois groups agree.

### From TauCetiRoadmap.SchemeAndStackFoundations

§2.1 (inverse and direct images on sites, for arrows over a morphism) and §2.11
(exactness of finite direct images, for the bridge class), for the Conventions and 2.7; §2.15 (the étale
cohomology of a field is the continuous cohomology of its absolute Galois group, Gabber's theorem for
henselian pairs, and étale cohomology of a limit of schemes as the colimit), for 2.25(d) and the route
of the bridge class of 2.7.

### From TauCetiRoadmap.FunctionFieldArithmetic

§5.1 (the logarithmic derivative of an Euler product) and §5.7 (characteristic series of perfect
complexes and L-functions of local systems with finite coefficients), for the remark 4.15(b).

### From TauCetiRoadmap.DeligneWeightsAndPurity

§0.8 (multiplicativity of the characteristic polynomial along an invariant subspace, for 5.24), §0.10
(`−tD′/D = Σ tr(F^n)t^n` for `D = det(1 − tF)`, for 4.23), §1.10 (rational finite-field zeta functions
and the coefficient form: for a constructible finite-model coefficient sheaf the Euler product is the
alternating product of the characteristic polynomials of Frobenius on compact cohomology, rational over
the coefficient field and over `ℚ` when its Euler-series coefficients lie in `ℚ`; for 4.23(b), (c) and
the remark 4.15(b)) and §5.2 (finite models: a constructible sheaf is finite-model when, on each
stratum where it is lisse, it has a lisse integral lattice over the ring of integers of a finite
extension of `ℚ_ℓ`; for the remark 4.15(b)).

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A0.1 (abelian schemes), §A3.2 (multiplication maps: `A[n]` finite étale of rank `n^(2g)` where `n` is
invertible), §A4.1 (the integral Tate module as a lisse `ℤ_ℓ`-sheaf with geometric fibres the Tate modules
of the points), §A6.11 (the characteristic polynomial of an endomorphism on `V_ℓ` has integer
coefficients independent of `ℓ`), for 4.12, 4.15, 4.23 and 5.24.

### From TauCetiRoadmap.WeightsInEtaleCohomology

§2.1: geometric Frobenius acts on `V_ℓ A` of an abelian variety over a finite field as the inverse of
the Frobenius endomorphism, for 4.23.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, github.com/openai/math,
  folder `lean/OAI`, commit 25d68c0 (2026). Machine-written, not refereed; read as text. Files under
  `AlgebraicGeometry/FunctionFieldBSD`: DualAbelianFamily.lean, LFunctions (Defs, Ghost, Det, Lead,
  Padic, Descend, L, Special), CompactSupportCohomology (ZTrace, Obs, CellTrace, Bounds, Bridge, Coast,
  BuildSkeleton, CellTheory), IntegralCellularCohomology (FixEquiv, Lattice, ShLattice, Moment, Square,
  Kummer, Fiber, Rational, Compact, Twist), LeadingCoefficient (DetSquare, Tests, TwistTheory),
  SelmerComplexes (FrameOps, Wide), FrobeniusPolynomials (Spec, Division, Tate) and
  Assembly/BirchSwinnertonDyer.lean; `LinearAlgebra/DeterminantDerivative.lean`; and, under
  `NumberTheory/Transcendence`, Deep/ATower.lean, Deep/ATower/Finite.lean and
  MixedTate/AV/Division.lean.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release
  preprint, December 19, 2026 edition, github.com/openai/math, commit 25d68c0. Not peer reviewed. §1.2
  and Theorem 1.2 (p. 2), Definition 13.5 (p. 64), Lemma 13.12 and its proof (p. 70).
- [deligne-weil-i] P. Deligne, *La conjecture de Weil. I*, Publications Mathématiques de l'IHÉS 43
  (1974), 273–307. (1.14.1)–(1.14.3), p. 279: Grothendieck's cohomological expression of the L-function of
  a `ℚ_ℓ`-sheaf on a variety over a finite field.
