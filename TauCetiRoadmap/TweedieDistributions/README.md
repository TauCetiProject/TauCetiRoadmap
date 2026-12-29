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

Suggested Lean interfaces for the concrete family, in the TauCeti.Probability
namespace with MeasureTheory and Filter open, are

```lean
def IsTweediePower (p : ℝ) : Prop := p ≤ 0 ∨ 1 ≤ p

def IsPowerLawAt (P : Measure ℝ) (p μ φ : ℝ) : Prop :=
  IsProbabilityMeasure P ∧ 0 < μ ∧ 0 < φ ∧
  (∫ x, x ∂P) = μ ∧
  ∀ᶠ t : ℝ in nhds 0,
    Integrable (fun x : ℝ => Real.exp (t * x)) P ∧
    0 < deriv (ProbabilityTheory.cgf id P) t ∧
    deriv (deriv (ProbabilityTheory.cgf id P)) t =
      φ * (deriv (ProbabilityTheory.cgf id P) t) ^ p
```

Use the local predicate to characterize the constructed measures. The model
quantifies over all positive means and dispersions, including arbitrarily large
dispersions. The excluded-power theorem below has this model quantifier.

## Layer 0: exponential tilting and reproductive models

### 0.1 Local cumulant calculus

For a probability P with finite M on an open interval containing 0, prove that
the finite domain for tilt(P,a) is the domain for P translated by −a for a
in this interval. Prove K_tilt(t) = K_P(a+t) − K_P(a), the inverse tilt
identity and composition for successive admissible tilts. At an interior a
identify the first four derivatives of K_P with the mean, variance v, third
central moment and fourth central moment minus 3v² of tilt(P,a). Supply
integrability of all polynomial moments there and the required differentiability.
Derive the fourth identity by differentiating the log transform or expanding
the centered MGF at zero. Establish equality of real probability measures
from equality of their finite CGFs near zero via MGF uniqueness.

*Needs:* StandardDistributions §7.8; Mathlib ProbabilityTheory.mgf, ProbabilityTheory.cgf, ProbabilityTheory.integrableExpSet and real MGF uniqueness.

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
Show that the average of n independent copies for n ≥ 1 has law P(θ,φ/n)
by multiplying MGFs. Express this also as a scaled convolution power.

*Needs:* §0.1; StandardDistributions §7.1, §7.5; Mathlib real differential calculus and finite independent sums.

**Check.** Averaging two copies preserves the mean and halves the variance.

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

*Needs:* §0.1, §0.2; Mathlib derivatives of Real.rpow, Real.log and Real.exp and the mean value theorem.

**Check.** At p = 0 the CGF is μt + φt²/2. At p = 2 it is −log(1−φμt).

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

*Needs:* §1.1; StandardDistributions §1.4, §1.6, §1.10, §7.1.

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

*Needs:* §1.1; StandardDistributions §1.6, §7.5.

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

*Needs:* §1.1; StandardDistributions §15.1, §15.2, §15.4, §15.6; Mathlib trigonometric signs and Real.rpow.

**Check.** At p = −1 the index is 3/2 and the finite half-line is u ≥ 0.
At p = 3 the index is 1/2 and the half-line is u ≤ 0.

### 3.2 Tilt into the interior

Let a = θ(μ)/φ. Show βa < 0, and define the law to be tilt(Q,a).
Prove the finite domain is β(a+t) ≤ 0. On its interior derive the CGF
of §0.2 by subtracting K_Q(a) from K_Q(a+t). At t = −a prove the value
is −K_Q(a). Prove equivalence of the tilted and original measures and
identify the tilted Lebesgue density by multiplying the stable density by
exp(ax−K_Q(a)).

*Needs:* §0.1, §3.1; StandardDistributions §7.8, §15.4.

**Check.** The endpoint is finite even though the derivative calculations
for the tilted law are made strictly inside the domain.

## Layer 4: classification and reproduction

### 4.1 One family of measures

Define `tweedieMeasure p μ φ : Measure ℝ` by the five constructions
(three elementary cases, compound Gamma, tilted stable), returning the zero
measure for inadmissible powers or nonpositive μ or φ. Prove the branch
equalities, the exact probability criterion and the MGF domain in every
valid case. For fixed admissible p prove the model identity of §0.2
with the coordinates of §1.1 and show that its mean interval is (0,∞).
For valid parameters prove that a measure satisfies `IsPowerLawAt` exactly
when it equals this measure. Give integral, variance and random-variable
versions via `HasLaw`. Prove existence of a model as defined in §0.2
with m(I) = (0,∞) and V(μ) = μ^p iff p ≤ 0 or p ≥ 1.
Prove identifiability of μ, φ and p from one valid law using its mean,
variance v and third cumulant, since p = μκ₃/v².

*Needs:* §0.2, §1.1, §1.2, §2.1, §2.2, §3.2; Mathlib ProbabilityTheory.HasLaw.

**Check.** Equal first two moments at μ = φ = 1 leave p undetermined.
The third central moment then equals p.

### 4.2 Scaling and precision weights

Write Tw(p,μ,φ) for the law of §4.1 at valid parameters. For c > 0
prove that cX has law Tw(p,cμ,c^(2−p)φ) when X has law Tw(p,μ,φ).
For a finite nonempty independent family Xᵢ with laws Tw(p,μ,φᵢ), set
wᵢ = 1/φᵢ and W = ∑ wᵢ. Prove that (∑ wᵢ Xᵢ)/W has law Tw(p,μ,1/W).
Give both the finite convolution identity for the scaled laws and the
independent-sum theorem. Deduce infinite divisibility by constructing an
n-fold convolution root Tw(p,μ/n,n^(p−1)φ) for each positive integer n.

*Needs:* §0.2, §4.1; StandardDistributions §7.1, §7.5; Mathlib finite products of MGFs for independent sums.

**Check.** At p = 2 scaling keeps dispersion fixed. At p = 1 the
convolution root keeps the same lattice spacing.

## Layer 5: density and named-law identifications

### 5.1 Positive costs and the atom

With §2.2 parameters prove equality of measures

    Tw(p,μ,φ) = exp(−λ) δ₀ + ∑_{n≥1} exp(−λ) λⁿ/n! Gamma(na,r).

Use the n-fold convolution formula for equal-rate Gamma laws, deriving
it by MGF uniqueness. Pass the nonnegative series through integration.
Prove that the restriction to (0,∞) has Lebesgue density given by the
same sum of weighted Gamma densities, with integral 1−exp(−λ). Establish
measurability and almost everywhere finiteness. Give the density relative
to Lebesgue measure plus δ₀ by assigning exp(−λ) at zero and zero below it.

*Needs:* §0.1, §2.2, §4.1; StandardDistributions §1.6, §7.5; Mathlib MeasureTheory.Measure.withDensity and lintegral_tsum.

**Check.** The Lebesgue density of positive costs alone integrates to
strictly less than one for every valid triple in this branch.

### 5.2 The inverse Gaussian

Identify Tw(3,μ,φ) with the inverse Gaussian law of mean μ and shape
1/φ by comparing the finite CGFs near zero. Transfer its density and
prove agreement almost everywhere with the tilted stable density.

*Needs:* §0.1, §3.2, §4.1; StandardDistributions §10.8.

**Check.** The CGF is (1−√(1−2φμ²t))/(φμ), with finite right endpoint
1/(2φμ²). The variance is φμ³.

## Scope and ownership

This roadmap owns the real one-parameter reproductive model on an open
canonical interval, its local cumulant calculus and the power variance
classification. StandardDistributions owns the underlying laws and generic
operations. Statistical estimation, numerical density evaluation, special
function expansions and the denoising identity called Tweedie's formula
are outside this scope.

## Exact supplier contracts

### From StandardDistributions

- §§1.4, 1.6, 1.10 and §7.1 supply the Poisson, Gamma and real Gaussian
  probability laws, finite MGF domains, transforms and affine pushforwards.
  Use Gamma rate as in `ProbabilityTheory.gammaMeasure`.
- §7.5 supplies `TauCeti.Probability.compoundPoissonMeasure`, its expansion
  by convolution powers, random-sum law, exponential domain and CGF.
- §7.8 supplies the tilt calculus for `MeasureTheory.Measure.tilted`.
- §10.8 supplies `TauCeti.Probability.inverseGaussianMeasure` and its MGF.
- §§15.1, 15.2, 15.4 and 15.6 supply `TauCeti.Probability.stableMeasure`,
  `stableS1Location`, existence, support, density, and the one-sided
  `integrableExpSet_id_stableMeasure` and `mgf_id_stableMeasure_of_ne_one`
  in the same namespace.

### From Mathlib

Use Borel measure integration, pushforwards, convolution, exponential
tilts, probability laws, MGF analyticity and uniqueness, and real calculus.
The fourth-cumulant formula and the local differential characterization
are targets of this roadmap.

## References

- B. Jørgensen, [Exponential Dispersion Models](https://academic.oup.com/jrsssb/article/49/2/127/6905366),
  JRSS B 49 (1987), 127–145. Reproductive models and variance functions.
- B. Jørgensen, *The Theory of Dispersion Models*, Chapman & Hall, 1997.
  Power variance functions and the stable-law construction.
- P. K. Dunn and G. K. Smyth, [Series evaluation of Tweedie exponential dispersion model densities](https://doi.org/10.1007/s11222-005-4070-y),
  Statistics and Computing 15 (2005), 267–280. Compound Gamma density series.
- J. P. Nolan, *Univariate Stable Distributions*, Springer, 2020, Chapter 1.
  Stable parameter conventions.
- B. Kjos-Hanssen and contributors, [actlib, Actlib/Tweedie](https://github.com/bjoernkjoshanssen/actlib/tree/main/Actlib/Tweedie).
  Independent Lean work on compound Poisson and stable densities, including
  AI-assisted material. This is a source for comparison. The statements
  above stand independently of its implementation.
