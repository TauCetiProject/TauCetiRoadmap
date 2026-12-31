# Roadmap: exponential dispersion models and Tweedie distributions

**Summary.** Which powers of the mean can occur in a variance function? For each real p,
seek a reproductive exponential dispersion model on the positive mean interval, with
every dispersion φ > 0 available, such that a variable of mean μ has variance φ μ^p.
Prove that such a model exists exactly when p ≤ 0 or p ≥ 1. For each admissible power
prove uniqueness of the probability law at each (μ, φ). The exponential family
hypothesis matters. Two prescribed moments alone do not determine a distribution.

One example is the total cost of a Poisson number of independent Gamma claims.
The probability of no claims and the density of positive costs belong to the same
law. Another is the inverse Gaussian law, obtained by tilting a stable law of index
one half. The same construction with the opposite skewness accounts for negative
powers, where observations may be negative despite the positive mean.

StandardDistributions supplies the component laws, compound Poisson sums and
one-sided stable transforms. Mathlib supplies exponential tilting and local moment
generating functions. The resulting laws give actuarial probability a family of
aggregate loss models and statistics a precise interpretation of power variance
functions in generalized linear models.

Layer 0 develops the local calculus of dispersion models. Layer 1 derives the
canonical parameters and excludes the missing powers. Layers 2 and 3 construct
the laws. Layer 4 identifies the family and its behavior under changes of units
and averaging. Layer 5 gives the mixed density and an inverse Gaussian check.

## Conventions

Work with Borel measures on ℝ. Write M_P(t) = ∫ exp(tx) dP(x) and K_P = log M_P.
Every transform equality carries exponential integrability at its arguments.
Use the interior of the finite transform domain for derivatives. Write tilt(P,a)
for the normalized tilt by x ↦ ax. Use real powers on positive bases, natural
logarithms, Gamma shape and **rate**, and the Gaussian variance parameter.
All claims about μ and φ below assume μ > 0 and φ > 0. Restrict the Gaussian
mean to this common interval without asserting maximality. A law is a measure,
and equality of laws means equality of measures.

In [Suggested.lean](Suggested.lean), in namespace
`TauCetiRoadmap.TweedieDistributions`, `IsTweediePower p` means p ≤ 0 or p ≥ 1.
`IsPowerLawAt P p μ φ` requires a probability law P with mean μ, positive μ
and φ, and, throughout some neighborhood of zero, a finite MGF, K′ > 0 and
K″ = φ(K′)^p. This is a condition on a single law. A model as in §0.2
requires a common cumulant function for every dispersion. See §4.1 for
both existence statements.

## Layer 0: exponential tilting and reproductive models

### 0.1 Local cumulant calculus

Let P be a probability with finite M on an open interval containing zero,
and let a lie in that interval. Use StandardDistributions §7.8 for translation of
the finite domain by −a, the ratio of MGFs, K_tilt(t) = K_P(a+t) − K_P(a),
composition of admissible tilts and the identification of K′ and K″ with
the tilted mean and variance. Apply `MeasureTheory.tilted_neg_same` to
f(x) = ax to get tilt(tilt(P,a),−a) = P, since M_P(a) is finite.
Because a is interior to the finite domain, `ProbabilityTheory.memLp_tilted_mul`
with X = id gives all polynomial moments under the tilt. For uniqueness
from equal finite CGFs near zero, exponentiate and apply
`TauCeti.Measure.ext_of_mgf`.

With Y equal to x minus the tilted mean and v the tilted variance,
prove K_P‴(a) = E[Y³] and
K_P⁽⁴⁾(a) = E[Y⁴] − 3v² under the tilt. For the derivation, the log MGF
of Y is K_P(a+t) − K_P(a) − t K_P′(a). In the log of its MGF the square
of the quadratic term contributes −v²t⁴/8. Use MGF analyticity to justify
coefficient comparison.

*Source.* Dunn and Smyth (2005), §2, first paragraph, for cumulants as
derivatives. The centered expansion above gives the two identities explicitly.

*Needs:* StandardDistributions §7.8; Tau Ceti `TauCeti.Measure.ext_of_mgf`; Mathlib `MeasureTheory.tilted_neg_same`, `ProbabilityTheory.memLp_tilted_mul`, `ProbabilityTheory.mgf`, `ProbabilityTheory.cgf`, `ProbabilityTheory.integrableExpSet` and MGF analyticity.

**Check.** The fourth cumulant of a Gaussian vanishes even when its fourth
central moment is positive.

### 0.2 Models on an open interval

Use an open nonempty interval I and a twice continuously differentiable κ on I
with κ″ > 0. A reproductive model assigns a probability P(θ,φ) to each θ ∈ I
and φ > 0. Require, for every θ+φt ∈ I, finiteness and

    K_{θ,φ}(t) = (κ(θ+φt) − κ(θ)) / φ.

Define the mean map m = κ′. Prove mean m(θ), variance φ κ″(θ), strict
monotonicity of m and existence of its inverse on m(I). Define V on m(I)
by V(m(θ)) = κ″(θ). Prove the tilt by a gives P(θ+φa,φ) whenever the new
parameter belongs to I. Prove invariance under translating the parameter
interval and adding a constant to the correspondingly translated cumulant.

Fix θ ∈ I. For precision w > 0 let Qθ(w) be the law of wX for
X ∼ P(θ,1/w). Its CGF at t is w(κ(θ+t) − κ(θ)) whenever θ+t ∈ I.
Prove the convolution identity Qθ(u) ∗ Qθ(v) = Qθ(u+v) for u,v > 0.

For a finite nonempty family of dispersions φᵢ > 0 put wᵢ = 1/φᵢ and
W = ∑ wᵢ. Prove that the convolution of the images of P(θ,φᵢ) under
x ↦ wᵢx/W is P(θ,1/W). Equivalently, for independent Xᵢ ∼ P(θ,φᵢ),
prove that (∑ wᵢ Xᵢ)/W has law P(θ,1/W). The common θ makes the
increment of κ the same in every summand. For θ+t/W ∈ I,

    ∑ᵢ K_{θ,φᵢ}(wᵢt/W) = W(κ(θ+t/W) − κ(θ)) = K_{θ,1/W}(t).

For n ≥ 1 deduce that the average of n independent draws from P(θ,φ)
has law P(θ,φ/n). Express this also as a scaled convolution power.
Now take all n dispersions equal to nφ. The law of X/n for X ∼ P(θ,nφ)
is an n-fold convolution root of P(θ,φ). Deduce
`TauCeti.IsInfinitelyDivisible` for every P(θ,φ). This last step uses
the availability of every positive dispersion.

*Source.* Dunn and Smyth (2005), §2, opening density and moment
formulas. Multiplying that density by exp(tx) and using normalization at
θ+φt gives the displayed model transform. Here it serves as a measure-level
definition. The convolution and averaging identities follow from the CGFs
above by uniqueness near zero (§0.1).

*Needs:* §0.1; StandardDistributions §§7.1 and 7.5; InfinitelyDivisibleLawsAndTriangularArrays §2.1; Mathlib real differential calculus and finite independent sums.

**Check.** For dispersions 1 and 3, the average (3X₁ + X₂)/4 has
dispersion 3/4. For equal dispersions the ordinary average of two
independent copies preserves the mean and halves the variance.

## Layer 1: the power variance equation

### 1.1 Canonical coordinates

For a model with m(I) = (0,∞) and V(μ) = μ^p, solve m′ = m^p. Show that
up to the translations in §0.2 the canonical parameter and cumulant are

| Power | θ(μ) | κ(θ(μ)) |
| --- | --- | --- |
| p = 1 | log μ | μ |
| p = 2 | −1/μ | log μ |
| other p | μ^(1−p)/(1−p) | μ^(2−p)/(2−p) |

Take I to be the image of θ, respectively ℝ for p = 1, the positive
half-line for p < 1 and the negative half-line for p > 1. Prove the inverse
formula m(θ) = ((1−p)θ)^(1/(1−p)) for p ≠ 1, and exp θ otherwise.
Verify the derivatives in both directions. For a single law satisfying
`IsPowerLawAt`, integrate the local equation for K′ with K′(0) = μ,
K(0) = 0. Deduce the formula of §0.2 near zero and hence uniqueness at
fixed (p,μ,φ). Do not infer global integrability from the local equation.

*Source.* Dunn and Smyth (2005), §2, displays for θ and κ after
the scaling law. The local uniqueness statement follows by integrating
the same equation on a neighborhood of zero.

*Needs:* §0.1, §0.2; Mathlib derivatives of `Real.rpow`, `Real.log` and `Real.exp` and the mean value theorem.

**Check.** At p = 0 the CGF is μt + φt²/2. At p = 2 it is −log(1−φμt)/φ for t < 1/(φμ).

### 1.2 The forbidden interval

For Y centered with variance v > 0 and finite fourth moment, prove

    κ₄ + 2v² − κ₃²/v ≥ 0

by integrating the square of Y² − v − (κ₃/v)Y. Here κⱼ denotes a cumulant
of Y. For the power law differentiate the local equation twice to obtain
κ₃ = p φ² μ^(2p−1) and κ₄ = p(2p−1) φ³ μ^(3p−2). Deduce

    2 φ² μ^(2p) + p(p−1) φ³ μ^(3p−2) ≥ 0.

For 0 < p < 1 take μ = 1 and φ > 2/(p(1−p)). Conclude that no such
model exists for all positive dispersions. Also exclude a model at any
fixed positive dispersion covering every positive mean by taking μ small.

*Source.* Nisa et al., Table 1, row for 0 < p < 1, for the excluded
range. The fourth-moment proof and quantitative bound here are a direct
derivation independent of that table.

*Needs:* §0.1, §1.1; Mathlib integration of nonnegative functions and real power limits.

**Check.** At p = 1/2, μ = 1, φ = 10 the left side is −50.

## Layer 2: elementary and compound Poisson cases

### 2.1 Three distinguished powers

Construct the following laws and prove the full transform formula of §0.2
on the stated canonical interval, as well as their exact finite MGF domains.

| p | Law | Domain |
| --- | --- | --- |
| 0 | Gaussian with mean μ and variance φ | ℝ |
| 1 | image of Poisson(μ/φ) under n ↦ φn | ℝ |
| 2 | Gamma(1/φ, 1/(φμ)) | t < 1/(φμ) |

*Source.* Dunn and Smyth (2005), §1, list of named powers, and §2,
canonical parameters. Jørgensen (1999), PDF p. 91, specifies the scaled Poisson.

*Needs:* §1.1; StandardDistributions §§1.4, 1.6, 1.10 and 7.1.

**Check.** At p = 1 and φ = 2 the mass at 1 is zero and the mass at 0 is exp(−μ/2).

### 2.2 Aggregate Gamma claims

For 1 < p < 2 set

    λ = μ^(2−p)/(φ(2−p)),   a = (2−p)/(p−1),   r = μ^(1−p)/(φ(p−1)).

Prove positivity. Apply the compound Poisson law with intensity λ and
Gamma(a,r) jumps. Identify it as the law of a sum of independent identically
distributed jumps up to an independent Poisson count, with empty sum zero.
Show the finite domain is t < r and the CGF there is
λ((1−t/r)^(−a)−1). Identify this with §0.2 throughout its required domain.
Prove mass exp(−λ) at zero and almost sure nonnegativity.

*Source.* Dunn and Smyth (2005), §3, first representation and
parameter formulas. Their −α is our shape a and their γ is 1/r.

*Needs:* §1.1; StandardDistributions §§1.6 and 7.5.

**Check.** At p = 3/2 jumps are exponential with rate 2/(φ√μ) and λ = 2√μ/φ.

## Layer 3: the two stable branches

### 3.1 Normalize the carrier law

For p > 2 or p < 0 put α = (p−2)/(p−1). Use β = 1 for p > 2
and β = −1 for p < 0. Prove respectively 0 < α < 1 and 1 < α < 2.
Set

    C = |1−p|^α φ^(α−1)/(2−p),
    s = (−C cos(πα/2))^(1/α),    b = β s tan(πα/2).

Prove s > 0. Take the S₀ law Q with parameters (α,β,s,b). Show that its
S₁ location vanishes and its finite MGF domain is βu ≤ 0. Prove there

    K_Q(u) = C |u|^α,

including zero. For βu < 0 identify this with κ(φu)/φ. Show that for
p > 2 the law is supported on [0,∞) and for p < 0 its support is ℝ.

*Source.* Jørgensen (1999), PDF p. 91, for the index and stable carriers.
Nolan, Chapter 1, §1.3, p. 9, for the S₀ to S₁ shift and Lemma 1.10 for
the supports. The scale above matches the coefficient in the transform
of StandardDistributions §15.6.

*Needs:* §1.1; StandardDistributions §§15.1, 15.2, 15.4 and 15.6; Mathlib trigonometric signs and `Real.rpow`.

**Check.** At p = −1 the index is 3/2 and the finite half-line is u ≥ 0.
At p = 3 and φ = 1 we have α = 1/2, C = −√2, s = b = 1. Thus
Q = S₀(1/2,1,1,1) is the Lévy law with location zero and scale one,
with K_Q(u) = −√(2|u|) for u ≤ 0. Reading those four numbers as S₁
parameters would shift the lower support endpoint to 1.

### 3.2 Tilt into the interior

Let a = θ(μ)/φ. Show βa < 0, and define the law to be tilt(Q,a).
Prove the finite domain is β(a+t) ≤ 0. On its interior derive the CGF
of §0.2 by subtracting K_Q(a) from K_Q(a+t). At t = −a prove the value
is −K_Q(a). Use Mathlib’s two absolute continuity lemmas for equivalence
of the tilted and original measures. Identify the tilted Lebesgue density
by multiplying the stable density by
exp(ax−K_Q(a)).

*Source.* Jørgensen (1999), PDF p. 91, on natural exponential families
generated by extreme or positive stable laws. The tilt argument is fixed
by φ(a+t) = θ(μ)+φt.

*Needs:* §0.1, §3.1; StandardDistributions §§7.8 and 15.4; Mathlib `MeasureTheory.tilted_absolutelyContinuous` and `MeasureTheory.absolutelyContinuous_tilted`.

**Check.** The endpoint is finite even though the derivative calculations
for the tilted law are made strictly inside the domain.

## Layer 4: classification and reproduction

### 4.1 One family of measures

Construct a measure on ℝ for each triple (p,μ,φ) by the five constructions
(three elementary cases, compound Gamma, tilted stable), returning the zero
measure for inadmissible powers or nonpositive μ or φ. Prove the branch
equalities, the exact probability criterion and the MGF domain in every
valid case. For fixed admissible p prove the model identity of §0.2
with the coordinates of §1.1 and show that its mean interval is (0,∞).
For valid parameters prove that a measure satisfies `IsPowerLawAt` exactly
when it equals this measure. Give integral, variance and random-variable
versions via `ProbabilityTheory.HasLaw`. Prove existence of a model as defined in §0.2
with m(I) = (0,∞) and V(μ) = μ^p iff p ≤ 0 or p ≥ 1.
Separately prove the pointwise criterion. For fixed p, the statement
“for every positive pair (μ,φ) there exists P satisfying
`IsPowerLawAt P p μ φ`” holds iff p ≤ 0 or p ≥ 1.
Prove identifiability of μ, φ and p from one valid law using its mean,
variance v and third cumulant, since p = μκ₃/v².

*Source.* Dunn and Smyth (2005), §§1–2, for the admissible powers
and the power variance function. See also Nisa et al., Table 1. The local
characterization and identifiability follow from §§1.1–1.2.

*Needs:* §0.2, §1.1, §1.2, §2.1, §2.2, §3.2; Mathlib `ProbabilityTheory.HasLaw`.

**Check.** Equal first two moments at μ = φ = 1 leave p undetermined.
The third central moment then equals p.

### 4.2 Scaling and precision weights

Write Tw(p,μ,φ) for the law of §4.1 at valid parameters. For c > 0
prove that cX has law Tw(p,cμ,c^(2−p)φ) when X has law Tw(p,μ,φ).

For fixed p, a common mean μ fixes θ by strict monotonicity of m.
Specialize the convolution and independent-sum identities of §0.2 to
Tw(p,μ,φᵢ). Both give Tw(p,μ,1/W) with W = ∑ᵢ 1/φᵢ.
Deduce infinite divisibility. Identify the n-fold convolution root of
§0.2 explicitly for each n ≥ 1 by scaling Tw(p,μ,nφ) by 1/n.
The new dispersion is (1/n)^(2−p) nφ = n^(p−1)φ, so the root is
Tw(p,μ/n,n^(p−1)φ).

*Source.* Jørgensen (1999), PDF p. 91, last two displays, for scaling
and reproduction. The root formula combines scaling with §0.2.

*Needs:* §0.2, §4.1; StandardDistributions §7.1; Mathlib real powers on positive bases.

**Check.** At p = 2 scaling keeps dispersion fixed. At p = 1 the
convolution root keeps the same lattice spacing.

## Layer 5: density and named-law identifications

### 5.1 Positive costs and the atom

With §2.2 parameters prove equality of measures

    Tw(p,μ,φ) = exp(−λ) δ₀ + ∑_{n≥1} exp(−λ) λⁿ/n! Gamma(na,r).

For n ≥ 1 obtain the n-fold convolution by induction from
`TauCeti.Probability.gammaMeasure_conv_gammaMeasure` in StandardDistributions
§1.6. Handle n = 0 separately as δ₀. Pass the nonnegative series through integration.
Prove that the restriction to (0,∞) has Lebesgue density given by the
same sum of weighted Gamma densities, with integral 1−exp(−λ). Establish
measurability and almost everywhere finiteness. Give the density relative
to Lebesgue measure plus δ₀ by assigning exp(−λ) at zero and zero below it.

*Source.* Dunn and Smyth (2005), §3, displays for P(Y=0) and the
positive density series W immediately after the Poisson–Gamma parameters.

*Needs:* §0.1, §2.2, §4.1; StandardDistributions §§1.6 and 7.5; Mathlib `MeasureTheory.Measure.withDensity` and `lintegral_tsum`.

**Check.** The Lebesgue density of positive costs alone integrates to
strictly less than one for every valid triple in this branch.

### 5.2 The inverse Gaussian

Identify Tw(3,μ,φ) with the inverse Gaussian law of mean μ and shape
1/φ by comparing the finite CGFs near zero. Transfer its density and
prove agreement almost everywhere with the tilted stable density.

*Source.* Dunn and Smyth (2005), §1, case p = 3. Match the variance
μ³/λ of StandardDistributions §10.8 to φμ³ to fix the shape convention.

*Needs:* §0.1, §3.2, §4.1; StandardDistributions §10.8.

**Check.** The CGF is (1−√(1−2φμ²t))/(φμ), with finite right endpoint
1/(2φμ²). The variance is φμ³.

## Scope and ownership

This roadmap owns the real one-parameter reproductive model on an open
canonical interval, the third and fourth cumulant identities, and the
power variance classification. The general first and
second log-partition derivatives belong to MathematicalStatisticsFoundations
§3.3. Here their scalar tilt versions come from StandardDistributions §7.8.
StandardDistributions owns the underlying laws and generic operations.
Statistical estimation, numerical density evaluation, special function
expansions and the denoising identity called Tweedie's formula are outside
this scope.

## Exact supplier contracts

### From StandardDistributions

- §§1.4, 1.6, 1.10 and 7.1 supply the Poisson, Gamma and real Gaussian
  probability laws, finite MGF domains, transforms and affine pushforwards.
  Use Gamma rate as in `ProbabilityTheory.gammaMeasure` and §1.6 for equal-rate convolution.
- §7.5 supplies `TauCeti.Probability.compoundPoissonMeasure`, its expansion
  by convolution powers, random-sum law, exponential domain and CGF.
- §7.8 supplies the scalar tilt identities listed below.
- §10.8 supplies `TauCeti.Probability.inverseGaussianMeasure` and its MGF.
- §§15.1, 15.2, 15.4 and 15.6 supply `TauCeti.Probability.stableMeasure`,
  `TauCeti.Probability.stableS1Location`, existence, support, density, and the one-sided
  `integrableExpSet_id_stableMeasure` and `mgf_id_stableMeasure_of_ne_one`
  in the same namespace.

### From InfinitelyDivisibleLawsAndTriangularArrays

- §2.1 supplies `TauCeti.iidSumLaw` and `TauCeti.IsInfinitelyDivisible`.
  Use `TauCeti.iidSumLaw_eq_convolutionPower` in
  `TauCeti.Probability.InfinitelyDivisible.Basic` to pass from the
  convolution root in §0.2 to the independent-sum definition.

### From Tau Ceti

- `TauCeti.Probability.Moments.Tilted.Basic` supplies
  `TauCeti.integrableExpSet_tilted_mul`, `TauCeti.mgf_tilted_mul` and
  `TauCeti.cgf_tilted_mul`.
- `TauCeti.Probability.Moments.Determinacy` supplies `TauCeti.Measure.ext_of_mgf`.
  Use equality of MGFs near zero with zero interior to the first law's finite
  domain and a finite second measure.

### From Mathlib

Use `MeasureTheory.tilted_tilted` for composition and
`MeasureTheory.tilted_neg_same` for inversion. Use
`MeasureTheory.tilted_absolutelyContinuous` and
`MeasureTheory.absolutelyContinuous_tilted` for equivalence under a finite
tilt. The first two derivatives follow from
`ProbabilityTheory.integral_tilted_mul_self` and `ProbabilityTheory.variance_tilted_mul`.
For polynomial moments use `ProbabilityTheory.memLp_tilted_mul` at interior
points. Use Borel integration, pushforwards, convolution, probability laws,
MGF analyticity and real calculus.

## References

- B. Jørgensen (1999), [Tweedie Models: a Generalization of Stable Distributions](https://www.maphysto.dk/publications/MPS-misc/1999/11.pdf#page=91),
  in *Conference on Lévy Processes: Theory and Applications*, MaPhySto,
  University of Aarhus. Page references count from the first page of the
  full PDF. The abstract starts on PDF p. 91 (no printed number), with
  the stable carriers, scaling and reproduction. Equation (1) is on PDF p. 92.
- K. Nisa et al. (2017), [On Tweedie Family Distributions and Their Extensions](https://repository.lppm.unila.ac.id/8093/1/KN_Tweedie2017.pdf#page=4),
  Table 1, p. 4. The [University of Lampung repository](https://repository.lppm.unila.ac.id/8093/)
  lists this as an unpublished paper for *Seminar Nasional Metode Kuantitatif 2018*.
- B. Jørgensen, [Exponential Dispersion Models](https://academic.oup.com/jrsssb/article/49/2/127/6905366),
  JRSS B 49 (1987), 127–145. Reproductive models and variance functions.
- B. Jørgensen, *The Theory of Dispersion Models*, Chapman & Hall, 1997.
  Power variance functions and the stable-law construction.
- P. K. Dunn and G. K. Smyth, [Series evaluation of Tweedie exponential dispersion model densities](https://doi.org/10.1007/s11222-005-4070-y),
  Statistics and Computing 15 (2005), 267–280. [Author preprint](https://gksmyth.github.io/pubs/tweediepdf-series-preprint.pdf), §§2–3.
- J. P. Nolan, *Univariate Stable Distributions*, Springer, 2020, Chapter 1.
  Locators refer to the [author's chapter](https://edspace.american.edu/jpnolan/wp-content/uploads/sites/1720/2020/09/Chap1.pdf).
- B. Kjos-Hanssen and contributors, [actlib, Actlib/Tweedie](https://github.com/bjoernkjoshanssen/actlib/tree/main/Actlib/Tweedie).
  Independent Lean work on compound Poisson and stable densities, including
  AI-assisted material. No code is imported or copied from this repository.
  This citation supplies background only and grants no permission to reuse code.
