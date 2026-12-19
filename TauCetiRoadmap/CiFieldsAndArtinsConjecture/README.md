# Roadmap: C_i fields and Artin's conjecture for almost all primes

**Summary.** A field `K` is *`C_i`* when every form of degree `d ≥ 1` over `K` in more than `dⁱ`
variables has a nontrivial zero. `C_0` fields are the algebraically closed ones. Finite fields are
`C_1`, by Chevalley–Warning. By the Tsen–Lang theorem, an extension of transcendence degree `j` of
a `C_i` field is `C_{i+j}`; Tsen's theorem, that a function field in one variable over an
algebraically closed field is `C_1`, is the case `i = 0`, `j = 1`. The property passes to
systems: over a `C_i` field, `r` forms of degree `d` in more than `r·dⁱ` variables have a common
nontrivial zero. An algebraic extension of a `C_i` field is again `C_i`, and over a `C_1` field the
norm map of every finite extension is onto.

Over complete discretely valued fields, Greenberg's approximation theorem turns approximate zeros
into exact ones: a system of polynomials over a complete discrete valuation ring with a zero
modulo every power of the maximal ideal has a zero. With it, `k((t))` is `C_{i+1}` whenever `k` is
`C_i`. So `𝔽_q((t))` is `C_2`, and every system of forms over it of degrees `d₁, …, d_r` in more
than `d₁² + ⋯ + d_r²` variables has a common nontrivial zero. Lang proved that `k((t))` and the
fraction field of the Witt vectors `W(k)` are `C_1` when `k` is algebraically closed.

Artin conjectured that `ℚ_p` is `C_2`. Terjanian's form of degree `4` in `18` variables, with no
nontrivial zero over `ℚ₂`, shows that it is not. Ax and Kochen proved that the conjecture holds
for almost all `p`. For every `d₁, …, d_r` there is a finite set of primes `A` such that, for
`p ∉ A`, every system of forms over `ℚ_p` of degrees `d₁, …, d_r` in more than `∑ d_j²` variables
has a common nontrivial zero. The proof transfers the statement for `𝔽_p((t))` to `ℚ_p`, since a
fixed sentence of the language of rings has the same truth value in the two fields for all large
`p`. The same transfer gives Ax–Kochen's lifting theorem: for polynomials over `ℤ` and almost
all `p`, every zero modulo `p` lifts to a zero in `ℤ_p`. With it, Lang's conjecture follows:
polynomials over `ℤ` without constant term, whose degrees sum to less than the number of variables,
have a common nontrivial zero in `ℚ_p` for almost all `p`. The exceptional set of Artin's conjecture is computable from `d`.

The roadmap builds on QuadraticFormInvariantsPartII, which supplies `C_i` fields for single forms,
Lang–Nagata and the Tsen–Lang theorem; on LogicAndDefinabilityInNumberTheory, which supplies the
transfer between `ℚ_p` and `𝔽_p((t))` for large `p`; on AxKochenErshov, which supplies the theory
of henselian fields of residue characteristic `0` and the axioms of `Th(ℚ_p)`, used for the
computability of the exceptional set; on GeometricMotivicIntegration, which supplies Greenberg's
approximation theorem; on PadicallyClosedFields, whose fields of `p`-rank `1` inherit Artin's
conjecture from `ℚ_p`; and on Mathlib's Chevalley–Warning theorem. SchemeAndStackFoundations states
Tsen's theorem with its consequences for the Brauer group.

Layer 0 extends QuadraticFormInvariantsPartII's theory of `C_i` fields to `C_i(d)` and to systems
of forms of several degrees: definitions, finite fields, algebraic extensions and norms, and the
Tsen–Lang theorem for systems. Layer 1 applies Greenberg's approximation theorem to forms and
proves Lang's theorems on complete discretely valued fields. Layer 2 is Artin's conjecture for
almost all `p`, Ax–Kochen's lifting theorem, and the computability of the exceptional set.

## Conventions

- **Forms.** A form of degree `d` in `n` variables over a field `K` is an
  `f : MvPolynomial (Fin n) K` with `f.IsHomogeneous d` (Mathlib `MvPolynomial.IsHomogeneous`). The
  zero polynomial is a form of every degree. A *nontrivial zero* is an `x : Fin n → K` with
  `x ≠ 0` and `MvPolynomial.eval x f = 0`. For `d : Fin r → ℕ`, `HasCommonZeros K d n` says that
  every family `f : Fin r → MvPolynomial (Fin n) K` with `f j` a form of degree `d j` has a common
  nontrivial zero.
- **`C_i`.** `IsCi i K` is QuadraticFormInvariantsPartII's predicate (§5.1), with its argument
  order: every form of degree `d ≥ 1` in `n > dⁱ` variables has a nontrivial zero. Degree `0` is
  excluded, since a nonzero constant has no zero. This is Serre's property `(C_i)` (Serre II.4.5) and
  Fried–Jarden's `C_i` (Def. 21.2.1, which counts the variables `X₀, …, X_n`). `IsCiOfDegree i d K`
  (Lang's `C_i(d)`) is `HasCommonZeros K ![d] n` for every `n > dⁱ`.
- **`C_i` for systems.** `IsCiForSystems i K` is `HasCommonZeros K d n` for every `r`, every
  `d : Fin r → ℕ` with all `d j ≥ 1`, and every `n > ∑ j, d j ^ i`. It implies `IsCi i K` (the case
  `r = 1`). The sharp bound in Ax–Kochen's Theorem 5 is this property for `i = 2`.
- **Local fields.** `ℚ_p` is Mathlib's `ℚ_[p]` with `ℤ_[p]` and `PadicInt.toZMod`, and `𝔽_p((t))`
  is `LaurentSeries (ZMod p)`. A *complete discrete valuation ring* is an `R` with
  `IsDiscreteValuationRing R` and `IsAdicComplete (IsLocalRing.maximalIdeal R) R`.
- **Sentences.** Ring sentences are Mathlib `FirstOrder.Language.ring` sentences, realized in a
  field through `FirstOrder.Ring.CompatibleRing`, as in LogicAndDefinabilityInNumberTheory §1.5.

## Layer 0: C_i fields

QuadraticFormInvariantsPartII Layer 5 owns `C_i` fields for single forms: the predicate `IsCi i K`
(§5.1), the projective dimension theorem (§5.2), finite fields (§5.3), Lang–Nagata for systems of
one degree (§5.4), algebraic extensions (§5.5) and the Tsen–Lang theorem (§5.6). This layer adds
`C_i(d)`, the property for systems of several degrees, and norms over `C_1` fields.

### 0.1 Definitions and first properties

`IsCi i K` is QuadraticFormInvariantsPartII's `IsCi` (§5.1), with its monotonicity in `i` and
`IsCi 0 K ↔ IsAlgClosed K`. `HasCommonZeros`, `IsCiOfDegree` and `IsCiForSystems` are defined here,
as in the conventions. API:

- `IsCi i K ↔ ∀ d ≥ 1, IsCiOfDegree i d K`, by unfolding;
- `IsCiForSystems i K → IsCi i K` (the case `r = 1`), and `IsCiForSystems i K → IsCiForSystems j K`
  for `i ≤ j`, since `d_jⁱ ≤ d_jʲ` (Fried–Jarden Def. 21.2.1);
- the properties are invariant under ring isomorphism, and adding variables preserves a common
  nontrivial zero: `HasCommonZeros K d n → HasCommonZeros K d m` for `n ≤ m`. So `IsCiOfDegree i d K`
  holds as soon as forms in `dⁱ + 1` variables have nontrivial zeros;
- *Algebraically closed fields are `C_0` for systems*: `∑ d_j⁰ = r`, so this is the projective
  dimension theorem of QuadraticFormInvariantsPartII §5.2, that `r` forms of positive degree in
  `n > r` variables over an algebraically closed field have a common nontrivial zero.

*Needs:* QuadraticFormInvariantsPartII §§5.1–5.2; Mathlib `MvPolynomial.IsHomogeneous`,
`MvPolynomial.eval`.

**Checks.**

- `ℚ_p` is not `C_1`: the quaternary quadratic form `x² − u y² − p z² + u p w²`, `p` odd and
  `u ∈ ℤ` a non-square modulo `p`, and `x² + y² + z² + w²` for `p = 2`, have no nontrivial zero
  over `ℚ_p`, and `4 > 2`. These are the reduced norms of the quaternion division algebra.
- `𝔽_q` is not `C_0`: `x² − c y²` with `c` a non-square of `𝔽_q`, `q` odd, and
  `x² + x y + c y²` with `X² + X + c` irreducible, `q` even, has no nontrivial zero.

### 0.2 Finite fields

*Chevalley–Warning*: a finite field is `C_1` for systems (Fried–Jarden Lem. 21.2.3,
Prop. 21.2.4; Serre II.3.3(a)). For forms `f_j` of degrees `d_j ≥ 1` with `∑ d_j < n`, Mathlib's
`char_dvd_card_solutions_of_sum_lt` makes the number of common zeros divisible by the
characteristic, and `0` is one of them. The case of one form is QuadraticFormInvariantsPartII §5.3.

*Needs:* Mathlib `char_dvd_card_solutions_of_sum_lt`; §0.1.

**Checks.**

- The bound is sharp: for `𝔽_{q²}/𝔽_q` with basis `1, w`, the norm form `N(x + w y)` has degree `2`
  in `2` variables and no nontrivial zero over `𝔽_q`.
- For `d = 2`, `n = 3` this agrees with Tau Ceti's `QuadraticForm.not_anisotropic_of_finite`: a
  quadratic form in three variables over a finite field is isotropic.

### 0.3 Algebraic extensions and norms

- *Algebraic extensions, for systems* (Fried–Jarden Prop. 21.2.12, Part B; Serre II.4.5(a) for
  single forms): an algebraic extension of a field that is `C_i` for systems is `C_i` for systems.
  For single forms this is QuadraticFormInvariantsPartII §5.5. A system has finitely many
  coefficients, so it suffices that `L/K` is finite, of degree `e` with basis `w₁, …, w_e`. Writing
  each variable as `∑ Z_k w_k` turns a form of degree `d_j` in `n` variables over `L` into `e` forms
  of degree `d_j` in `n e` variables over `K`. The forms coming from all the `f_j` number `e` per `j`,
  and `e ∑ d_j^i < n e`, so the hypothesis on systems applies directly.
- *Norms* (Serre II.3.2 Prop. 8(b)): if `K` is algebraic over a `C_1` field and `L/K` is finite, then
  `Algebra.norm K : L → K` maps `Lˣ` onto `Kˣ`. `K` is `C_1` by QuadraticFormInvariantsPartII §5.5.
  For `a ∈ Kˣ` and `[L : K] = d`, the form `N_{L/K}(x) − a x₀ᵈ` in `d + 1` variables has a nontrivial
  zero, and `x₀ ≠ 0` there.

*Needs:* QuadraticFormInvariantsPartII §5.5; Mathlib `Algebra.IsAlgebraic`, `Algebra.norm`,
`Module.finrank`; §0.1.

### 0.4 The Tsen–Lang theorem for systems

*Tsen–Lang for systems* (the systems form of Fried–Jarden Prop. 21.2.12): if `K` is `C_i` for
systems and `L/K` has transcendence degree `j`, then `L` is `C_{i+j}` for systems. For single forms
this is QuadraticFormInvariantsPartII §5.6 (Serre II.4.5(b), Lang 1952 completed by Nagata 1957).
`L` is algebraic over `K(x₁, …, x_j)` for a transcendence basis (Mathlib `IsTranscendenceBasis`), so
by §0.3 it suffices that `K(t)` is `C_{i+1}` for systems. Clear denominators so that the forms
`f_j` of degrees `d_j` in `n > ∑ d_j^{i+1}` variables have coefficients in `K[t]` of degree at most
`ρ`. Substitute `x_m = ∑_{k ≤ s} Y_{m k} tᵏ` and compare coefficients of powers of `t`. The forms
coming from `f_j` number `d_j s + ρ + 1`, all of degree `d_j` over `K`, in `n(s + 1)` variables, and
`n(s + 1) > s ∑ d_j^{i+1} + (ρ + 1) ∑ d_j^i` once `s ≥ (ρ + 1) ∑ d_j^i`, so the hypothesis on systems
applies directly.

- *Tsen's theorem for systems*: a field of transcendence degree `1` over an algebraically closed
  field is `C_1` for systems (the case `i = 0` with §0.1). Its `C_1` statement is
  SchemeAndStackFoundations §2.16 (`tsen_theorem`) and a case of QuadraticFormInvariantsPartII §5.6.
- `𝔽_q(t₁, …, t_j)` and its algebraic extensions are `C_{j+1}` for systems (§0.2).

*Needs:* Mathlib `IsTranscendenceBasis`, `RatFunc`, `Polynomial`; §§0.1–0.3.

**Checks.**

- `ℂ(t)` is `C_1` and not `C_0`: `x² − t y²` has no nontrivial zero, since `t` is not a square.
- `ℂ(s, t)` is not `C_1`: `x² − s y² − t z²` has no nontrivial zero. For the `t`-adic valuation,
  `v(x² − s y²)` is even, since `s` is not a square in `ℂ(s)`, while `v(t z²)` is odd.

## Layer 1: complete discretely valued fields

### 1.1 Approximate zeros of forms

Greenberg's approximation theorem is GeometricMotivicIntegration §1.1, stated and proved there in
Greenberg's generality (Greenberg Thm. 1 and Cors. 1–2, p.59). For a complete discrete valuation
ring `R` with uniformizer `t`, the completion is `R` itself, and it reads: for polynomials
`F = (F₁, …, F_r)` over `R` in `n` variables there are `N ≥ 1`, `c ≥ 1`, `s ≥ 0` such that for every
`ν ≥ N` and every `x ∈ Rⁿ` with `F(x) ≡ 0 mod tᵛ` there is `y ∈ Rⁿ` with `F(y) = 0` and
`y ≡ x mod t^{⌊ν/c⌋ − s}`. This roadmap uses it for `R = k[[t]]` (§1.2) and `R = W(k)` (§1.3).

The target here is the consequence for forms, the form in which §§1.2–1.3 use it: if for every `ν`
the `F_j` have a common zero modulo `tᵛ` with some coordinate a unit, then they have a common zero
in `Rⁿ` with some coordinate a unit, so a common nontrivial zero over `Frac R`. Some index `m` is
the unit coordinate for infinitely many `ν`. Take such a `ν` with `ν ≥ N` and `⌊ν/c⌋ − s ≥ 1`; the
`y` of the theorem has `y_m ≡ x_m mod t`, a unit. This is Greenberg's Cor. 2 for the closed
subscheme of projective space over `R` cut out by forms, as the proof of his Thm. 2 uses it (p.62).

*Needs:* GeometricMotivicIntegration §1.1; Mathlib `IsDiscreteValuationRing`, `IsAdicComplete`.

**Checks.**

- The unit coordinate cannot be dropped. `0` is a zero of every form modulo every `tᵛ`, while
  `X² − tY²` has no nontrivial zero over `Frac R`: `v(x²)` is even and `v(t y²)` is odd.
- Infinitely many `ν` suffice, since a zero modulo `t^{ν'}` is one modulo `tᵛ` for `ν ≤ ν'`.

### 1.2 Power series fields

*Greenberg's Theorem 2* (p.62): if `k` is `C_i`, then `k((t))` is `C_{i+1}`. The same holds for
systems. A form, or a system, over `k((t))` may be taken over `k[[t]]`. Its truncation modulo `tᵛ`
has coefficients in `k[t]`, and `k(t)` is `C_{i+1}` by QuadraticFormInvariantsPartII §5.6, and
`C_{i+1}` for systems by §0.4. Clearing a power of `t` from a nontrivial zero over `k[t]` gives one
with a coordinate not divisible by `t`. That is a zero
modulo `tᵛ` with a unit coordinate, and §1.1 gives one over `k[[t]]`. Lang did the cases `k` finite
and `k` algebraically closed (Greenberg p.62). For `k` of characteristic `0` the statement is also
Ax–Kochen III's Lemma (p.444), through the henselization of `k(t)`.

- `𝔽_q((t))` is `C_2` for systems: every system of forms of degrees `d₁, …, d_r ≥ 1` in
  `n > ∑ d_j²` variables has a common nontrivial zero (§0.2).
- `k((t))` is `C_1` for systems when `k` is algebraically closed.

*Needs:* QuadraticFormInvariantsPartII §5.6; Mathlib `LaurentSeries`, `PowerSeries`; §§0.2, 0.4 and
1.1.

**Checks.**

- `𝔽_p((t))` is not `C_1` for `p` odd: `x² − u y² − t z² + u t w²`, `u` a non-square of `𝔽_p`, has
  no nontrivial zero, as for `ℚ_p` in §0.1.
- `ℂ((t))` is not `C_0`, since `t` is not a square, and it is `C_1`.

### 1.3 Lang's theorem in mixed characteristic

*Lang's theorem* (Lang 1952; Serre II.3.3(c)): for `k` algebraically closed of characteristic `p`,
the fraction field of Mathlib's `WittVector p k` is `C_1`, and so is every finite extension of it
(QuadraticFormInvariantsPartII §5.5). The route is Greenberg's Note 1 (p.62), in two steps.

- For a form `f` of degree `d` in `n > d` variables over `W(k)`, there is for every `ν` a zero of
  `f` modulo `pᵛ` with a unit coordinate. This step is Lang 1952, p.384, cited by its locator alone:
  Greenberg's Note 1 gives no more than the reference, and the page was not read for this roadmap.
- §1.1 lifts these approximate zeros to a zero over `W(k)` with a unit coordinate.

The equal-characteristic analogue is §1.2 with `i = 0`.

*Needs:* QuadraticFormInvariantsPartII §5.5; Mathlib `WittVector`,
`WittVector.isDiscreteValuationRing`, `FractionRing`; §1.1.

**Checks.**

- The completion of the maximal unramified extension of `ℚ_p` is the fraction field of
  `W(𝔽̄_p)`, by the universal property of AxKochenErshov §5.5, so it is `C_1`. `ℚ_p`, whose residue
  field is not algebraically closed, is not `C_1` (§0.1).

## Layer 2: Artin's conjecture for almost all primes

### 2.1 The sentences

For `d : Fin r → ℕ` and `n`, there is a ring sentence `σ(d, n)` with `K ⊨ σ(d, n)` exactly when
`HasCommonZeros K d n`, for every field `K` with a compatible ring structure. It quantifies
universally over the coefficients of the general forms of degrees `d j` in `n` variables, one for
each monomial of degree `d j`, and existentially over `x` with some `x_m ≠ 0`.
By §0.1, `HasCommonZeros K d (∑ d_j² + 1)` gives `HasCommonZeros K d n` for every `n > ∑ d_j²`. So
"`C_2` for systems of degrees `d`" is the single sentence `σ(d, ∑ d_j² + 1)`.

*Needs:* Mathlib `FirstOrder.Language.ring`, `FirstOrder.Ring.CompatibleRing`,
`MvPolynomial.IsHomogeneous`; §0.1.

### 2.2 Artin's conjecture for almost all `p`

*Ax–Kochen I, Thm. 5* (p.627): for every `r` and `d : Fin r → ℕ` with all `d j ≥ 1` there is a
finite set `A(d)` of primes such that, for every prime `p ∉ A(d)`, every system of forms over `ℚ_p`
of degrees `d j` in `n > ∑ d_j²` variables has a common nontrivial zero. For `r = 1` this is
statement (1) of the introduction (p.605): `ℚ_p` is `C_2(d)` for `p ∉ A(d)`. The proof applies
LogicAndDefinabilityInNumberTheory §1.5 (`ax_kochen_ring`) to `σ(d, ∑ d_j² + 1)` of §2.1, which holds
in every `𝔽_p((t))` by §1.2.

Over a number field `k` with ring of integers `O`: for every `d` there is a finite set of primes `𝔭`
of `O` such that the completion `k_𝔭` is `C_2` for systems of degrees `d` outside it. This is
LogicAndDefinabilityInNumberTheory §1.5(a), with `K₁ = k_𝔭` and `K₂ = (O/𝔭)((t))`, whose residue
fields are both `O/𝔭` as `O`-algebras, and §1.2 for `K₂`.

*Needs:* LogicAndDefinabilityInNumberTheory §1.5; §§1.2 and 2.1.

### 2.3 Lifting zeros modulo `p`

- *Ax–Kochen I, Thm. 1* (p.610): for polynomials `f₁, …, f_r` over `ℤ` in `n` variables, for all
  but finitely many `p`, every common zero of the `f_j` in `𝔽_pⁿ` is the reduction of a common zero
  in `ℤ_pⁿ`. The statement "every residue zero lifts" is a sentence of the Denef–Pas language with
  coefficients from `ℤ`. The residue of `x` with `ord x ≥ 0` is `ac(x)` when `ord x = 0` and `0` when
  `x = 0` or `ord x > 0`. In `𝔽_p((t))` it holds for every `p`, by the constant series. So
  LogicAndDefinabilityInNumberTheory §1.5(a), with `O = ℤ`, `K₁ = ℚ_p`, `K₂ = 𝔽_p((t))`, gives it for
  large `p`.
- *Lang's conjecture* (Ax–Kochen I, Cor. to Thm. 1, p.611): if `f₁, …, f_r` over `ℤ` have no
  constant term and `∑ deg f_j < n`, then for all but finitely many `p` they have a common nontrivial
  zero in `ℚ_p`. Mathlib's `char_dvd_card_solutions_of_sum_lt` gives a common nonzero zero in `𝔽_pⁿ`,
  and its lift is nonzero.

*Needs:* LogicAndDefinabilityInNumberTheory §1.5; Mathlib `char_dvd_card_solutions_of_sum_lt`,
`PadicInt.toZMod`.

### 2.4 p-adically closed fields of p-rank one

For `p ∉ A(d)` of §2.2, every `p`-adically closed field of `p`-rank `1` is `C_2` for systems of
degrees `d`. It is elementarily equivalent to `ℚ_p` (PadicallyClosedFields §3.3, with `d = 1`), and
`σ(d, ∑ d_j² + 1)` is a ring sentence. In particular this holds for the field `ℚ_p ∩ ℚᵃˡᵍ` of
algebraic `p`-adic numbers.

*Needs:* PadicallyClosedFields §3.3; §§2.1–2.2.

### 2.5 The exceptional set is computable

*Ax–Kochen III, Thm. 9* (p.445): there is a computable `q : ℕ → ℕ` with `q(d) ≥ 1` such that, for
every `d ≥ 1` and every prime `p`, `ℚ_p` fails to be `C_2(d)` exactly when `p ∣ q(d)`. The proof
(pp.444–446) has three steps.

- Let `T₀` be the `valLang`-theory of henselian valued fields whose value group is a `ℤ`-group;
  it is recursively enumerable. Let `T` be `T₀` together with: the residue field has
  characteristic `0` and is `C_1`. The last condition is the residue-field translation
  (AxKochenErshov §0.2) of the sentences `σ(![e], e + 1)`, one for each `e ≥ 1`. Every model `V` of
  `T`, with residue field `k`, is elementarily equivalent to `k((t))` (AxKochenErshov §5.3,
  SaturationAndQuantifierElimination §3.3), and `k((t))` is `C_2` by §1.2. So
  `T ⊨ σ(![d], d² + 1)`.
- Let `α_m` be the conjunction of the residue translations of `σ(![e], e + 1)` for `e ≤ m` and of
  `q ≠ 0` for the primes `q ≤ m`; it is computable from `m`. `T` is `T₀` with all the `α_m`, so by
  compactness (Mathlib `models_iff_finset_models`) `T₀ ⊨ α_m → σ(![d], d² + 1)` for some `m`. One
  enumeration of the consequences of `T₀` (SaturationAndQuantifierElimination §4.2) finds such an
  `m`. `ℚ_p` is a model of `T₀` and `α_m` for `p > m`, by §0.2, so `ℚ_p` is `C_2(d)` for `p > m`.
- For `p ≤ m`, decide `ℚ_p ⊨ σ(![d], d² + 1)`. Let `β_p` say that `p ≠ 0`, that the residue field
  has `p` elements, and that `p` generates the maximal ideal; it is computable from `p`. By
  AxKochenErshov §6.1 the models of `T₀` and `β_p` are the valued fields elementarily equivalent to
  `ℚ_p`, so exactly one of `T₀ ⊨ β_p → σ(![d], d² + 1)` and `T₀ ⊨ β_p → ¬σ(![d], d² + 1)` holds, and
  the same enumeration finds which. Then `q(d)` is the product of the primes `p ≤ m` at which `σ`
  fails.

*Needs:* AxKochenErshov §§0.2, 5.3, 6.1; SaturationAndQuantifierElimination §§3.3, 4.2;
Mathlib `Computable`, `FirstOrder.Language.Theory.models_iff_finset_models`; §§0.2, 1.2 and 2.1.

**Checks.**

- *Terjanian's form.* Let
  `G(x₁, x₂, x₃) = x₁⁴ + x₂⁴ + x₃⁴ − (x₁²x₂² + x₁²x₃² + x₂²x₃²) − x₁x₂x₃(x₁ + x₂ + x₃)` and
  `F = G(x₁, x₂, x₃) + G(x₄, x₅, x₆) + G(x₇, x₈, x₉) + 4·(G(y₁, y₂, y₃) + G(y₄, y₅, y₆) + G(y₇, y₈, y₉))`,
  of degree `4` in `18 > 4²` variables over `ℤ`. Then `G(x) ≡ 1 mod 4` for `x ∈ ℤ₂³` not all even,
  which depends only on `x mod 4`, and `G(x) ≡ 0 mod 16` for `x` all even. For a primitive zero of
  `F` in `ℤ₂¹⁸`, let `a` and `b` count the primitive `x`- and `y`-triples. `a > 0` gives
  `F ≡ a mod 4`, and `a = 0`, `b > 0` gives `F ≡ 4b mod 16`, so `F` has no nontrivial zero over
  `ℚ₂`. So `ℚ₂` is not `C_2(4)`, `2 ∈ A(4)` and `2 ∣ q(4)`: the conclusion of §2.2 fails at a fixed
  prime.
- `ℚ₂` and `𝔽₂((t))` are not elementarily equivalent, since `−1` is a square only in the second
  (LogicAndDefinabilityInNumberTheory §1.5, Checks). The transfer of §2.2 needs `p` large.
- The exponent `2` is sharp at every `p`: the quaternary forms of §0.1 are forms of degree `2` in
  `2² = 4` variables over `ℚ_p` with no nontrivial zero.

## Scope and ownership

This roadmap owns: the definitions of `C_i(d)` and of `C_i` for systems of several degrees;
Chevalley–Warning as "finite fields are `C_1` for systems"; algebraic extensions of fields that are
`C_i` for systems, and norms over `C_1` fields; the Tsen–Lang theorem for systems; the consequence
of Greenberg's approximation theorem for forms over complete discrete valuation rings; `C_i` of
power series fields and Lang's theorem for `W(k)`; Artin's conjecture for almost all `p`, over
`ℚ_p` and over completions of a number field; Ax–Kochen's lifting theorem and Lang's conjecture; and
the computability of the exceptional set.

Boundaries:

- **QuadraticFormInvariantsPartII** Layer 5 owns `C_i` fields for single forms: the predicate
  `IsCi` (§5.1, with monotonicity and `C_0`), the projective dimension theorem (§5.2), finite
  fields (§5.3), Lang–Nagata for systems of one degree with normic forms (§5.4), algebraic
  extensions (§5.5) and the Tsen–Lang theorem (§5.6). Layer 0 here adds the forms for systems of
  several degrees and does not restate these.
- **SchemeAndStackFoundations** §2.16 owns Tsen's theorem as a statement about function fields of
  curves, with `Br(K) = 0` and the vanishing of `H^q(G_K, K^{s×})` for `q ≥ 2`. §0.4 here states
  only the form for systems. The consequences of `C_1` for Brauer groups and Galois cohomology are
  not restated here.
- **LogicAndDefinabilityInNumberTheory** owns the Denef–Pas language and the transfer between
  `ℚ_p`, or a finite extension of a completion of a number field, and the power series field over
  its residue field, for large residue characteristic (§1.5).
- **AxKochenErshov** owns the language `valLang`, the interpretation of the residue field, AKE in
  residue characteristic `0`, and the axiomatization and decidability of `Th(ℚ_p)`.
- **GeometricMotivicIntegration** §1.1 owns Greenberg's approximation theorem over henselian
  discrete valuation rings, with its corollaries. §1.1 here owns only its consequence for forms.
- **PadicallyClosedFields** owns `p`-adically closed fields and their elementary classification.
- **SaturationAndQuantifierElimination** owns `ℤ`-groups and the enumeration of the consequences
  of a recursively enumerable theory.
- Mathlib owns Chevalley–Warning (`char_dvd_card_solutions_of_sum_lt`).

## Exact supplier contracts

### From QuadraticFormInvariantsPartII

§5.1: `IsCi i F`, monotone in `i`, and `IsCi 0 F ↔ IsAlgClosed F`. §5.2: over an algebraically
closed field, `r` forms of positive degree in more than `r` variables have a common nontrivial zero.
§5.3: finite fields are `C_1`. §5.5: an algebraic extension of a `C_i` field is `C_i`. §5.6
(`IsCi.of_trdeg`): an extension of transcendence degree `t` of a `C_i` field is `C_{i+t}`.

### From LogicAndDefinabilityInNumberTheory

§1.5: `ax_kochen_ring`, the coefficient-free ring case; and part (a), for a fixed sentence of the
Denef–Pas language with coefficients from the ring of integers `O` of a number field, the same
truth value in allowed local fields of large residue characteristic with residue fields isomorphic
as `O`-algebras.

### From AxKochenErshov

§0.2: the residue-field translation `φ ↦ φᵏ`, computable on codes. §5.3: henselian valued fields
of equicharacteristic `0` are elementarily equivalent when their residue fields and value groups
are. §6.1: a valued field is elementarily equivalent to `ℚ_p` if and only if it is henselian of
characteristic `0`, unramified, with residue field `𝔽_p` and value group a `ℤ`-group. §5.5: the
universal property of Witt vectors.

### From PadicallyClosedFields

§3.3: every `p`-adically closed field of `p`-rank `d` is elementarily equivalent to a finite
extension of `ℚ_p` of degree `d`; for `d = 1`, to `ℚ_p`.

### From SaturationAndQuantifierElimination

§3.3: every `ℤ`-group is elementarily equivalent to `ℤ`. §4.2: the consequences of a recursively
enumerable theory are recursively enumerable.

### From GeometricMotivicIntegration

§1.1: Greenberg's Thm. 1 for a henselian discrete valuation ring whose completion has separable
fraction field, so for every complete discrete valuation ring: integers `N ≥ 1`, `c ≥ 1`, `s ≥ 0`
such that every zero modulo `tᵛ`, `ν ≥ N`, lies within `t^{⌊ν/c⌋ − s}` of a zero.

### From Tau Ceti

`QuadraticForm.not_anisotropic_of_finite` (`TauCeti/LinearAlgebra/QuadraticForm/FiniteField.lean`).

### From Mathlib

`MvPolynomial.IsHomogeneous`, `MvPolynomial.eval`, `MvPolynomial.rename`, `char_dvd_card_solutions_of_sum_lt`,
`IsAlgClosed`, `Algebra.norm`, `Algebra.IsAlgebraic`, `IsTranscendenceBasis`, `RatFunc`,
`IsDiscreteValuationRing`, `IsAdicComplete`,
`PowerSeries`, `LaurentSeries`,
`WittVector`, `Padic`, `PadicInt`, `PadicInt.toZMod`, `FirstOrder.Language.ring`,
`FirstOrder.Ring.CompatibleRing`, `FirstOrder.Language.Theory.models_iff_finset_models`,
`Computable`.

## References

- J. Ax and S. Kochen, Diophantine problems over local fields I, *Amer. J. Math.* 87 (1965),
  605–630. Cited: Introduction (p.605), Thm. 1 and Cor. (pp.610–611), Thm. 5 (p.627).
- J. Ax and S. Kochen, Diophantine problems over local fields III. Decidable fields, *Ann. of Math.*
  83 (1966), 437–456. Cited: Thm. 8 and the Lemma (p.444), Thm. 9 and its proof (pp.445–446).
- M. J. Greenberg, Rational points in henselian discrete valuation rings, *Publ. Math. IHÉS* 31
  (1966), 59–64. Cited: Thm. 1, Cors. 1–2 (p.59), Thm. 2 and its proof, Note 1 (p.62).
- M. D. Fried and M. Jarden, *Field Arithmetic*, 3rd ed., Ergebnisse 11, Springer, 2008. Cited:
  §21.2, Def. 21.2.1, Lem. 21.2.3, Prop. 21.2.4,
  Prop. 21.2.12 (pp.455–459).
- J.-P. Serre, *Cohomologie galoisienne*, 5th ed., LNM 5, Springer, 1994. Cited: II.3.2 Prop. 8
  (p.89), II.3.3(a)–(c) (p.90), II.4.5 (pp.97–98).
- S. Lang, On quasi algebraic closure, *Ann. of Math.* 55 (1952), 373–390.
- M. Nagata, Note on a paper of Lang concerning quasi-algebraic closure, *Mem. Univ. Kyoto* 30
  (1957), 237–241.
- G. Terjanian, Un contre-exemple à une conjecture d'Artin, *C. R. Acad. Sci. Paris Sér. A* 262
  (1966), 612.
