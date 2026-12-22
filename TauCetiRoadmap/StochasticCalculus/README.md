# Roadmap: stochastic calculus, Brownian motion and diffusions

**Summary.** Almost every Brownian path is continuous but differentiable at no positive
time. As partitions of [0,t] get finer, the sums of its squared increments converge in
probability to t. Integrals against such paths need their own construction, and the chain rule
gains a second-order term. This roadmap builds that calculus in Lean. It constructs Brownian
motion and the stochastic integral, proves Itô's formula and the change-of-measure theorems, and
ends with stochastic differential equations (SDEs) and their link with parabolic equations.

Time is [0,∞), and every statement names its probability measure and filtration; the usual
conditions are assumed only where a statement says so. The general theory of processes and the
stochastic integral against semimartingales, on a general time set and with Hilbert-space
values, are the roadmaps GeneralTheoryOfProcesses and SemimartingaleIntegration. This roadmap
uses their case of time [0,∞), and builds what is specific to Brownian motion, to continuous local
martingales and to diffusions. Its main Itô and SDE theory is for continuous local martingales.
Vector martingales, Brownian noise and SDE states take values in finite-dimensional real
inner-product spaces. A Brownian motion relative to a filtration is adapted, with increments
independent of the past. Mathlib's Brownian predicate records only the laws and path continuity.

Wiener measure, the law of Brownian motion on continuous paths, is built from the Gaussian
finite-dimensional laws by a projective limit and the Kolmogorov–Chentsov theorem. The integral
against a Brownian motion B relative to a filtration is a limit in probability of step-process
integrals. If H is predictable and `∫_0^T H²ds` is finite almost surely for every T, the Itô
integral `∫H dB` exists, has almost surely continuous paths and is a local martingale. It is
unique up to indistinguishability: equality at all times outside one null set. If `E∫_0^T H²ds`
is finite for every T, it is a martingale and `E[(∫_0^t H dB)²]=E∫_0^t H²ds`. Brownian motion is
a semimartingale, and this integral is its semimartingale integral.

For C² functions f, Itô's formula `f(B_t)=f(0)+∫_0^t f′(B)dB+½∫_0^t f″(B)ds` holds almost surely
for all t at once; for f(x)=x² it gives `B_t²=2∫_0^t B dB+t`. Its general form treats functions,
C² in several continuous local martingales and C¹ in continuous adapted processes of finite
variation. For Brownian motion the Stratonovich chain rule has no second-order term. If h is C¹
with primitive F, the sums `Σ½(h(B_{t_i})+h(B_{t_{i+1}}))(B_{t_{i+1}}−B_{t_i})` over partitions
of [0,t] with vanishing mesh converge in probability to F(B_t)−F(B_0). Thus `∫_0^1 B∘dB=B_1²/2`
has mean 1/2, whereas `∫_0^1 B dB` has mean 0.

Let θ be predictable with `∫_0^T θ²ds` finite almost surely for each T, and let
`Z_T=exp(∫_0^T θ dB−½∫_0^T θ²ds)`. By Girsanov's theorem, if E[Z_T]=1, as Novikov's theorem
gives when `exp(½∫_0^T θ²ds)` is integrable, then under the measure with density Z_T the process
`B_t−∫_0^t θ ds` is a Brownian motion on [0,T] relative to the same filtration. For a continuous
deterministic h on [0,T], the law of B+h on [0,T] is mutually absolutely continuous with that of
B exactly when `h(t)=∫_0^t u ds` for some square-integrable u, and mutually singular otherwise.
Thus h(t)=2t qualifies and h(t)=√t on [0,1] does not.

Let the scalar equation `dX=b(t,X)dt+σ(t,X)dB` have Borel coefficients, Lipschitz in x and of
linear growth, with constants uniform on finite time intervals. A strong solution exists from
every F₀-measurable initial value, with no moment assumption. Two solutions with the same
initial value and noise are indistinguishable; this needs only the Lipschitz condition, which
cannot be dropped: `dX=2√|X|dt` with X₀=0 is solved by 0 and by t². For a bounded Borel drift
and unit diffusion, weak solutions exist and are unique in law. The Feynman–Kac formula
`u(0,x)=E[exp(∫_0^T q(s,X_s)ds)u(T,X_T)]` holds for the solution X from x, bounded Borel q, and
bounded C² u with bounded ∂ₓu solving `∂_t u+b∂_x u+½σ²∂_xx u+qu=0` on [0,T]×ℝ.

Mathlib supplies the language of filtrations, localization and Brownian laws.
[GeneralTheoryOfProcesses](../GeneralTheoryOfProcesses/README.md) supplies predictable times,
the section theorems, local martingales, the Doob–Meyer decomposition, processes of finite
variation and compensators, and
[SemimartingaleIntegration](../SemimartingaleIntegration/README.md) the integral against
semimartingales, the brackets and Itô's formula with jumps; their case of time [0,∞) is the
general part of Layers 0 and 2–5.
[StandardDistributions](../StandardDistributions/README.md) supplies Poisson moments for the
Poisson counting process, the roadmap's example with jumps, and the normalizers of its
Bessel-process examples. The [PDE](../PDE/README.md) roadmap supplies the deterministic
harmonic, Dirichlet and parabolic theory, and OneParameterSemigroups the generators and
resolvents of strongly continuous semigroups. Downstream, FinancialMathematics uses the linear
SDE with progressive coefficients and Gaussian exponential expectations.

The eleven layers, described in the guide that follows, take these topics in order. Layer 6 also
studies Brownian paths, including the strong Markov property, the law of the iterated logarithm
and local time. Suggested.lean states the headline theorems in Lean, with proofs left open; the
semimartingale Itô formula on open domains, the identification of §3.4 and vector SDEs cannot be
stated there and are specified in the layers.

## How to read the build

Layer 0 builds measurable process, stopping and augmentation adapters; Layer 1 constructs
Wiener laws; Layer 2 regularizes and localizes martingales. Layer 3 constructs the integral,
Layer 4 its brackets and maximal estimates, and Layer 5 the change-of-variables formulas.
Layer 6 develops Brownian path and potential theory; Layers 7 and 8 develop clocks and
changes of law. Layers 9 and 10 build SDEs and identify their diffusion generators and
PDE representations. The direct Brownian integral uses Layers 0–1 and elementary conditional
orthogonality, independently of the Doob–Meyer theorem.

The general theory in Layers 0 and 2–5 is the case of time `ℝ≥0` of two roadmaps that work on a
general time set. GeneralTheoryOfProcesses owns predictable times and announcing sequences, the
section theorems, simple processes and their elementary integral, martingales and local
martingales, classes D and DL, the Doob–Meyer decomposition, processes of finite variation with
their Stieltjes integrals, and compensators. SemimartingaleIntegration owns martingale transforms,
square-integrable martingales and `⟨M⟩`, semimartingales, the integral on `L(X)`, the brackets
`[X]` and Itô's formula with jumps. A
section of this roadmap whose subject they cover names the section that states the general
theorem, states the case `ℝ≥0` where this roadmap needs a specific form (with the Lebesgue time
measure, the Brownian filtration or continuous paths), and keeps the targets about Brownian
motion, the Poisson process and continuous local martingales. Labels S0–S10 in internal
references denote the layers of this roadmap.

## Conventions

- Define the progressive σ-algebra on `[0,T]×Ω` as the restriction of the σ-algebra of sets `A` such that for every `t≤T`, `A∩([0,t]×Ω)` belongs to `B([0,t])⊗F_t`; use the analogous half-line definition. Prove the equivalence between measurability of the evaluation map for this σ-algebra and native `IsProgressive`, whose definition tests every `Set.Iic t × Ω` with the product sigma algebra. S0.2 owns this conversion for `ℝ≥0` time.
- Time is `ℝ≥0`, with Lebesgue time measure `nnvolume = Measure.comap ((↑) : ℝ≥0 → ℝ) volume`, defined here. Define `timeMeasure T := nnvolume.restrict (Set.Ioc 0 T)` locally; SC owns its finite-horizon restriction and trim lemmas, and claims no provider restriction API. Stopping times take values in `WithTop ℝ≥0`. Finite horizons are closed intervals and infinite time is a distinct value. Every stopped-value theorem at infinity either restricts to `{τ<∞}`, supplies a terminal limit, or uses an explicitly declared cemetery state. Mathlib's `stoppedValue` uses `untopA`, whose fallback is not a terminal martingale limit. `ℝ≥0` is an index of the conventions of GeneralTheoryOfProcesses, and the statements of GeneralTheoryOfProcesses and SemimartingaleIntegration are used here at this index.
- In S9.1, `IsStrongSolution` means a strongly adapted continuous real process with the initial condition, pathwise time-integrability of the drift, square-integrability of the diffusion on each finite horizon, and the stated integral equation outside one null set simultaneously for all times. The representative and indistinguishability conventions below apply.
- A stochastic basis uses a measure `P` with `[IsProbabilityMeasure P]` and a Mathlib
  `Filtration ℝ≥0 mΩ`. Adaptation, strong progressive measurability and predictability are
  `StronglyAdapted`, `IsStronglyProgressive` and `IsStronglyPredictable`. Usual conditions
  mean right continuity and inclusion at time 0 of every ambient P-null set, after completing
  the ambient probability space where necessary; in Lean they are Mathlib's
  `[F.IsRightContinuous] [F.IsComplete P]`, as in GeneralTheoryOfProcesses and
  SemimartingaleIntegration. State the measure and augmentation explicitly.
  A raw natural filtration is not complete merely because the process has continuous paths.
  The native measurable predicates `MeasureTheory.Adapted` and `IsProgressive` are also
  used for Polish-valued modification statements. Consume `stronglyAdapted_iff_adapted`,
  `IsProgressive.isStronglyProgressive` and `IsStronglyProgressive.isProgressive` under their
  Borel, metrizability and countability hypotheses; these are vocabulary adapters, not new notions.
- The stochastic integral against a semimartingale is `semimartIntegral` of
  SemimartingaleIntegration §5.3, and a semimartingale is `IsSemimartingale` of
  SemimartingaleIntegration §3.1; here they are used at time `ℝ≥0`, with real or
  finite-dimensional integrators. Continuous local martingales supply the principal Itô/SDE
  theory. Finite-dimensional real inner-product spaces are the generality of vector
  martingales, Brownian noise and SDE state spaces; transport coordinate formulas along linear
  isometries. Do not silently substitute operator norm for Hilbert–Schmidt norm in the
  diffusion isometry.
- Use Mathlib's `ProbabilityTheory.IsLocalizingSequence`, `Locally` and `IsStable`.
  `Locally p ℱ X P` stops `1_{0<τ_n}X`; expose this convention and its equivalence with
  the centered convention for `X−X₀`. Initial F₀-measurable values need not be integrable
  for the centered/local theory. Actual martingale conclusions carry the needed initial
  integrability. Do not replace the existing localization framework with a private sequence.
  A local martingale is GeneralTheoryOfProcesses §2.6's `IsLocalMartingale X F P`: locally a
  martingale with càdlàg paths. Statements on a raw filtration about processes whose paths are
  only almost surely continuous use the native `Locally (fun Y => Martingale Y F P) F X P`, as
  GeneralTheoryOfProcesses §2.6 does in its targets on raw filtrations; for processes with
  càdlàg paths the two agree. Class D and class DL are Tau Ceti's `TauCeti.IsClassD` and
  `TauCeti.IsClassDL`.
- Versions agree a.s. at each fixed time; indistinguishable processes agree at every time
  outside one null set. Integrals, maximal solutions and stochastic identities are unique up
  to indistinguishability. Quotients and representative selection must preserve this distinction.
- A Brownian motion relative to ℱ has a.s.-continuous paths, is adapted, starts at 0 a.s., and has
  centered Gaussian increments of covariance `(t−s)id`, independent of ℱ_s. Pinned
  `IsBrownianReal` states laws and a.e. continuity but not this filtration relation. Define
  the relative predicate as a strengthening and prove the dictionary; do not infer Brownian
  independence in an arbitrary larger filtration from its marginal laws. Use S0.2's selected
  predictable indistinguishable version for stopped evaluations and other literal progressive
  measurability assertions. Transfer identities to the original version a.s.; do not infer
  literal raw-filtration measurability of its stopped values from a.s. path continuity.
- Quadratic variation `[M]` is optional pathwise variation, SemimartingaleIntegration §8.2's
  `semimartQuadVariation`; predictable bracket `⟨M⟩` is the compensator of the square,
  SemimartingaleIntegration §2.2's `predQuadVariation`. They agree for continuous local
  martingales, and differ
  for jump martingales. Brownian `[B]_t=t`; independent vector components have
  `[Bᵢ,Bⱼ]_t=δᵢⱼt`. Stochastic exponentials start at 1 and use centered integrators.
- Deterministic and finite-variation integrals use ordinary measure/Bochner/Stieltjes APIs and
  the pathwise Stieltjes integral of GeneralTheoryOfProcesses §4.1. Elementary integrands are
  the simple processes of GeneralTheoryOfProcesses §1.12. Brownian/Itô integrals are
  constructed separately and then identified with valid pathwise integrals when the hypotheses
  allow it, and with the semimartingale integral (§3.4). C² noise regularity and C¹ finite-variation/time
  regularity are the final Itô target; a C³ bounded-derivative proof is a lemma on its route.
- Where a target cites "the source" with a page, lemma or theorem number and no other name,
  the source is the MATH5695 outline notes listed in References.

## Layer 0: Process spaces, usual filtrations and stopping

### 0.0 deterministic measure and variation adapters

Use native set algebras,
`MeasurableSpace.generateFrom`, Borel spaces, `Measure`, `SimpleFunc`, `lintegral`,
Bochner integration and `Lp`. Prove the interval-algebra/Borel-generation and relative
Borel adapters used on real compact intervals, including unbounded intervals and all
endpoint types when forming an algebra on ℝ. Verify the Lebesgue and Dirac examples
and the probability normalization on [0,1]. Translate the set and function monotone-class
statements into native Dynkin/π-system hypotheses, and the algebra premeasure extension
into `AddContent`/Carathéodory. Keep extension existence distinct from uniqueness;
finite or sigma-finite exhaustion supplies uniqueness where used. For finite measures µ₁,µ₂
and a generating field A₀, let f≥0 be measurable and µ₁-integrable. From
`µ₂(E)=∫_E f dµ₁` on every E∈A₀, prove
`µ₂=µ₁.withDensity (ENNReal.ofReal ∘ f)`, hence µ₂≪µ₁ and equality of the
Radon–Nikodym density with f almost everywhere (using `toReal` for the real-valued
form). Apply native `MeasureTheory.ext_of_generate_finite`: the field supplies both
the π-system and the total-mass test at Ω. Retain the source's symmetric-difference
approximation route through native `exists_measure_symmDiff_lt_of_generateFrom_isSetRing`
in `MeasureTheory/Measure/MeasuredSets`: apply it to the finite measure µ₁+µ₂ and the
generating field A₀, with {Ω} as its countable covering family. Export simultaneous
µ₁/µ₂ approximation, the small-set bound for an integrable density, and the η-level-set
argument for density uniqueness as adapters of those native statements. Export these
finite-field interfaces for S8.3.

Consume native `indepFun_iff_map_prod_eq_prod_map_map` and
`IndepFun.map_add_eq_map_conv_map₀` from `Mathlib.Probability.Independence.Basic`.
For independent measurable real random variables f,g with laws μ,ν, prove the joint
sum-and-second-coordinate event formula for Borel A,B:
`P(f+g∈A, g∈B)=∫_B μ({x:x+y∈A})dν(y)`, and recover the convolution law.
Use the actual product-law identity and nonnegative Fubini, retaining measurability
of the section y↦μ({x:x+y∈A}). For any finite independent family of real increments
with measurable nonnegative Lebesgue densities, construct its product-density law
from `iIndepFun` and native `Measure.withDensity`. Transport it by cumulative sums
and prove the finite-dimensional transition-density formula: for
`0<t₁<⋯<t_k`, the value-vector density is
`Φ_(0,t₁)(x₁) ∏_(j=2)^k Φ_(t_(j−1),t_j)(x_j−x_(j−1))`.
Export the iterated-integral formula on Borel rectangles and the empty-tuple case.
When the first time is zero and X₀=0, integrate that first coordinate against δ₀
and apply the positive-time formula to the remaining increments; do not introduce
an undefined Φ_(0,0). Consume native density-product and convolution APIs from
`Mathlib.Probability.Density`, constructing their joint-density hypotheses from
independence and the marginal densities. S1.3 specializes these general law adapters
to Brownian increments; the cumulative-sum density formula remains the explicit target above.

For scalar real simple approximations, prove the expanding dyadic rounding formula's
pointwise convergence and monotonicity of absolute values at every finite input. Give a
separate valid nonnegative extended-real approximation, including the value +∞, and
prove independence of the approximation and agreement with `lintegral`. Establish the
positive/negative-part and real/imaginary-part adapters. Finite indicator-sum integration
is linear even for overlapping measurable sets when its terms are integrable; disjoint
fibers give the canonical presentation. Consume MCT, Fatou, DCT, Hölder and Lp
completeness with their actual hypotheses. For finite p≥1, fill in the summable-subsequence
proof using the Lp bounds on sums of absolute increments and monotone convergence;
for p=∞ use summable essential-sup bounds off one null set. AE limits and changes on null
sets use `AEStronglyMeasurable` representatives; literal measurability of arbitrary null-set
modifications is a separate assertion requiring completion. For integrable complex X,
use native `Measure.withDensityᵥ` and `withDensityᵥ_apply` for the countably additive
complex measure E↦∫_E X dµ, with its integrability and measurable-set hypotheses.
Consume native `Measure.variation_withDensityᵥ` from
`Mathlib.MeasureTheory.VectorMeasure.WithDensityVec` for the exact identity
`(µ.withDensityᵥ X).variation=µ.withDensity (fun x↦‖X x‖ₑ)`.

Prove the following exact indicator-series integral dictionary. On a measure space whose
sigma-algebra is generated by a ring R of finite-measure sets with a countable cover of Ω,
every complex L¹ class has a representation Σ_j c_j1_(E_j), E_j∈R, with
Σ_j |c_j|µ(E_j)<∞. Construct disjoint ring-simple approximants with summable L¹ errors,
then telescope; each difference has a disjoint presentation whose weighted coefficient
cost equals its L¹ norm. Tonelli gives absolute convergence a.e., the sum represents the
original class, and its integral is Σ_j c_jµ(E_j), independently of the representation.
Also recover the pointwise version: for measurable integrable f, require equality at every point
where the absolute indicator series converges. For every integer k≥1 cover the measurable
exceptional null set N by countably many ring sets with total measure at most 2^(−k),
using the sigma-finite premeasure extension. Insert a +1 and −1 indicator pair for every
set in every cover. Each point of N occurs in infinitely many pairs, forcing absolute
series divergence there, while the added weighted cost is at most 2Σ_k2^(−k)<∞.
Additional divergence outside N is harmless: equality is required wherever the absolute
series converges. Prove both forms and their equivalence on L¹
classes. Arbitrary sigma-generating families do not suffice: on {0,1} with counting
measure, {{0}} generates all subsets but its indicator series cannot represent 1.

For a finite nonnegative finitely additive content on a set algebra, construct the integral
of algebra-simple functions by disjointization, prove positivity, linearity and
|I(f)|≤µ(Ω)‖f‖∞, and extend it uniquely to their uniform closure. Compare with Bochner
integration when the content extends to a countably additive measure. Prove that an
unrestricted absolutely weighted-summable indicator-series extension is not
representation independent: on the finite/cofinite algebra of ℕ, assign mass 0 to finite
sets and mass 1 to cofinite sets. The constant 1 has representations `1_Ω` and `Σ_n 1_{n}`,
whose coefficient-mass sums are 1 and 0. This pins the limit of the source's extension claim.

The Stieltjes measure and integral of a path of locally bounded variation are the case
`ι = ℝ≥0` of GeneralTheoryOfProcesses §0.3 and §4.1. For a right-continuous real g of locally
bounded variation on `ℝ≥0` and T≥0, the Stieltjes measure ν_g of g stopped at T
(`stieltjesMeasureIic g T`) gives ν_g((a,b])=g(b∧T)−g(a∧T), gives no mass to {0}, and has
|ν_g|((a,b])=V_g(b∧T)−V_g(a∧T), where V_g(t)=`Var_[0,t](g)` (GeneralTheoryOfProcesses §4.1,
targets 2–3). For f∈L¹(|ν_g|), ∫_(0,t] f dg is its vector-measure integral, linear, unchanged
by |ν_g|-a.e. modification, with |∫f dg|≤∫|f|d|ν_g| (GeneralTheoryOfProcesses §4.1, targets 6
and 8). For continuous g, |ν_g| has no atoms and t↦∫_(0,t] f dg is continuous on the full
horizon, by the jump formula of target 2 and the paths of the integral (target 10). A real BV
g on [0,T] enters through the path equal to g on [0,T] and to g(T) afterwards. On [0,T] its
measure is Tau Ceti's finite-horizon `BoundedVariationOn.vectorMeasureIcc`, restated without
`DenselyOrdered` by GeneralTheoryOfProcesses §0.3 (target 7); on the densely ordered `ℝ≥0` it
is also native `BoundedVariationOn.vectorMeasure` of the constant extension, and native
`vectorMeasure_Ioc`, `vectorMeasure_singleton` and `variation_vectorMeasure_Ioc` with their
right-/left-limit formulas give the right-continuity and endpoint dictionary. Prove uniqueness
of ν_g from its interval masses and compatibility with restriction to smaller horizons.
For every real f on a compact interval, construct nested finite partitions π_n
with mesh at most 1/n whose variation sums tend to the full extended variation.
If the variation V is finite, choose a partition with sum at least V−1/n;
if V=∞ choose sum at least n. Refine it together with π_(n−1) and a uniform
fine grid. Triangle inequality proves refinement never decreases variation,
giving both nestedness and the required limit. This is a construction of a
chosen sequence, not convergence along every arbitrary partition sequence.
Keep function variation distinct from signed-measure variation. Consume native
`SignedMeasure.totalVariation_eq_variation`, `MeasureTheory.preVariationFun` and
`VectorMeasure.variation_le_of_forall_enorm_le` to give the finite measurable partition
formula and least positive measure dominating |ν(E)| on every measurable E. Translate
µ±=(|µ|±µ)/2 into native Jordan parts. On ℝ, local BV means BV on every compact
interval; prove the continuous local-BV iff difference-of-two-continuous-increasing-functions
theorem with this two-sided convention. A measurable atom has positive measure and every
measurable subset has zero or full measure; set-theoretic properness alone does not define an atom.

Identify ∫_(0,t] f dg with the difference of the two Jordan-part Bochner integrals. For
continuous f, prove convergence for every sequence of tagged finite partitions
of [0,t] with mesh→0, using the modulus of continuity times `Var_[0,t](g)`. Obtain the
continuous-BV integration-by-parts identity with both endpoint terms from native
`BoundedVariationOn.setIntegral_Ioc_leftLim_vectorMeasure_eq_sub` in
`Mathlib.MeasureTheory.VectorMeasure.IntegrationByParts`, after the stopped-path and
continuous-limit identifications. Give a valid
expanding-value truncation approximation for all L¹ integrands; fixed value windows
[−R,R] do not suffice; on the horizon [0,1], the window R=1 misses g(s)=s, f≡2. S3 consumes these deterministic
constructions pathwise.

*Needs:* GeneralTheoryOfProcesses §0.3, §4.1; Mathlib set algebras, `Measure`, `SimpleFunc`,
`lintegral`, Bochner integration, `Lp`, `BoundedVariationOn.vectorMeasure`,
`VectorMeasure.integral`; Tau Ceti `TauCeti.MeasureTheory.VectorMeasure.FiniteHorizon`.

### 0.1 path laws and random-variable spaces

Continuous paths on finite horizons use `ContinuousMap` and the uniform
   topology; infinite horizons use compact-open topology. Construct based paths, Borel evaluation,
   restriction, time/spatial shift, concatenation and stopped paths. For a real random variable ξ
   and a countable Borel set S with P(ξ∈S)=1, prove its native pushforward law equals
   `Σ_(x∈S) P(ξ=x) δ_x` and `P(ξ∈B)=Σ_(x∈S∩B)P(ξ=x)` for Borel B, with total mass 1.
   In an indexed representation `Σ_j c_j δ_(x_j)`, c_j≥0 and Σ_j c_j=1, allow repeated
   labels but aggregate their weights: `P(ξ=x)=Σ_(j:x_j=x)c_j`. Summing the full atom
   probability once per index is valid only for distinct labels. Prove both event formulas
   through native measure sums and `Measure.map`. Prove Borel generation by
   rational/dense evaluations and probability-law uniqueness from finite-dimensional laws.
   Consume native `IsCadlag`, `IsRightContinuous`, `Continuous.isCadlag` and compact
   path boundedness; give measurable evaluation/left-limit APIs needed by S2–S4; do not assume
   pointwise function-space measurable equivalence with a path space without proving it.
   Use native `MeasureTheory.AEEqFun Ω ℝ P` for scalar random variables modulo a.e.
   equality. On finite measure spaces give convergence in measure its bounded metric
   presentation `d(f,g)=∫|f−g|/(1+|f−g|)dP`. Prove representative independence, the
   metric axioms, completeness and equivalence with native `MeasureTheory.TendstoInMeasure P`
   (an elementary own proof, not taken from a source: the metric axioms from the monotonicity
   and subadditivity of `x↦x/(1+x)`; the equivalence from Markov's inequality,
   `P(|f−g|>ε)≤((1+ε)/ε)d(f,g)`, in one direction; in the other, `x/(1+x)≤x≤ε` on
   `{|f−g|≤ε}` and `x/(1+x)≤1` off it give `d(f,g)≤ε·P(Ω)+P(|f−g|>ε)`, where the finite
   total mass `P(Ω)` multiplies ε, so first let `P(|f_n−g|>ε)→0` and then ε→0;
   completeness from the almost-everywhere convergent
   subsequence of a sequence Cauchy in measure, selected by Borel–Cantelli).
   Use a distinct wrapper for real L⁰ and an equivalence with `AEEqFun Ω ℝ P`;
   no second a.e. quotient is constructed.
   Give the wrapper its metric instance. Keep `AEEqFun` free of this metric instance,
   preserving the native Lp norm topology. For 1≤p prove continuity of
   the map from `Lp ℝ p P` to this L⁰ wrapper using native
   `tendstoInMeasure_of_tendsto_Lp`. That native convergence theorem needs no finite-measure
   hypothesis; finiteness is needed both for the bounded-integral metric axioms and for its
   equivalence with convergence in measure. On infinite measure spaces the metric formula
   is not asserted: a nonintegrable real Bochner integrand has integral zero by convention.
   Prove continuity of real addition, multiplication and scalar multiplication;
   consume native Lp/a.e.-to-in-measure and subsequence a.e.-convergence results
   through their actual hypotheses. This random-variable metric does not give
   a pathwise or uniform-in-time convergence conclusion.

**Checks.**

- On [0,1] with Lebesgue measure and `f_n=n·1_{[0,1/n]}`, the distance to 0 is
  `(1/n)·n/(1+n)=1/(1+n)→0`, so `f_n→0` in L⁰ although every `‖f_n‖₁=1`; a wrapper whose
  metric agreed with the L¹ norm would get this sequence wrong.
- On the two-point uniform space with `f=1_{a}` and `g=0`, the distance is `½·½=1/4`,
  not the disagreement probability `P(f≠g)=1/2`; the two metrics are distinct, though
  both induce convergence in measure.
- For constants a,b on a space of total mass m=P(Ω) the distance is
  `m·|a−b|/(1+|a−b|)`, strictly below m when m>0 (below 1 on a probability space), so for
  m>0 the constants `n` have distance to 0 tending to m and converge to nothing, while an
  unbounded formula `∫|f−g|` would not even be a metric with values in [0,∞). For m=0
  every distance is 0, matching the one-point quotient `AEEqFun Ω ℝ 0`.
- On a one-point space with `P=3δ_a`, `f=½`, `g=0` and `ε=½`, the distance is
  `3·(½)/(3/2)=1`. The reverse bound with the total mass gives `ε·P(Ω)+P(|f−g|>ε)=3/2+0≥1`,
  while the same bound with the mass normalized to 1, `ε+P(|f−g|>ε)=½`, is violated: an
  argument that treats a finite measure as a probability measure is wrong here.

### 0.2 regularity and measurability

Construct the progressive sigma algebra and its
   evaluation-map equivalence with native `IsProgressive` under the conventions above.
   Indistinguishability is Mathlib's `ProbabilityTheory.Indistinguishable P X Y`, equality for
   every time on one common P-full event, the notion of GeneralTheoryOfProcesses. Prove its
   equivalence-relation and process-map laws.
   `exists_stronglyPredictable_ae_of_progressive` is the predictable-representative
   theorem below for real progressive inputs. Versions/indistinguishability, equivalence relations,
   representative replacement and maps of processes; continuous/right-continuous versions
   agreeing at a countable dense set are indistinguishable. Everywhere-continuous adapted and
   adapted left-continuous processes are predictable: the case `ι = ℝ≥0` of
   GeneralTheoryOfProcesses §1.2, which restates Tau Ceti's left-continuous predictability. Give a corrected explicit approximation for the source's measurability argument:
   for integer n≥1 use grid endpoints `j/n²`, `0≤j≤n³`, on [0,n], set
   `Y_n(0)=X_0`, and for `0≤j<n³` use coefficient `X_(j/n²)` on `(j/n²,(j+1)/n²]`,
   with zero after n. Prove each random coefficient gives a predictable
   measurable function by its Borel preimages, using that same half-open
   interval and its exact zero-value complement. The lag is at most 1/n²,
   so continuity gives pointwise convergence at every finite time, including 0.
   A grid ending at j=n² only reaches time 1 and does not justify the [0,n]
   claim. Keep the source's closed-interval inverse-image display separate. For a.s.-continuous adapted processes
   construct an indistinguishable predictable version by lagged dyadic approximations; a.s.
   continuity of a raw version does not itself assert literal predictability. Separately, for
   an arbitrary filtration with no completeness or right-continuity assumption, every ambient-
   product-measurable adapted process into a Polish space has a progressive modification, meaning
   equality almost surely at each fixed time. This is not indistinguishability and requires no
   path regularity or usual conditions. Use Ondreját–Seidler, *On existence of
   progressively measurable modifications*, ECP 18 (2013), no. 20,
   [Theorem 0.1](https://doi.org/10.1214/ECP.v18-2548), for this exact distinction between
   fixed-time modification and indistinguishability. Prove it acyclically: scalar conditional-expectation
   paths are regulated in L¹ for arbitrary filtrations; dyadic representatives and the countable
   set of one-sided discontinuities give progressive scalar versions; indicators extend by a
   π/λ or monotone-class argument; countable-range processes and uniformly accurate
   countable-range Polish approximations complete the construction. Build the real-time
   regulated/L¹ and representative arguments here from native increasing/decreasing sequence
   conditional-expectation limits; do not call S2/S3 regularization. On each finite horizon,
   prove separately by Fubini that this fixed-time modification gives equality a.e. for
   Lebesgue-time × P, assuming ambient product measurability of the original process. Adapted
   right-continuous/càdlàg processes are progressive; retain this path-regularity adapter as a
   separate result. For its direct proof, fix a finite horizon T, approximate on [0,T] by
   right-endpoint samples on successively finer partitions capped at T, and set the value at
   0 separately. Each coefficient is F_T-measurable, which suffices for B([0,T])⊗F_T
   measurability; the approximants need not be adapted at earlier times. Right continuity
   gives pointwise convergence. The lagged left-endpoint predictable approximation above
   uses continuity or left continuity and does not establish this right-continuous result.
   For real or finite-dimensional progressively measurable Brownian integrands, construct
   a predictable representative equal a.e. for Lebesgue-time × P on every finite horizon.
   Use bounded truncations and backward time averages: each average has continuous adapted
   paths, and translation continuity gives product-L² convergence at each fixed truncation
   and finite horizon. Choose a diagonal
   a.e.-convergent subsequence over integer horizons and take its measurable limit, with
   zero where it fails. Prove representative independence and consistency of the resulting
   product-a.e. class. Preserve the distinction from fixed-time modifications and
   indistinguishability; this is the Brownian dt×P adapter, not a claim for arbitrary µ_M.
   Prove joint and stopped measurability using existing predicates.

The optional and predictable σ-algebras, predictable times and the section theorems are the
case `ι = ℝ≥0` of GeneralTheoryOfProcesses Layer 1. The optional σ-algebra is Tau Ceti's
`Filtration.optional`, generated by the adapted càdlàg processes; on an arbitrary filtration it
is generated by the intervals `[τ,∞)` of stopping times, it lies between the predictable and the
progressive σ-algebras, and the values of optional processes at stopping times are
`F_τ`-measurable on `{τ<∞}` (GeneralTheoryOfProcesses §1.4). A predictable time is a random time
τ whose interval `[τ,∞)` is predictable (`IsPredictableTime`, GeneralTheoryOfProcesses §1.3).
Announcing sequences are those of GeneralTheoryOfProcesses §1.5 (`IsAnnouncingSequence`,
`HasAnnouncingSequence`): on `ℝ≥0`, τ has an announcing sequence iff some stopping times τ_n
increase to τ pointwise with τ_n<τ on {τ>0}. A stopping time with an announcing sequence is
predictable (GeneralTheoryOfProcesses §1.5), and under the usual conditions every predictable
time has one (GeneralTheoryOfProcesses §1.9). Minima,
maxima and countable suprema of predictable times, their restrictions to events of `F_(τ−)`, in
particular the restriction of a predictable σ to `{σ≤τ}` for a stopping time τ (the event
`{τ<σ}` lies in `F_(σ−)`), and the predictable stochastic intervals are GeneralTheoryOfProcesses
§1.3. The measurable, optional and predictable section theorems hold on an arbitrary filtration,
with no completeness or right-continuity assumption (GeneralTheoryOfProcesses §§1.6–1.8). The
decomposition of a stopping time into accessible and totally inaccessible parts, without
Doob–Meyer, is GeneralTheoryOfProcesses §1.10.

For time `ℝ≥0` prove in addition two facts. For a stopping time τ and c>0, τ+c is predictable,
announced by the stopping times `min(τ+c(1−1/n), n)`. Every optional set differs from a predictable set
by a subset of a countable union of graphs of stopping times: the optional sets with this
property form a σ-algebra, since such subsets are stable under countable unions, and it contains
every interval `[τ,∞)`, which differs from the predictable `(τ,∞)` by the graph of τ.

*Needs:* GeneralTheoryOfProcesses §§1.2–1.10; Mathlib `IsProgressive`,
`ProbabilityTheory.Indistinguishable`, `Filtration.predictable`; Tau Ceti
`TauCeti.Probability.Process.Filtration.Optional`,
`TauCeti.Probability.Process.Filtration.Progressive`.

**Checks.**

- With U uniform on [0,1], `X_t=0` and `Y_t=1_{t=U}`: at each fixed t, `P(X_t≠Y_t)=P(U=t)=0`,
  so Y is a version of X, but `{ω : ∀t, X_t(ω)=Y_t(ω)}` is empty; the quantifier order
  "for every t, almost surely" would wrongly accept this pair.
- Two processes with almost surely continuous paths that agree almost surely at every
  rational time are indistinguishable: on the common full event where both paths are
  continuous and agree on ℚ≥0 they agree everywhere.
- Changing `X` on one null set of ω gives an indistinguishable process that is not
  pointwise equal, so the definition is strictly weaker than equality of functions; and
  `X=B`, `Y=−B` fail already as versions since `P(B_1=0)=0`.

### 0.3 augmentation

Complete a probability space and transport laws and processes (Karatzas–Shreve, §2.7).
   Define `ambientNullAugmentation F P`
   on the original measurable space by adjoining every *ambient-measurable* P-null set to
   each `F_t`; prove that every ambient-measurable null set is measurable at time zero, and
   the filtration, leastness, transport and process-agreement laws. Then form the right-continuous
   hull. This is null augmentation of a filtration, not completion of the ambient probability
   space; keep the two constructions and their transport maps distinct. Natural Brownian
   usual-filtration right continuity is proved in S1/S6, not assumed here.

**Checks.**

- On a finite Ω with the discrete sigma algebra and a measure charging every point, the
  only null set is ∅, so the augmentation returns `F` itself at every time; a definition
  adjoining all subsets of null sets, or all subsets, would differ.
- On Ω=[0,1] with Borel sets, Lebesgue measure and `F_t` trivial for every t, the
  augmentation at every time is the sigma algebra of Borel sets that are null or conull;
  a single point is adjoined at time 0, and so is its complement.
- A non-Borel subset of the Cantor set is Lebesgue-null but not ambient-measurable, so the
  augmentation does not adjoin it; completion of the ambient space would, which is the
  distinction between the two constructions.

### 0.4 stopping

Extend native hitting times to continuous-time entry/exit from open,
   closed and Gδ sets under their actual path/filtration conditions. For everywhere-continuous
   adapted paths, closed-set hitting is a stopping time without assuming right continuity of the
   filtration: on [0,t], compactness and distance to the closed set give an event measurable
   from countably many samples, with time 0 handled separately. If G=⋂U_n is Gδ,
   its exit time is inf_n τ_(U_n); prove {τ_G<t}=⋃_n{τ_(U_n)<t}. To obtain the native
   stopping-time condition {τ_G≤t}∈F_t, assume a right-continuous filtration and pass through
   t+1/k. Keep the strict-time event criterion distinct on arbitrary filtrations. As a
   sharpness example, take a nontrivial event A revealed only at times t>1, the continuous
   adapted process X_t=(t−1)⁺1_A, and G={0}. Its first exit has value 1 on A and ∞
   outside A, so {τ_G≤1}=A need not belong to F_1. First exit from an open domain is
   closed-complement hitting and needs no right continuity when all paths are continuous.
   With only almost-sure path continuity, use a complete usual basis and a continuous
   indistinguishable representative for these literal stopping and evaluation statements.
   Prove boundary hitting on finite exits and monotonicity of hitting times. The ordering of
   stopping σ-algebras, the predictable intervals `(σ,τ]` and `[0,τ]`, the optional graphs and
   the measurability of evaluations on `{τ<∞}` are the case `ι = ℝ≥0` of Mathlib's stopping-time
   API and of GeneralTheoryOfProcesses §§1.1–1.4 (values of progressive and optional processes
   at stopping times). Consume native
   `stronglyMeasurable_stoppedValue_of_le`,
   `measurableSet_preimage_stoppedValue_inter` and `measurable_stoppedValue`
   through their progressive/path, Borel-space and stopping-time hypotheses.
   Decomposition over countably many values proves only the countably-valued case;
   retain the native totalization at infinity separately from finite-time evaluation.
   The début of a progressive set is a stopping time on a complete right-continuous
   filtration: Tau Ceti's `MeasurableSet.isStoppingTime_debut`, the début theorem used by
   GeneralTheoryOfProcesses §1.7, proved by measurable projection alone through Mathlib's
   `MeasureTheory.AnalyticSet` API (`MeasurableSet.analyticSet_image`,
   `AnalyticSet.image_of_continuous`, `AnalyticSet.measurablySeparable`,
   `AnalyticSet.measurableSet_of_compl`) and `TauCeti.MeasureTheory.AnalyticSet.nullMeasurableSet`.
   It selects no graph point and does not use the section theorems. The hitting time of a
   measurable set by a strongly progressive process is a stopping time under the usual
   conditions (GeneralTheoryOfProcesses §1.7, target 3).
   For right-continuous adapted paths route open-domain exit through
   progressive measurability and this debut theorem on a complete usual
   basis. Preserve the source pp186–187 proof correction: separate hits of
   every shrinking neighborhood need not give one common hit. The path
   X_t=t for t<1 and X_t=0 for t≥1 stays in (−1,1), while its near-complement
   hitting infima approach1. It refutes the quantifier swap, not the stopping
   property of that path's infinite exit time. The continuous-path direct
   theorem above remains valid on arbitrary filtrations.

*Needs:* GeneralTheoryOfProcesses §§1.1–1.4, §1.7; Mathlib `hittingAfter`, `hittingBtwn`,
`IsStoppingTime.measurableSpace`, `stoppedValue`, `MeasureTheory.AnalyticSet`; Tau Ceti
`TauCeti.Probability.Process.Debut`, `TauCeti.MeasureTheory.AnalyticSet.nullMeasurableSet`.

### 0.5 predictable times

Predictable times, announcing sequences and the predictable section theorem are the case `ι = ℝ≥0`
of GeneralTheoryOfProcesses §1.3, §1.5, §1.8 and §1.9. A predictable time is a random time τ whose
interval `[τ,∞)` is predictable (`IsPredictableTime`). An announcing sequence of τ consists of
F-stopping times τ_n, nondecreasing at every ω, with τ_n≤τ, τ_n<τ on `{τ>0}` and τ_n→τ
(`IsAnnouncingSequence`; on `ℝ≥0` this is the pointwise definition, by the Check of
GeneralTheoryOfProcesses §1.5). These are pointwise requirements. An almost surely announcing
sequence makes a stopping time τ foretellable (`IsForetellable`, GeneralTheoryOfProcesses §1.9), and
is converted to a pointwise one only through the completeness of the filtration. The following
statements are used at time `ℝ≥0`.

- *Predictable section theorem* (GeneralTheoryOfProcesses §1.8, target 6): for a predictable set
  E and ε>0 there is a predictable time T whose finite graph lies in E and with
  `P(T<∞)≥P*(projection E)−ε`, on an arbitrary filtration and without completing the
  probability space.
- *Graph to announcement* (GeneralTheoryOfProcesses §1.9, target 5): on a complete
  right-continuous basis, a stopping time with predictable graph, equivalently with predictable
  `[τ,∞)`, has an announcing sequence, including where τ is zero or infinite.
- *Values at predictable times* (GeneralTheoryOfProcesses §1.3, target 2): for a predictable real
  process H and a predictable time T, H_T is `F_(T−)`-measurable on `{T<∞}`, where `F_(T−)` is
  generated by F₀ and the events A∩{t<T}, A∈F_t.
- *Predictable intervals* (GeneralTheoryOfProcesses §1.2 and §1.3, targets 5–6): `(η,τ]` for
  stopping η,τ; `[η,τ]` for predictable η and stopping τ; `(η,τ)` for stopping η and predictable τ;
  `[η,τ)` for predictable η,τ. For `A∈F₀`, the time equal to 0 on A and ∞ off A is predictable. For
  an announcing sequence, `[τ,∞)` is the intersection of the `(τ_n,∞)` together with `{0}×{τ=0}`
  (GeneralTheoryOfProcesses §1.5, target 3).

Formalize the two-outcome
   stopping time τ=1 on A and τ=2 on Aᶜ on a probability space with 0<P(A)<1,
   F_t trivial completed by null sets for t<1 and F_t the completed σ(A) for t≥1.
   Prove its nonpredictability from the F_(1−)-measurability of the time-1 section of
   every predictable set and A∉F_(1−) modulo null sets.

*Needs:* GeneralTheoryOfProcesses §1.2, §1.3, §1.5, §§1.8–1.9.

### 0.6 homogeneous Poisson counting process

For `α : ℝ≥0` and a filtration F on a probability space, a rate-α F-Poisson process is a real
process N with `N₀=0` almost surely and `StronglyAdapted F N` such that, for all `s≤t`, the
increment `N_t−N_s` has law `(poissonMeasure (α*(t−s))).map (Nat.cast : ℕ → ℝ)` (`HasLaw`)
and is independent of `F_s` (`Indep` of its comap σ-algebra and `F s`) (Protter, Chapter I,
§3). This adds the filtration to the Poisson increment law as `IsFilteredBrownian` adds it to
the Brownian laws. At rate zero every `N_t` vanishes almost surely.

**API.**

- Increments over disjoint intervals are independent, and the future increment process
  `(N_{s+u}−N_s)_{u≥0}` is a rate-α Poisson process for its own natural filtration and is
  independent of `F_s`: prove it on finite cylinders from successive independent increments
  and extend by π–λ. MarkovChainsAndRenewal Layer 7 item 3 states the natural-history case;
  here F is arbitrary.
- The property passes to the ambient-null augmentation of F (S0.3) and to every smaller
  filtration to which N is adapted, in particular to the natural filtration of N.
- `N_t` has every finite moment, with mean `αt` and variance `αt` (StandardDistributions
  Layer 1).

**Checks.**

- At rate 2 and time 3, `N₃` has mean 6, variance 6 and `P(N₃=0)=e⁻⁶`; a law depending on
  the increment length alone would give mean 3.
- At rate zero N vanishes almost surely at each time; the definition carries no positive-rate
  hypothesis, and the jump-time results below separate that case.
- At rate 1 let `F₀` contain the event `{N₁=0}`. That event has probability `e⁻¹` and its
  intersection with itself has probability `e⁻¹`, not `e⁻²`, so `N₁−N₀` is not independent of
  `F₀`, although its law is still Poisson: the independence clause excludes this filtration.

Prove existence: for every α some probability space carries a rate-α Poisson process for its
natural filtration. On `ℚ≥0 → ℝ` take the projective limit, by Tau Ceti's
`TauCeti.Measure.exists_isProjectiveLimit_of_countable`, of the finite-dimensional laws whose
increments over successive rational times are independent with laws
`(poissonMeasure (α*(tᵢ₊₁−tᵢ))).map (Nat.cast : ℕ → ℝ)`; consistency under deleting a time
is Mathlib's `poissonMeasure_conv_poissonMeasure`. Then apply the regularization below.

Prove regularization: every rate-α F-Poisson process N has a version Ñ (`Ñ_t=N_t` almost
surely for each t) every path of which is ℕ-valued, nondecreasing and right-continuous, starts
at 0, has jumps of size one and finitely many jumps on each bounded interval, and Ñ is a rate-α
Poisson process for `ambientNullAugmentation F P`. On the nonnegative rationals the increments
are almost surely nonnegative integers. For a horizon T and the mesh `T/m`, the probability that
some mesh interval carries an increment of at least 2 is at most
`m·P(Po(αT/m)≥2)≤(αT)²/(2m)`, which tends to zero. Nested dyadic meshes and monotonicity give
one measurable full-measure event G on which the rational path is ℕ-valued, nondecreasing,
tends to 0 at 0 and has no increment of at least 2 on some dyadic mesh of each `[0,T]`, T∈ℕ. On
G put `Ñ_t=inf_{q>t, q∈ℚ} N_q`, and `Ñ=0` off G. Stochastic continuity,
`P(N_q−N_t≥1)=1−e^{−α(q−t)}→0` as q↓t, gives `Ñ_t=N_t` almost surely, and adaptation to the
augmented filtration holds because `{Ñ_t≠N_t}` is an ambient-measurable null set. No path
regularity or simple jumps are assumed from the finite-dimensional law, and N itself need not be
indistinguishable from Ñ: an arbitrary version need not have càdlàg paths.

On Ñ define the zero-based jump times `τ_k=inf{t : Ñ_t≥k+1}`, with infimum ∞ for the empty
set. Prove `{τ_k≤t}={Ñ_t≥k+1}` by right continuity, so each τ_k is a stopping time of every
filtration to which Ñ is adapted, with no usual conditions; `τ₀>0`, `Ñ_{τ_k}=k+1` on
`{τ_k<∞}`, and τ_k strictly increases in k while finite. For α>0,
`P(τ_k≤t)=P(N_t≥k+1)`, so τ_k is almost surely finite and has the Gamma (Erlang)
distribution of shape k+1 and rate α, by StandardDistributions Layer 2's Poisson-tail identity.
Prove that the waits `T₀=τ₀` and `T_{k+1}=τ_{k+1}−τ_k` are independent exponential variables of
rate α. For `0≤a₀<b₀≤a₁<b₁≤⋯≤a_k<b_k`, the event that `τ_j∈(a_j,b_j]` for every j≤k is the
event that Ñ has no increment on the gaps `(b_{j−1},a_j]` (with `b_{−1}=0`), increment exactly
one on `(a_j,b_j]` for j<k and increment at least one on `(a_k,b_k]`. Independent Poisson
increments give it probability `α^k·∏_{j<k}(b_j−a_j)·(e^{−αa_k}−e^{−αb_k})`, which is the mass
of the density `α^{k+1}e^{−αs_k}` on `{0<s₀<⋯<s_k}`; these boxes form a π-system generating the
Borel sets of that simplex. At rate zero every τ_k is ∞ almost surely and no gap law is claimed;
applying `toReal` to ∞ would produce a spurious zero wait.

Prove the augmentation statements. For Ñ, the increment `Ñ_t−Ñ_s` is the limit of `Ñ_t−Ñ_u` as
u↓s by right continuity, and each of these is independent of `F_u`, which contains the
right-continuous hull `F_{s+}=⋂_{u>s}F_u`; hence Ñ is a rate-α Poisson process for the
right-continuous augmentation. For the natural filtration of Ñ prove that its ambient-null
augmentation is right-continuous. With `G_t` the σ-algebra of the increments after t,
`F_∞=F_t∨G_t` and `G_t` is independent of `F_{t+}`. For `A∈F_{t+}`, testing against the
generating rectangles `H∩G` with `H∈F_t` and `G∈G_t` gives `E[1_A|F_∞]=E[1_A|F_t]`, so A differs
from an `F_t` event by an ambient-measurable null set (Protter, Chapter I, §4, for Lévy
processes). The raw natural filtration need not contain the null sets, and completion of the
ambient space is a separate construction (S0.3).

S2.1 proves the compensated martingales, S2.3 the nonpredictability of τ₀, S2.5 the
compensator `αt`, S3.5 the pathwise integral and S4.4 the brackets of this process.

*Needs:* §0.3; StandardDistributions Layers 1–2; Mathlib `poissonMeasure` and
`poissonMeasure_conv_poissonMeasure`; Tau Ceti `TauCeti.Measure.exists_isProjectiveLimit_of_countable`.

### Examples

The counting path with jumps at 1 and 3 has values 0, 1, 2 at times 0, 1, 3, jump times
τ₀=1 and τ₁=3, and waits 1 and 2. For g(t)=t on [0,2], its Stieltjes mass is 2 and its atom
at 0 is 0.

### Dependencies

*Needs:* Mathlib measure, process, stopping and predictable APIs; Tau Ceti analytic-set null measurability.

## Layer 1: Gaussian processes and constructed Brownian motion

### 1.1 construction

Extend the projective Gaussian family on nonnegative rational times
   with the existing countable theorem, prove moment bounds, and extend it by Kolmogorov–Chentsov
   to real time. Build the metric-parameter, complete-metric-value version of Chentsov, assuming the pair map `ω↦(X_sω,X_tω)` is Borel measurable for each s,t, with bounded
   covering-number hypotheses: on each bounded parameter region `N(ε)≤Cε^(−d)`
   and increment p-moment `E dist(X_s,X_t)^p≤C dist(s,t)^q`, with `p>0` and `q>d≥0`,
   obtain every Hölder exponent γ<(q−d)/p. For noncompact parameters use an increasing open exhaustion by totally bounded regions with the stated local bounds; expose the one-dimensional local corollary. Consume the [Krätschmer–Urusov, arXiv:2107.13837v2, Theorem 1.1](https://arxiv.org/abs/2107.13837v2) argument, with the native `IsKolmogorovProcess` edistance/lintegral-to-moment adapter owned here. Prove uniqueness
   of continuous modification, Hölder exponents `<1/2` on compact horizons and an all-paths
   continuous measurable representative. For any indexed family of standard-Borel state spaces and consistent probability
   laws on its finite products, construct the unique law on the product sigma algebra;
   prove this arbitrary-index extension using Polish realizations and compact-system
   tightness, with countable specialization and law uniqueness.

### 1.2 Wiener space

Prove `exists_wienerMeasure`: a probability measure on
   `C(ℝ≥0, ℝ)` whose coordinate process satisfies `IsBrownianReal` (Lalley, Theorem 1).
   The full uncountable function space with its product sigma algebra is not a substitute
   for this continuous-path carrier: every product-measurable set depends on countably many
   coordinates, so no nonempty such set can consist entirely of continuous paths.

   **Checks.**

   - The zero-path Dirac law has variance 0 at time 1, whereas Wiener variance is 1.
   - Under Wiener law, the coordinate at time 0 is zero a.s. and the covariance at times
     1 and 3 is min(1,3)=1; a family of independent marginal Gaussians would give 0.
   - The difference between times 1 and 3 has variance 2; multiplying paths by 2 gives
     variance 8 and fails the standard Brownian normalization.

    For a process with a continuous modification and start zero almost
   surely, construct the measurable map into based continuous path space and define its path
   law by pushforward; this law is not necessarily Wiener measure. Call it Wiener measure only
   after proving the Brownian finite-dimensional laws (equivalently, the required centered
   Gaussian increments and independence); for a Brownian motion relative to a filtration this
   follows from its defining increment conditions. Do not require the path map to embed or
   identify the original sample space. Define probability laws on
   `C₀([0,T],V)` and `C₀([0,∞),V)` with compact-open topology; prove Borel generation by
   evaluations and, on based paths, by increments. On full `C([0,∞),V)`, increments alone
   omit the initial evaluation, so adjoin `ev₀` if that carrier is used. Prove restriction
   consistency and law uniqueness. Construct centered vector Brownian motion for every
   finite-dimensional real inner-product space V; prove independent orthonormal components,
   linear-isometry transport, covariance and noncentered/random initial variants when the initial
   variable is independent of future increments. On the unbased path spaces prove the
   measurable probability kernel x↦W_x obtained by translating the centered law, adjoin
   ev₀ to the increment generators, and for every Borel probability initial law r construct
   `W_r=∫W_x r(dx)`. Prove its initial law r and independence of initial position from
   centered future increments, on finite horizons and the full half-line with restriction
   consistency. For ε≥0 prove measurability and continuity of the path map
   `D_ε(ω)(t)=ω(0)+√ε(ω(t)−ω(0))` and identify `(D_ε)_*W_r` by its
   initial law r and independent centered Gaussian increments of covariance
   `ε(t−s)Id`. For ε=0 this pushforward is the law of constant paths with
   initial law r. Prove restriction compatibility and, for c>0, invariance of
   centered Wiener law under `ω(t)↦c^(−1/2)ω(ct)`, using its finite-dimensional
   laws and evaluation-generated Borel sigma algebra. OptimalTransport §13C item 12
   constructs the scaled reference `R_r^ε` on `C([0,1];ℝⁿ)` itself, with its transition
   density, Markov and reciprocal-process properties and heat generator, and does not
   consume this roadmap. Prove here the comparison: for ε>0 the pushforward of `W_r`
   under restriction to `[0,1]` followed by `D_ε` has initial law r and independent
   centered Gaussian increments of covariance `ε(t−s)Id`, which are the finite-dimensional
   laws item 12 prescribes for `R_r^ε`, so the two laws agree by evaluation-generated
   uniqueness. Check with ε=4 and r=δ₁: `D_ε` keeps the initial value 1 and doubles the
   increments, whereas the plain scaling `ω↦2ω` would start at 2. At ε=0 OT owns the
   constant-path reference separately.
   In the inverse-Gaussian sequence construction,
   define the inverse CDF on its open image only and choose arbitrary values at its null
   endpoints. Handle L² random variables through measurable representatives or completed
   sigma-algebras: on the full-measure coordinate set the inverse maps recover each coordinate,
   which yields product-sigma equality modulo null sets, not pointwise equality for arbitrary
   L² equivalence classes. Prove the Gaussian linear span is closed under its L² limits using
   characteristic functions; establish the separable-Hilbert isometry from a countable dense
   span/orthonormal basis, and derive independence of disjoint increments from joint Gaussianity
   and orthogonality.

### 1.3 filtered laws

Define `IsFilteredBrownian F P B` as the conjunction of `IsBrownianReal B P`,
strong adaptation to F, and independence of every future increment from the earlier
sigma algebra. No usual conditions are part of this definition.

**API.**

- Deterministic restriction and shifted increments preserve the Brownian covariance rule.
- Enlargement by initial information independent of the whole path preserves the predicate.
- An indistinguishable replacement preserves the predicate if it remains strongly adapted.

**Checks.**

- For B standard and s=1,t=3, the increment variance is 2 and the covariance with B₁ is 0.
- For 2B the same variance is 8, so standard Brownian normalization fails.
- If F₀ reveals the sign of B₁, the event B₁>0 has probability 1/2 and intersects itself
  with probability 1/2 rather than 1/4; the required independence fails.

Define filtration-relative Brownian predicates strengthening
   `IsBrownianReal`, prove natural-filtration and usual-augmentation adapters, independence
   from the entire past sigma algebra/process, finite increment joint densities and
   Gaussian covariance characterizations. Build Gaussian moment polynomial identities,
   MGF/characteristic-function conditional independence and a Hilbert isonormal Gaussian
   map from deterministic L² integrands. S3.3 proves its identification with the constructed
   stochastic integral after the predictable completion is available.

### 1.4 transformations

Spatial translation, orthogonal invariance, sign, deterministic
   time shift/scaling, independent products and Brownian bridges. Prove continuous time
   inversion `tB_{1/t}` at 0 (Mörters–Peres, Theorem 1.9, p. 13) by applying S1.1 Chentsov to
   its pre-Brownian law,
   comparing its continuous modification with the original inverse at rational positive
   times and then all positive times. Consume Mathlib’s finite-law inversion proof.
   This gives `B_t/t→0` at infinity without later maximal or reflection theory
   (Mörters–Peres, Corollary 1.11, p. 14, which derives it from time inversion in the same
   order). Specify the bridge law/covariance and conditional endpoint kernel, including
   degenerate horizons and endpoint events interpreted through disintegration rather than
   conditioning on a zero-probability event by a ratio; the bridge covariance
   `min(s,t)−st/T` on `[0,T]` is an own Gaussian computation from the Brownian covariance.
   For every finite `T≥0` and continuous real K on `[0,T]`, develop the Volterra
   transformation on continuous real paths based at zero,
   `T_K x(t)=x(t)+∫₀ᵗK(s)x(s)ds`. Prove it is a continuous linear map for the
   uniform norm, with operator norm at most `1+T‖K‖∞`, is causal, and commutes
   with restriction to shorter horizons. Construct its continuous linear inverse
   `T_K⁻¹ y(t)=y(t)−∫₀ᵗK(s)exp(−∫_s^tK(u)du)y(s)ds`, prove both inverse identities
   and the bound `‖T_K⁻¹‖≤1+T‖K‖∞exp(T‖K‖∞)`, including the zero horizon.
   For standard Brownian B, prove `Y=T_K B` has centered Gaussian finite-dimensional
   laws by joint Riemann-sum/L² limits of Gaussian linear combinations. Compute
   its covariance, for t,s in the horizon, as
   `min(t,s)+∫₀ᵗK(u)min(u,s)du+∫₀ˢK(v)min(t,v)dv
   +∫₀ᵗ∫₀ˢK(u)K(v)min(u,v)dvdu`.
   Prove the required measurability and exchange of expectation and deterministic
   integration from the bounded horizon and Gaussian second moments. The Volterra
   transform and its covariance are an own computation (the Gaussian law from L² limits
   of Riemann sums, the covariance from `Cov(B_u,B_v)=min(u,v)` and Fubini on the bounded
   horizon); no source is cited for them. This uses
   S1.2–S1.3 Gaussian/path APIs; stochastic integration is not a prerequisite.

### 1.5 random-walk approximation

Make precise the source's assertion that Wiener measure is
   a limit of random-walk laws (Donsker's invariance principle; Mörters–Peres, Theorem 5.22,
   p. 132, for unit variance). For i.i.d. real increments Y_k with E[Y₁]=0 and
   E[Y₁²]=σ²<∞ with σ≥0, define the polygonal partial-sum path on [0,1] by linear interpolation of
   `n⁻¹/² Σ_{k≤⌊nt⌋}Y_k`, including the fractional last increment. Prove weak convergence of its
   law on `C([0,1])` with the uniform topology to that of σB (including the degenerate σ=0 case).
   Use the native scalar finite-variance CLT
   `ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum_sub` from
   `Mathlib/Probability/CentralLimitTheorem.lean` for finite-dimensional convergence, plus
   `ProbabilityTheory.tendstoInDistribution_iff_tendstoInDistribution_inner` for the
   finite-dimensional real inner-product-valued Cramér–Wold step (with its Borel and
   a.e.-measurability hypotheses), instantiated in `EuclideanSpace ℝ ι` rather than the raw
   function space `ι→ℝ` when the latter lacks a finite-dimensional instance. For selected
   times, split the increments into disjoint blocks.
   A block of length m_n has the law of the first m_n terms of the same i.i.d. sequence; apply
   the scalar CLT along m_n→∞, multiply by √(m_n/n)→√(t−s), and combine independent blocks:
   independent block vectors whose marginals converge in law converge jointly to the product law,
   by characteristic-function factorization (or Cramér–Wold together with independence).
   The fractional endpoint term Y_(⌊nt⌋+1)/√n tends to zero in probability by finite second
   moment. State the finite-dimensional Slutsky/continuous-mapping steps; the zero-variance case
   is deterministic.

   Prove tightness first for bounded centered increments by the uniform fourth-moment increment
   bound E|Xⁿ_t−Xⁿ_s|⁴≤C|t−s|², including intervals shorter than 1/n. Apply the
   quantitative Kolmogorov–Chentsov chaining estimate: this gives uniform probability control
   of a Hölder modulus for every exponent below 1/4, hence tightness by Arzelà–Ascoli. For general finite-variance increments, truncate at level R and
   recenter. Prove the independent-centered-partial-sum maximal inequality
   `P(max_(k≤n)|Σ_(j<k)Z_j|≥λ)≤Σ_(j<n)E[Z_j²]/λ²` for λ>0 by the first discrete
   crossing and independence of its later increments. This bounds the discarded centered
   polygonal path in sup norm in probability uniformly in n by its discarded variance; hence for
   every δ>0, `sup_n P(‖Xⁿ−Xⁿ,R‖∞>δ)→0` as R→∞. The truncated variance tends to σ².
   For the modulus of continuity use
   `ω(Xⁿ,η)≤ω(Xⁿ,R,η)+2‖Xⁿ−Xⁿ,R‖∞`; state the two-limit quantifiers to transfer tightness
   from the fixed-R sequences to the full sequence. This discrete argument uses no
   continuous-time optional sampling or maximal theorem from S2. Combine full-sequence
   finite-dimensional convergence with tightness and uniqueness of the continuous Gaussian law
   by Prokhorov. Consume Mathlib's existing Lévy–Prokhorov metric and tightness/Prokhorov APIs;
   path-space tightness and interpolation are the missing connecting results, not a new CLT,
   Prokhorov metric or double-limit approximation theorem.

### Examples

Brownian covariance at times 1 and 3 is 1; the increment variance is 2. At scale ε=0, every increment is 0 while the initial law is retained.

### Dependencies

*Needs:* Layer 0 process/path adapters; Mathlib Gaussian projective families and scalar CLT; Tau Ceti countable projective existence. Chentsov and interpolation supply the path regularity, independently of Layers 2–5.

## Layer 2: Continuous-time martingales and localization

### 2.1 process operations

Consume native martingale definitions and conditional expectation.
   Use `MeasureTheory.condLExp` from
   `Mathlib.MeasureTheory.Function.ConditionalLExpectation` for nonnegative
   `ℝ≥0∞`-valued conditional expectation. State `G≤mΩ` and the sigma-finiteness of
   `P.trim` (automatic on this probability basis); the definition's fallback value
   outside those hypotheses is not a conditional-expectation theorem. Consume
   `measurable_condLExp`, `setLIntegral_condLExp` and `ae_eq_condLExp`; derive the
   nonnegative tower law directly from the integral characterization on every
   measurable test set. Prove G-measurable pull-out first for indicators and
   simple functions, then extend it by monotone approximation. Prove agreement with
   native real L¹ conditional expectation where both apply. Do not introduce a
   competing nonnegative construction. For real X and convex φ, prove conditional Jensen when
   `X∈L¹` and `φ(X)∈L¹`; state the nonnegative extended-integral variant separately with
   measurability and integrability hypotheses. For an independent sequence of integrable real variables `(Y_k)`, set
   `F_n=σ(Y_k:k<n)` and `S_n=Σ_(k<n)(Y_k−E[Y_k])`. Prove integrability and the
   martingale identity `E[S_(n+1)|F_n]=S_n`; when the Y_k have mean zero the same conclusion
   holds for the uncentered partial sums. Use independence from the full past sigma-algebra
   and the conditional expectation/tower API. These are source examples, not
   separate conditional-expectation suppliers.

   Construct the signed sigma-integrable extension needed by S6.1. For an ambient measurable real X,
   a sub-sigma-algebra G and increasing G-measurable sets A_n covering Ω up to a null set with
   `1_{A_n}X∈L¹(P)`, construct a G-measurable finite real Y satisfying `1_{A_n}Y = E[1_{A_n}X|G]`
   a.s. for every n. Prove compatibility on overlaps by ordinary L¹ indicator pull-out, select
   representatives outside the countable union of exceptional sets, and glue on the disjoint
   differences of A_n. Prove uniqueness up to a.e. equality, independence of the cover, localization
   to G-events and agreement with ordinary conditional expectation for X∈L¹. Supply linearity on
   common exhausting covers, the tower law when X is sigma-integrable relative to the smaller
   sigma-algebra, and G-measurable multiplication on the domain where the products are
   sigma-integrable (use common localizing sets controlling both the original cover and the
   multiplier). This is a signed extension on its explicit domain, not an ordinary Bochner integral
   of a nonintegrable X. Also export the equivalent integral identity on every G-measurable subset
   of each A_n. Prove limits under L¹/Lp convergence, Brownian `B`, `B²−t`, exponential martingales
   and the compensated Poisson square examples. Martingale transforms of simple processes belong to
   SemimartingaleIntegration §1.1 and convex functions of martingales to GeneralTheoryOfProcesses
   §2.1; this section does not use the former. State explicitly that for a rate-α F-Poisson process
   N (S0.6), both `N_t−αt` and `(N_t−αt)²−αt` are Lᵖ martingales for every finite p≥1 on finite
   horizons, relative to F and to its ambient-null and right-continuous augmentations. Prove them at
   s<t from independence of `N_t−N_s` and `F_s` and the Poisson mean and variance:
   `E[N_t−N_s|F_s]=α(t−s)` and, for `M_t=N_t−αt`, `E[M_t²−M_s²|F_s]=E[(M_t−M_s)²]=α(t−s)`; in
   particular `E[(N_T−αT)²]=αT`. S0.6's regularized version has càdlàg paths for every ω and gives
   the right-continuous versions; the martingale identities are a.s. statements. For standard
   Brownian motion with `B₀∈Lᵖ`, `B` is a continuous Lᵖ martingale, and `B²−t` is continuous L^(p/2)
   when p≥2. An arbitrary finite-moment Brownian initial value is treated separately from its
   centered increments. For a process with its natural filtration, also prove the source's
   finite-history martingale criterion: the martingale conditional-expectation identity is
   equivalent to `E[X_{t_{n+1}} | σ(X_{t₁},…,X_{t_n})]=X_{t_n}` for every finite strictly increasing
   history `t₁<⋯<t_n<t_{n+1}`. Prove the extension from finite-coordinate events to the generated
   natural σ-algebra by a monotone-class argument; retain integrability and the all-times
   quantifiers.

### 2.2 Doob theory

Doob's inequalities, upcrossings, convergence, regularization, and classes D and DL are the
case `ι = ℝ≥0` of Tau Ceti's general-index martingale theory and of GeneralTheoryOfProcesses
§§2.1–2.4 and §2.7. At time `ℝ≥0` they give the following statements.

- *Maximal inequalities* (Tau Ceti's `TauCeti.Probability.Martingale.MaximalInequality.Basic`
  and `TauCeti.Probability.Martingale.MaximalInequality.Lp`, with GeneralTheoryOfProcesses §2.1,
  target 8, for suprema over all times). For an integrable nonnegative discrete submartingale X
  and λ>0, the source p.218 event refinement
  `λP(max_(k≤n)X_k≥λ)≤E[X_n 1_{ {max_(k≤n)X_k≥λ} }]`, with the terminal event indicator, and its
  real-time càdlàg version. For a real càdlàg submartingale X, `λP(sup_(s≤t)X_s≥λ)≤E[X_t⁺]` for
  λ>0. For every right-continuous Lᵖ martingale M, 1≤p<∞, the event form
  `λ^p P(sup_(0≤s≤t)|M_s|≥λ) ≤ E[|M_t|^p 1_{ {sup_(0≤s≤t)|M_s|≥λ} }]` for λ≥0, which is stronger
  than the weak bound. For nonnegative càdlàg submartingales and p>1,
  `‖sup_(s≤t)X_s‖_p≤p/(p−1)‖X_t‖_p`, applied to |M| for martingales and to X⁺ for general
  submartingales; it is not an absolute-value maximal bound for arbitrary signed
  submartingales. Running suprema of right-continuous processes are measurable.
- *Upcrossings and closed martingales.* The upcrossing inequalities are GeneralTheoryOfProcesses
  §2.1 (target 9) and §2.4 (target 2). A right-continuous martingale is uniformly integrable iff
  it is the conditional expectation of an integrable terminal value, to which it then converges
  almost surely and in L¹ (GeneralTheoryOfProcesses §2.3, targets 7–9, and §2.7, target 2).
- *Regularization* on usual bases: a martingale, and a submartingale whose expectation t↦E[X_t]
  is right-continuous, has a càdlàg modification (GeneralTheoryOfProcesses §2.4, targets 7–8).
  State the corresponding integrability conditions on each finite horizon and the UI conditions
  used for terminal-limit assertions.
- *Classes D and DL* are Tau Ceti's `TauCeti.IsClassD` (uniform integrability of the values at
  bounded stopping times) and `TauCeti.IsClassDL` (at the stopping times bounded by each fixed
  horizon). The stopped-family uniform-integrability statements, and the criteria for
  martingales and nonnegative submartingales, are GeneralTheoryOfProcesses §2.7 (targets 1–2).

For time `ℝ≥0` prove in addition the following. A real right-continuous submartingale with
`sup_t E[X_t⁺]<∞` converges almost surely, and a right-continuous martingale bounded in Lᵖ, p>1,
converges almost surely and in Lᵖ; apply the upcrossing inequality along countable dense sets.
A strongly adapted local martingale (GeneralTheoryOfProcesses §2.6) of class DL is a martingale: along a
localizing sequence τ_n, the stages `1_{τ_n>0}M_(t∧τ_n)` converge to M_t almost surely and are
uniformly integrable, so the martingale identities pass to the limit.
Prove the Scheffé converse for real variables: if every ξ_n and ξ is integrable, `ξ_n→ξ` almost surely and `E|ξ_n|→E|ξ|`, then `ξ_n→ξ` in L¹ and the family is uniformly integrable. The integrability of every term includes the finitely many initial terms, not only the eventual tail.
A submartingale is not generally a terminal conditional martingale; use its proper
inequality/decomposition statement.
   On `[0,1]` with completed Lebesgue measure, let F_n be generated by the dyadic partition into
   intervals of length `2⁻ⁿ`. Prove `σ(⋃ₙF_n)` is the Borel σ-algebra modulo null sets and, for
   every ξ∈L¹, `E[ξ|F_n]→ξ` almost surely and in L¹. Also prove the source's non-UI example
   `ξ_n=2ⁿ1_[0,2⁻ⁿ)`: it is an (F_n)-martingale, converges to zero almost surely, has expectation
   one for every n, is not uniformly integrable, and cannot be `E[ξ|F_n]` for one terminal
   ξ∈L¹. The last conclusion follows from L¹ convergence of conditional expectations once the
   generating-field statement is established.
   Include a concrete complete dyadic filtration which is not right-continuous. On completed
   Lebesgue `[0,1]`, let D_n be generated by the dyadic intervals of level n together with
   every ambient probability-null set, and set `F_t=D_{⌈t⌉}` for t≥0, with D_0 trivial modulo
   null sets. Then F is increasing and complete,
   but `F_0` is strictly smaller than `F_{0+}=⋂_{s>0}F_s=D_1`: the first-half interval
   `[0,1/2)` lies in D_1 and not in the completed trivial D_0. This is an explicit witness to
   failure of right continuity, not merely a label on the discrete dyadic filtration. If a
   source display instead uses closed adjacent cells, record that literal convention separately:
   endpoint overlaps prevent a literal partition, and the equivalence to half-open cells is only
   modulo the finite-grid null set under completed Lebesgue measure.
   Recover Kolmogorov's tail zero–one law using native
   `ProbabilityTheory.measure_zero_or_one_of_measurableSet_limsup_atTop`,
   identifying its lattice limsup of the coordinate σ-fields with the tail σ-field.
   Also give the source's conditional-expectation proof: a tail event A is independent
   of each finite-prefix field F_n, so `E[1_A|F_n]=P(A)` a.s.; uniform integrability
   and the generated-field limit identify this constant with `1_A`, yielding
   `P(A)∈{0,1}`. This is an adapter and proof dictionary, not another zero–one API.

*Needs:* GeneralTheoryOfProcesses §§2.1–2.4, §§2.6–2.7; Mathlib discrete martingales,
upcrossings and `UniformIntegrable`; Tau Ceti
`TauCeti.Probability.Martingale.MaximalInequality.Basic`,
`TauCeti.Probability.Martingale.MaximalInequality.Lp`, `TauCeti.Probability.Martingale.ClassD`.

**Checks.**

- Brownian motion on `[0,∞)` is of class DL but not of class D: on `[0,T]`,
  `|B_τ|≤sup_{s≤T}|B_s|`, which is in L² by Doob's inequality, while the bounded deterministic
  times n give `E|B_n|=√(2n/π)→∞`, so the values at bounded stopping times are not even
  L¹-bounded.
- For ξ∈L¹ on a usual basis the right-continuous version of `E[ξ|F_t]` is of class D: optional
  sampling gives `M_τ=E[ξ|F_τ]`, and the conditional expectations of one integrable variable
  are uniformly integrable.
- The inverse radial process `1/‖x+W_t‖` of three-dimensional Brownian motion W, x≠0, is a
  local martingale bounded in L² that is not a martingale (S9.4a), so it is not of class DL,
  since a strongly adapted local martingale of class DL is a martingale; L² boundedness of the fixed-time values
  does not give class DL.

### 2.3 optional sampling

Optional sampling at time `ℝ≥0` is the case `ι = ℝ≥0` of GeneralTheoryOfProcesses §2.1 and
§2.3. Stopping times are approximated from above by stopping times with finitely many values
(GeneralTheoryOfProcesses §0.1, in place of dyadic ceilings), and the stopped values converge in
Lᵖ (GeneralTheoryOfProcesses §2.1, target 1). Bounded-time sampling: for a right-continuous
martingale M with values in a Banach space and stopping times σ≤τ≤T, `M_σ=E[M_τ|F_σ]`, and the
stopped process `M^τ` is an F-martingale (GeneralTheoryOfProcesses §2.1, target 2); real
right-continuous submartingales satisfy the corresponding inequality (GeneralTheoryOfProcesses
§2.1, targets 3–5). For a uniformly integrable right-continuous martingale and every stopping
time τ, possibly infinite, `M_τ=E[M_∞|F_τ]`, where M_∞ is the almost sure limit
(GeneralTheoryOfProcesses §2.3, targets 8–9). Prove in addition that a stopped martingale `M^τ` is a martingale for the
time-changed filtration `(F_(τ∧t))_t`, with the Lᵖ estimates of its values.
   Formalize the doubling strategy counterexample and this discrete alternative to UI:
   for a martingale ξ_n indexed from 1 and a stopping index τ, assume τ<∞ a.s.,
   ξ_τ∈L¹ and `E[ξ_n1_{τ>n}]→0`. Prove `E[ξ_τ]=E[ξ_1]` from bounded stopping
   and `ξ_τ=ξ_(τ∧n)+(ξ_τ−ξ_n)1_{τ>n}`. The tail hypothesis is a signed expectation
   limit; a stronger absolute-tail limit is sufficient but is not the literal hypothesis.
   For independent fair signs η_k, k≥1, set τ=inf{k≥1:η_k=1} and
   `W_n=Σ_(1≤k≤n)2^(k−1)1_{τ≥k}η_k`, W₀=0. Prove predictability of the
   stakes, τ<∞ a.s., `W_n=1−2^n1_{τ>n}`, `E W_n=0`, and W_τ=1 a.s.
   Compute `E[W_n1_{τ>n}]=−1+2^(−n)→−1`, so the signed tail condition fails.
   The ungated martingale `X_n=Σ_(1≤k≤n)2^(k−1)η_k` agrees with W_n on
   {τ>n} and at τ, and has the same tail failure, but differs after the first win.
   Give no unbounded sampling conclusion without integrability/UI or a verified alternative.
   As the bounded gambler’s-ruin application, for a nearest-neighbor walk whose +1 and −1 step probabilities are p and q, with 0<p,q<1,
   p+q=1, p≠q, and exit barriers −s and r for positive integers r,s, prove the upper-exit
   probability `P(ξ_τ=r)=((q/p)^s−1)/((q/p)^(r+s)−1)`; for p=q=1/2
   prove `s/(r+s)` directly by sampling the bounded position martingale. The p=1,q=0
   endpoint is recorded separately as the p.1 source exception.
   For α>0 and every filtration F for which S0.6's
   regularized process Ñ is a rate-α Poisson process, prove that its first jump τ₀ admits no
   announcing sequence (GeneralTheoryOfProcesses §1.5), not even an almost-sure one. If F-stopping times ρ_n increase to
   τ₀ with ρ_n<τ₀ (recall τ₀>0 everywhere), bounded sampling of the right-continuous martingale
   `Ñ_t−αt` (S2.1) at `τ₀∧k` and `ρ_n∧k` gives `E[Ñ_{τ₀∧k}−Ñ_{ρ_n∧k}]=αE[τ₀∧k−ρ_n∧k]`, which
   tends to 0 by dominated convergence. But `Ñ_{τ₀∧k}−Ñ_{ρ_n∧k}=1_{τ₀≤k}`, whose mean is
   `1−e^{−αk}>0` for k>0. On a usual basis the graph-to-announcement theorem of §0.5
   (GeneralTheoryOfProcesses §1.9) then shows that the graph of τ₀ is not predictable, so τ₀ is
   not a predictable time. The exponential law of τ₀ alone does not give this; the
   argument uses the martingale property relative to F. Martingales at predictable times are
   GeneralTheoryOfProcesses §4.5.

*Needs:* §0.5, §0.6, §2.1; GeneralTheoryOfProcesses §0.1, §1.5, §1.9, §2.1, §2.3; Mathlib discrete
optional sampling.

### 2.4 local theory

Local martingales are GeneralTheoryOfProcesses §2.6's `IsLocalMartingale M F P`: M has locally,
through Mathlib's `Locally` with its initial-time indicator, the property "martingale with càdlàg
paths" (Revuz–Yor, Chapter IV, §1; Karatzas–Shreve, §1.5). Locally square-integrable martingales
are GeneralTheoryOfProcesses §2.6's `IsLocallySquareIntegrable`. On a raw filtration, for processes whose paths are only
almost surely continuous, this roadmap uses the native `Locally (fun Y => Martingale Y F P) F M P`,
as GeneralTheoryOfProcesses §2.6 does in its targets 6–10; for processes with càdlàg paths the
two notions agree (GeneralTheoryOfProcesses §2.6, target 1).

The following are the case `ι = ℝ≥0` of GeneralTheoryOfProcesses §§2.5–2.6 and of Tau Ceti's
local-martingale modules, which GeneralTheoryOfProcesses §2.6 uses as they are.

- Adaptation after usual completion (GeneralTheoryOfProcesses §2.5) and the centered
  initial-value dictionaries (GeneralTheoryOfProcesses §2.5, target 6; Tau Ceti `TauCeti.Probability.Martingale.Local.Centering`). Native `Locally`
  alone does not assert literal adaptation of the original process: its indicator can hide
  arbitrary values on null sets.
- Minima, diagonal and flattening of localizing sequences, and stability under stopping
  (GeneralTheoryOfProcesses §2.5, targets 1–3, and §2.6, target 2): martingales with càdlàg paths form a stable class, while
  bare `Martingale` is not stable under arbitrary stopping (Checks).
- On raw filtrations (GeneralTheoryOfProcesses §2.6, targets 6–10): stability for strongly progressive martingales with
  almost surely right-continuous paths; bounded localization of a local martingale with almost
  surely continuous paths, whose stages Zⁿ satisfy `|Zⁿ_t−Zⁿ_0|≤n+1` and `|Zⁿ_t|≤2n+1` for all
  n, t outside one null set, with no adaptation of M and no integrability of M₀ (target 7);
  descent from a larger filtration, or from the completed space, of a strongly adapted process
  with almost surely continuous paths, with actual native F-localizing sequences (target 8);
  predictable versions (target 9); and the passage to the right-continuous hull (target 10).
- A strongly adapted bounded local martingale is a martingale; a strongly adapted nonnegative
  local martingale is a supermartingale when its initial value is integrable (Tau Ceti
  `TauCeti.Probability.Martingale.Local.Dominated` and `TauCeti.Probability.Martingale.Local.Nonnegative`).

Own the following raw-filtration targets at time `ℝ≥0`. Throughout, path continuity means
continuity outside one common null set, and not existence of a continuous modification at each
fixed time.

   - **Countable-range optional sampling.** For a raw filtration and a real martingale Y,
     every countable-range stopping time ρ gives a literally adapted martingale
     `1_{0<ρ}Y^ρ`. Consume native `Martingale.stoppedValue_ae_eq_condExp_of_le_const_of_countable_range`
     and `Martingale.stoppedValue_ae_eq_condExp_of_le_of_countable_range`
     from `Probability/Martingale/OptionalSampling`. At a deterministic horizon t,
     apply them to ρ∧t; the countable partition also gives literal adaptation.
     For s≤t split into {ρ≤s} and {ρ>s}
     to obtain its martingale identity, then multiply by the F₀-measurable indicator
     1_(0<ρ). No right continuity or path
     regularity is required for this countable-range theorem.
   - **Countable-range level localizers.** For every raw-F strongly adapted real X
     with common-null-set continuous paths, construct pointwise monotone countable-range
     F-stopping times η_n tending to ∞ a.s. Define S_C as the first hit of
     `|X_t−X₀|≥C`; this pathwise comparison time need not itself be an F-stopping
     time. Require `S_((n+1)/2)≤η_n≤S_(n+1)` a.s. and
     `∀ᵐω, ∀n t, |X_(t∧η_n)(ω)−X₀(ω)|≤n+1`.
     This construction uses adaptation and continuity, independently of any local-martingale
     hypothesis. Build the dyadic hits and attained minimum as follows, and use finite
     maxima to make the sequence monotone. Export it for the following adapters.
     For each C>0 choose thresholds θ_j=C(1−2^(−j−1)) and first hits on dyadic grids.
     Fix a measurable full-measure set G₀ contained in the common continuity event.
     On G₀ identify S_C with the supremum, over lower levels θ↑C, of the
     infima of rational q with |X_q−X₀|>θ. This gives an ambient-measurable
     representative of S_C, without claiming it is a raw stopping time. Extend
     it measurably off G₀. Form the grid-miss events on G₀ with this representative,
     and prove the rational characterization and measurability before using their probabilities.
     Choose each grid fine enough that the chance of missing the lower threshold
     before the continuous-path C-level hit is summable in j. Use Borel–Cantelli.
     Define the new time as the infimum of these grid hits when that infimum is
     attained, and ∞ otherwise. Prove it is a stopping time by the countable union
     over a candidate attaining index and the countable comparisons with all other
     grid hits. Its range is countable. Prove a.s. attainment: each grid hit h_j
     is at least S_(θ_j), these lower bounds increase to S_C, and Borel–Cantelli
     makes h_j≤S_C eventually. If some h_j<S_C, only finitely many other h_j can
     lie below an intermediate value, so a minimum is attained; otherwise eventually
     h_j=S_C. Treat S_C=∞ separately. Thus the fallback ∞ does not spoil the
     a.s. bound. Almost surely the attained minimum lies before the C-level
     hit and after the C/2-level hit. Finite maxima over levels C=k+1, k≤n, make these
     times monotone, keep the bound n+1, and tend to ∞.
   - **Progressive stopped-stage descent.** For strongly progressive X, a native localizing
     sequence τ, martingales Y_n, and simultaneous-time a.e. equality of Y_n with the native
     stopped stages `1_{0<τ_n}X`, prove `Locally (fun Z => Martingale Z F P) F X P`.
     Retain the probability, filtration, localizing-sequence and strong-progressive
     hypotheses. It is separate from the weaker continuous-surrogate lemma.
   - **Raw bounded localizers.** For a native raw-F local martingale M with almost-sure
     continuous paths, GeneralTheoryOfProcesses §2.6 (target 7) gives raw-F localizers ρ_n with
     `∀ᵐω, ∀t, |Zⁿ_t(ω)−Zⁿ_0(ω)|≤n+1`, where `Zⁿ=stoppedProcess (1_{0<ρ_n}M) ρ_n`, and bounded
     full stopped processes, hence every finite Lp moment, without assuming integrability
     of M₀. Also form the adapted surrogate of M: the pointwise limit, or zero when the limit
     fails to exist, of the original native stopped martingales. Prove that it is strongly
     adapted and agrees with M at all times outside one common null set. The F₀ cutoff
     uses the surrogate's value `M̃₀=lim_k 1_{σ_k>0}M₀` (zero if the limit fails),
     rather than assuming the literal M₀ is F₀-measurable.
   - **Stopped-version adapter.** If X is F-strongly-adapted and a.s. continuous,
     τ_n is an actual native F-localizing sequence, Yⁿ are F-martingales, and
     `∀n, ∀ᵐω, ∀t, stoppedProcess (1_{0<τ_n}X) (τ_n) t ω=Yⁿ_t ω`,
     prove native `Locally (Martingale · F P) F X P`. Use the independent
     countable-range level localizers, F₀ cutoffs and bounded conditional convergence.
     An equality at each fixed time alone does not provide the common path event.
   - **Raw descent.** If M is raw-F strongly adapted, has almost-sure continuous
     paths, and is a local martingale for a larger filtration G, or for a filtration on the
     completed space under the completed measure, it is a native F-local martingale, with
     actual native F-localizing sequences (GeneralTheoryOfProcesses §2.6, target 8). Prove
     that the raw stopping predicates are unchanged, a.e. statements and integrals transfer,
     and conditional expectations onto each raw F_t agree a.e. across completion for
     integrable variables.
   - **Usual-augmentation lift.** An a.s.-continuous raw-F native local martingale is
     local for the completed right-continuous augmentation under the completed measure:
     GeneralTheoryOfProcesses §2.6 (target 10) for the right-continuous hull, with the null
     augmentation of §0.3; transport the raw localizers, and add the càdlàg version.
     This precedes use of S2.5 and S3–S4 usual-basis constructions on raw inputs.

   For 1≤p<∞ and every fixed finite t, uniform integrability of the family
   {|M_(t∧σ_n)|^p:n∈ℕ} upgrades a strongly adapted local martingale to an Lp
   martingale. Conversely, on a usual basis a right-continuous Lp martingale has
   this UI property for every stopping localizer sequence: use optional sampling
   and conditional Jensen against |M_t|^p at σ_n∧t. This is a fixed-horizon claim.
   On a usual basis also prove that the strict-level times
   τ_k=inf{t>0:|M_t−M₀|>k}, k≥1, are stopping and increase to infinity for
   continuous adapted M (GeneralTheoryOfProcesses §2.5, target 8, for càdlàg paths). When M is also a local martingale, their centered
   stopped increments are bounded by k
   and are martingales, hence have every finite Lp moment. Add F₀ cutoffs for
   full native stopped-process bounds when M₀ is not integrable. On a usual basis use the adaptation result above; on a
   raw basis retain adaptation as a hypothesis rather than inferring it from `Locally`.

*Needs:* §0.3; GeneralTheoryOfProcesses §2.5, §2.6; Mathlib `ProbabilityTheory.Locally`,
`ProbabilityTheory.IsLocalizingSequence`, `ProbabilityTheory.IsStable`,
`Martingale.stoppedValue_ae_eq_condExp_of_le_of_countable_range`; Tau Ceti
`TauCeti.Probability.Martingale.Local.Centering`, `TauCeti.Probability.Martingale.Local.Dominated`,
`TauCeti.Probability.Martingale.Local.Nonnegative`,
`TauCeti.Probability.Martingale.Local.UniformIntegrable`.

**Checks.**

- A martingale with càdlàg paths is a local martingale through the constant localizing sequence `τ_n=∞`
  (native `isLocalizingSequence_const_top`); the indicator `1_{0<∞}` is 1, so every stopped
  stage is the process itself.
- A constant process `X_t=ξ` with ξ `F_0`-measurable and not integrable (a Cauchy
  variable) is a local martingale: `τ_n=0` on `{|ξ|>n}` and `∞` otherwise is a stopping
  time because `{|ξ|>n}∈F_0`, the stages `1_{0<τ_n}ξ=ξ1_{|ξ|≤n}` are bounded constant
  martingales, and `τ_n→∞` since ξ is finite. Without the indicator the stopped process
  is ξ itself, not integrable, so a convention without the time-zero indicator rejects this
  example; this is the convention the dictionary with the centered form `X−X₀` records.
- `B²−t` is a local martingale (a martingale) while `B²` is not: a nonnegative local
  martingale is a supermartingale, and `E[B_t²]=t` increases. A sign error in the bracket
  compensation would accept `B²+t` instead.
- If U is uniform on [0,1] and F_t=σ(U), then X_t=1_(t=U) is a martingale,
  while stopping at U gives 1_(U≤t), which is not a martingale: bare `Martingale` is not stable
  under arbitrary stopping. The paths of X are not right-continuous at U, so the stability of
  martingales with càdlàg paths does not apply to X.

### 2.5 Doob–Meyer

The Doob–Meyer decomposition is the case `ι = ℝ≥0` of GeneralTheoryOfProcesses Layer 3. Under
the usual conditions `[F.IsRightContinuous] [F.IsComplete P]`, a càdlàg submartingale of class D
is the sum of a martingale and of a unique predictable càdlàg integrable increasing process
starting at 0, its compensator (GeneralTheoryOfProcesses §3.2, with the uniqueness of
GeneralTheoryOfProcesses §3.3). A càdlàg submartingale of class DL, and a càdlàg local
submartingale, have the same decomposition, with a martingale, respectively a local martingale
(GeneralTheoryOfProcesses §3.4). The discrete compensators along finite
meshes, their uniform integrability and the Komlós limit are GeneralTheoryOfProcesses §§3.1–3.2.
A statement carrying the compensator as a hypothesis does not construct it. The compensator of a
process of locally integrable variation is GeneralTheoryOfProcesses §4.6 (`IsPredictableCompensator`,
`compensator`).

Prove the dictionary between these hypotheses and the form `[P.IsComplete]`
`[F.IsRightContinuous]` together with
`hcomplete : ∀ A : Set Ω, MeasurableSet A → P A = 0 → MeasurableSet[F 0] A`: each implies the
other, since under either every P-null set is measurable and lies in `F 0`. The premise
`hcomplete` says that ambient-measurable null sets are already visible at time zero; it is not
inferred merely from right continuity or from completion of a different measure space. A proof
that uses a usual-augmentation predicate on `NullMeasurableSpace Ω P` with `P.completion`
constructs the same-space transfer to these hypotheses.

The predictable bracket ⟨M⟩ of a locally square-integrable martingale is SemimartingaleIntegration
§2.2 (`predQuadVariation`): the predictable increasing process starting at 0 with `M²−⟨M⟩` a
local martingale. For a continuous local martingale M, ⟨M⟩ has continuous paths: its jump at a
predictable time T is `E[(ΔM_T)²|F_(T−)]=0` (SemimartingaleIntegration §2.5, target 4), and a
predictable càdlàg process does not jump at totally inaccessible times (GeneralTheoryOfProcesses
§4.8, target 6). This is the continuous square decomposition `M²−M₀²−⟨M⟩` used by S4.

Own the counting-process/Stieltjes dictionary at time `ℝ≥0`, the case of
GeneralTheoryOfProcesses §3.3 and §4.6, on a usual basis. Let N be an adapted
process whose paths are ℕ-valued, nondecreasing and right-continuous with `N₀=0` and jumps
of size one, with `E[N_t]<∞` for every t. It is a class-DL submartingale, since `0≤N_τ≤N_T`
for stopping times τ≤T. Its compensator A is predictable, increasing and càdlàg with `A₀=0`,
and N−A is a martingale (Protter, Chapter III). Turn each path of N and of A
into its locally finite Stieltjes measure `ν_N(ω)`, `ν_A(ω)` on `ℝ≥0`, with
`ν_A((s,t])=A_t−A_s` and zero mass at 0 (§0.0). The map `ω↦ν_A(ω)` is measurable for the
evaluation σ-algebra on measures (GeneralTheoryOfProcesses §3.3, target 1, and §4.3, target 4),
and the dual predictable projection identity `E∫H dν_N=E∫H dν_A` holds for every nonnegative
predictable H (GeneralTheoryOfProcesses §4.6, target 8). Conversely, a predictable
increasing càdlàg A' with `A'₀=0` satisfying this identity for every nonnegative predictable
H makes N−A' a martingale and is indistinguishable from A: two predictable increasing processes
with the same Doléans measure are indistinguishable (GeneralTheoryOfProcesses §4.6, target 8). For
S0.6's regularized rate-α Poisson process A_t=αt: the deterministic process is predictable
and S2.1 makes `N_t−αt` a martingale.

On a usual basis prove the continuous-filtration characterization: every stopping
time is predictable up to the stated a.s. qualification iff every real càdlàg
local martingale has a continuous indistinguishable version. The jump interfaces are those of
GeneralTheoryOfProcesses at time `ℝ≥0`: the jump set of a càdlàg adapted process is the disjoint
union of the graphs of countably many stopping times, each accessible or totally inaccessible, and
is covered by the graphs of countably many predictable times and totally inaccessible times
(GeneralTheoryOfProcesses §§1.10–1.11); compensators exist for processes of locally integrable
variation (GeneralTheoryOfProcesses §4.6) and have the jumps of GeneralTheoryOfProcesses §4.8; and
the jump of a local martingale at a predictable time τ, when it is integrable, has conditional
mean 0 given `F_(τ−)`, and a predictable càdlàg martingale has no jumps
(GeneralTheoryOfProcesses §4.5). In the
all-stopping-times-predictable direction, the optional σ-algebra, generated by the intervals
`[τ,∞)` of stopping times (GeneralTheoryOfProcesses §1.4), is contained in the predictable one, so after localization an
adapted càdlàg local martingale is predictable and has no jumps. In the converse direction, for
a stopping time T the compensator A of the single jump `1_[T,∞)` exists and `1_[T,∞)−A` is a
local martingale, hence without jumps; the graph of T then agrees, up to an evanescent set, with
the predictable set `{ΔA=1} ∪ ({0}×{T=0})` (the jump at time 0 is 0 by convention, so the part
of the graph at 0 is added separately), and T is predictable by the graph criterion of
GeneralTheoryOfProcesses §1.3, with an announcing sequence by §0.5.

*Needs:* §0.0, §0.5, §0.6, §2.1, §2.2; GeneralTheoryOfProcesses §§1.3–1.4, §§1.10–1.11,
§§3.1–3.4, §4.3, §4.5, §4.6, §4.8; SemimartingaleIntegration §2.2, §2.5.

### Examples

For B, the martingale B²−t starts at 0 and has expectation 0; B² alone has expectation t. For a rate-2 Poisson count, N₃−6 has expectation 0 and variance 6.

### Dependencies

*Needs:* §0.3, §0.6, Layer 1; Mathlib discrete martingales, conditional expectations and sampling.

## Layer 3: Stochastic integration and finite variation

### 3.1 predictable measures

For the Brownian time measure, prove that the predictable sigma algebra `F.predictable`
is contained in the ambient product sigma algebra: its generators `{0}×A` for `A∈F_0` and
`(t,∞)×A` for `A∈F_t` are product-measurable. Define the predictable measure on the
horizon T by trimming `(timeMeasure T).prod P` along that inclusion;
its predictable L² space is the native real `Lp` space with exponent 2
(Karatzas–Shreve, §3.2, for the measure on `[0,∞)×Ω` induced by the bracket of a
square-integrable martingale and its L² space of integrands; for Brownian `M` that measure
is Lebesgue measure times `P`).

**API.**

- Predictable rectangle mass is `(t−s)P(A)` for 0≤s≤t≤T and A∈F_s.
- The time-zero slice has mass zero; restricting to a smaller horizon agrees with its trim.
- Predictable L² classes are unchanged by equality almost everywhere for this measure.

The predictable measures of increasing processes and of square-integrable martingales are the
case `ι = ℝ≥0` of GeneralTheoryOfProcesses §3.3 and SemimartingaleIntegration §2.2. On a usual
basis, the nonnegative predictable measure λ_Z of a càdlàg class-DL submartingale Z is the
Doléans measure `doleansMeasureOfMono P A_Z` (GeneralTheoryOfProcesses §3.3) of its compensator
A_Z (§2.5). It gives zero mass to time 0, has rectangle values
`λ_Z((s,t]×A)=E[1_A(Z_t−Z_s)]=E∫1_A dA_Z` for A∈F_s (GeneralTheoryOfProcesses §3.3, target 3), is
finite on finite horizons, and is determined by these values. For a right-continuous
nonnegative submartingale, the finite-horizon class-D bound is GeneralTheoryOfProcesses §2.7
(target 2). For a càdlàg L² martingale M, the Doléans measure μ_M is
`predQuadVariationMeasure M` (SemimartingaleIntegration §2.2), so that `μ_M(A)=E∫1_A d⟨M⟩`
(Karatzas–Shreve, §3.2, where this identity is the definition of `μ_M`; Protter, Chapter III,
for the Doob–Meyer decomposition and the compensator that `λ_Z` and `⟨M⟩` encode). Prove its
rectangle value `μ_M((s,t]×A)=E[1_A(M_t−M_s)²]`, A∈ℱ_s, its finiteness on finite horizons and
its uniqueness from these values. Its Brownian specialization on [0,T] is the trim of
`(timeMeasure T).prod P` to `F.predictable`: there ⟨B⟩_t=t, and Tau Ceti's
`Filtration.predictableMeasure` is the trim of the Doléans measure of t↦min t T
(GeneralTheoryOfProcesses §4.6, target 11). The compensated rate-α Poisson specialization is α
times that trim, since `(N_t−αt)²−αt` is a martingale (S2.1).

*Needs:* §2.1, §2.5; GeneralTheoryOfProcesses §2.7, §3.3, §4.6; SemimartingaleIntegration §2.2;
Mathlib `Measure.trim`, `Measure.prod`, `MeasureTheory.Lp`.

**Checks.**

- At T=0 the measure is zero and every L² class is the zero class.
- For P(Ω)=1 and T=2, the constant-one squared norm is 2, not 1.
- For A∈F₁ of probability 1/2, the rectangle (1,3]×A has mass 1 at horizon 3;
  using its right endpoint in place of its length would give 3/2.

### 3.2 simple-process completion

Construct the Brownian integral directly on an arbitrary
   filtration relative to which B is Brownian, independently of S2.5. Use finite-horizon
   dt×P restricted to the predictable sigma algebra, elementary predictable integrands and
   `E[(ξ(B_t−B_s))²]=E[ξ²](t−s)` for ξ∈L²(F_s) to prove orthogonality and the isometry.
   Complete and localize this construction with the stated representative and measurability
   adapters. The elementary predictable integrands are the simple processes of
   GeneralTheoryOfProcesses §1.12 with real heights (`SimpleProcess ℝ F`), in particular the
   grid processes `SimpleProcess.ofGridSeq s n ξ` of a finite nondecreasing grid `s₀≤s₁≤…≤sₙ` with
   bounded `F_(sᵢ)`-measurable heights `ξᵢ`: the process `Σᵢ ξᵢ1_(sᵢ,sᵢ₊₁]`, with elementary
   integral `(V ● B)_t=Σᵢ ξᵢ(B_(t∧sᵢ₊₁)−B_(t∧sᵢ))`. SemimartingaleIntegration §1.1 (target 8)
   replaces Tau Ceti's `ElementaryIntegrand`, the real grid case, by simple processes and
   restates its Brownian users.

   Define `IsItoIntegral F P B H I` to require `IsStronglyPredictable F H`, that I has
   almost surely continuous paths and that for every t some grid processes
   `Kₙ = SimpleProcess.ofGridSeq sₙ mₙ ξₙ` (GeneralTheoryOfProcesses §1.12) satisfy
   `∫_(0,t] |Kₙ−H|² ds → 0` in probability, the energy being a lower Lebesgue integral, while
   their elementary integrals `(Kₙ ● B)_t` converge in probability to `I_t`. Approximation by
   arbitrary real simple processes gives the same predicate (SemimartingaleIntegration §1.1,
   target 8, restates Tau Ceti's
   `TauCeti.Probability.isItoIntegral_iff_exists_elementaryIntegrand_approx` for simple
   processes).
   - For a filtered Brownian B and H locally Brownian-integrable, prove
     `exists_isItoIntegral`: some strongly progressive I with `IsItoIntegral F P B H I` is a
     native local martingale, `Locally (fun Y => Martingale Y F P) F I P` (§2.4)
     (Karatzas–Shreve, Brownian Motion and Stochastic Calculus, §3.2.D).
   - For a filtered Brownian B, prove `isItoIntegral_unique`: two Itô integrals of the same H
     are indistinguishable. Route: for elementary L, `P(|∫L dB|_t ≥ ε) ≤ δ/ε² + P(∫₀ᵗL² ≥ δ)`,
     applied to the difference of two approximating sequences, then a.s. continuity on a
     countable dense set of times.
   - For H Brownian-integrable (predictable and L² on every finite horizon), prove
     `itoIntegral_isometry`: a strongly progressive Itô integral I of H is a martingale and
     `E[I_t²]=E∫_(0,t] H² ds` for every t. For H only locally Brownian-integrable, prove
     `itoIntegral_localMartingale`: a strongly progressive Itô integral is a local martingale.
     Strong progressivity is a hypothesis because the predicate fixes I only up to
     indistinguishability, and an arbitrary version need not be adapted to a raw filtration.

   For vector integrands/noise build the Hilbert–Schmidt
   isometry/cross-isometry and coordinate/isometry transport. The trimmed predictable
   measure and ambient product-measure dictionary is SemimartingaleIntegration §1.2 (target 1)
   for the measure `(timeMeasure T).prod P`; measurability is not an informal extra
   assumption on an L² representative.
   For Brownian integration, S0.2's predictable-representative adapter extends the integral
   to progressively measurable inputs through their dt×P-a.e. classes; prove all finite-
   horizon and local integral identities independent of that choice. In
   particular prove [`itoIntegral_local_congr`](Suggested.lean): for locally Brownian-integrable
   predictable H,K equal dt×P-a.e. on every finite horizon, their integral
   processes are indistinguishable. Use the minima of common finite-horizon
   energy localizers for H,K, apply the L² congruence on each stopped stage,
   and exhaust integer horizons. This pins the representative independence
   required by IsStrongSolution. Apply Brownian Itô
   formulas to the selected predictable Brownian version and transfer to any
   indistinguishable raw version. For S9 equations, use the predictable representative of
   σ(t,X_t), retaining the declared Borel coefficient hypotheses and original initial data.

*Needs:* §0.2, §2.4, Layer 1; GeneralTheoryOfProcesses §1.12; SemimartingaleIntegration §1.1,
§1.2;
Mathlib `MeasureTheory.Lp`, `MeasureTheory.condExp`; Tau Ceti
`TauCeti.Probability.Finance.SimpleStrategy.Basic`.

**Checks.**

- The grid process `SimpleProcess.ofGridSeq` of the empty grid (`n=0`) has process 0 and integral
  0; repeated grid times `s_i=s_{i+1}` contribute the empty interval `(s_i,s_i]` and the
  increment `B_{t∧s_i}−B_{t∧s_i}=0`.
- The one-step grid 1,3 with height 2 has process `2·1_{(1,3]}` and integral
  `2(B_{t∧3}−B_{t∧1})`: at `t=1` the process is 0 and the integral is 0, which a
  closed-interval convention `[1,3]` gets wrong (process 2 at `t=1`), and at `t=5` the
  integral is `2(B_3−B_1)`.
- A right-endpoint convention `ξ_i` measurable at `s_{i+1}` would admit the bounded height
  `ξ=sign(B_3−B_1)` on the grid 1,3, whose "integral" `|B_3−B_1|` has mean `2/√π`, not 0; the
  `F_{s_i}`-measurability of the height is what makes every elementary integral centered.
- A deterministic nonmeasurable indicator H=1_A, where A and its complement have
  inner measure zero in every bounded positive-time interval, is excluded by
  predictability. Without that requirement the lower square errors for both K=0
  and K=1 would be zero, admitting the incompatible integrals 0 and B.
- For measurable H=0 the unit approximant has square error t; for H=1 the zero
  approximant has square error t. At t=1 both errors equal 1, so neither wrong
  constant sequence converges in energy to its proposed integrand.
- At t=0 the horizon measure `timeMeasure 0` is zero and every elementary integral
  vanishes, so `IsItoIntegral` forces `I₀=0` a.s.
- For H=1 the one-step integrand with grid `0≤t` and height 1 has zero energy and
  elementary integral `B_t−B_0=B_t`; with uniqueness this forces `I_t=B_t` a.s., which
  excludes the zero process and every rescaling `cI`, c≠1.
- Isometry at H=1: `E[B_t²]=t` and `((timeMeasure t).prod P)`-integral of 1 is t.
- Non-example: if `∫₀ᵗH²ds=∞` on an event of positive probability, every bounded
  elementary K has infinite energy `∫|K−H|²` there, so no Itô integral exists; a Bochner
  energy would return the junk value 0 and accept K=0.

### 3.3 integral process

On a usual basis, the Doléans measure of B on every finite horizon T is the trim of
`(timeMeasure T).prod P` to `F.predictable` (§3.1). Identify the two integral constructions
by their elementary values and completion: the L² Brownian integral of §3.2 on [0,T] is the
isometric integral `stochasticIntegralL2` of SemimartingaleIntegration §2.3 against the stopped
process `B^T`, since both are continuous linear maps into L² that agree with the elementary
integral on simple processes, which are dense (SemimartingaleIntegration §1.2, target 4). For a
square-integrable martingale M, the density of simple processes in L²(μ_M), the independence of
elementary integrals from their presentation, increment orthogonality, the isometry and its
extension to a continuous linear map are the case `ι = ℝ≥0` of GeneralTheoryOfProcesses §1.12
(target 9) and SemimartingaleIntegration §1.2 and §2.3; for real M and real integrands it is a
real linear isometry `L²(μ_M|[0,T])→L²(P)`.

The integral process against a square-integrable martingale is the case `ι = ℝ≥0` of
SemimartingaleIntegration §2.3 and §5.4. For M∈ℳ² and V∈L²(⟨M⟩), `V·M` is a mean-zero
square-integrable martingale with càdlàg paths, null at 0, linear in V, unchanged when V changes on
a μ_M-null set, unique up to indistinguishability, and it commutes with stopping at
deterministic and optional times (SemimartingaleIntegration §2.3, targets 4–5). The multiplier
rule for bounded `ℱ_s`-measurable variables on `(s,∞)` and the restriction/concatenation of
time intervals are the associativity and locality of SemimartingaleIntegration §5.4 (targets 4
and 7), and the jump of the integral is `VΔM` (SemimartingaleIntegration §5.4, target 2), so continuity of the integrator
implies continuity of the integral, not merely separate-time L² limits (Karatzas–Shreve, §3.2.B,
Proposition 3.2.10, for the martingale, continuity, linearity and bracket properties;
Revuz–Yor, Chapter IV, §2, for the stopping and associativity identities). Truncation at t, L²
continuity in t in the continuous case and Doob's uniform approximation follow with Doob's L²
inequality (SemimartingaleIntegration §2.1, target 3). At time `ℝ≥0`, select the strongly
progressive continuous or càdlàg version of the integral.
   Identify the deterministic-integrand Gaussian map of S1.3 with this integral by the
   common elementary-integrand formula and L² continuity.
   For `Y=∫X dM` the measure identity `μ_Y(A)=∫_A X²dμ_M` on every
   predictable set is the measure form of the bracket identity
   `⟨∫X dM⟩=∫X² d⟨M⟩` (Karatzas–Shreve, Proposition 3.2.10): SemimartingaleIntegration §5.2
   (target 3) for bounded X and §8.5 (target 9) for X with `∫X² d⟨M⟩` finite. State the
   finite-horizon L² hypotheses and identify the actual with-density measure.

*Needs:* §1.3, §3.1, §3.2; GeneralTheoryOfProcesses §1.12; SemimartingaleIntegration §1.2,
§2.1, §2.3, §5.2, §5.4, §8.5.

### 3.4 localization

Define `BrownianIntegrable F P H` to require strong predictability and membership of
`Function.uncurry H` in L² of each finite-horizon time-product measure.
Define `LocallyBrownianIntegrable F P H` to require strong predictability and finite
pathwise square energy on every finite horizon outside one common null set.

**API.**

- The expected-energy domain maps into the pathwise-energy domain by Tonelli and integer horizons.
- Both domains are stable under addition, scalar multiplication and predictable stopping.
- Product-a.e. equal predictable representatives yield the same integral up to indistinguishability.

Integrands locally square integrable against the bracket, and the integral against local
martingales, are the case `ι = ℝ≥0` of SemimartingaleIntegration Layer 5. On a usual basis, for
an adapted locally square-integrable martingale N with càdlàg paths and a predictable X with
`∫₀ᵗX² d⟨N⟩<∞` almost surely for every t, X∈L(N) and `∫X dN` is a locally square-integrable
martingale (SemimartingaleIntegration §8.5, target 9). The integral is determined by compatible
stopped integrals, independently of the localizers, is local on stochastic intervals, and
satisfies the substitution `∫Z d(∫X dM)=∫ZX dM` with its domain equivalence
(SemimartingaleIntegration §5.4, targets 3, 4 and 7, and §5.5, target 2). Locally bounded
predictable integrands, in particular continuous adapted ones, belong to L(X) for every
semimartingale X (SemimartingaleIntegration §5.3, target 3). Finite-horizon Brownian progressive
integrands with ∫‖H‖²dt<∞ a.s. receive a predictable equivalence class; state rather than erase
that projection step.
   Make the continuous-integrand localizer explicit. Work with the centered
   integrator `M−M₀`, whose integral equals that against M, and stop at n
   and at the first time `|M−M₀|∨|X|≥n`, using everywhere-continuous adapted versions.
   This closed-level hitting time is distinct from the source's strict-level infimum.
   Prove these times increase
   to infinity, the stopped centered martingales are L², and their total
   Doléans mass is at most n². Use native `1_{0<τ_n}` localization and the
   zero mass at time 0 for paths with τ_n=0; do not claim a pointwise bound
   on X₀ when |X₀|>n. Separately prove the source p.101 strict-level construction: for continuous `Y_t=|M_t−M₀|∨|X_t|`, `τ_k=inf{t:Y_t>k}` increases to infinity; after localization, the centered stopped M is L² and `1_[0,τ_k]X` is predictable and bounded by k outside the zero-time section, which has zero Doléans mass for a continuous martingale; hence its `Λ²` class has a bounded representative. Keep this strict-level source construction distinct from the closed-level hitting time above, including the zero-time convention. Prove stopped-integral consistency outside a common
   null set, using continuous versions and rational times, then patch to a
   simultaneous-time process and prove independence of the localizer. No
   L² assumption on an arbitrary initial M₀ is inferred from stopping it.
   Also build the raw-filtration adapters required by the Brownian integral, quadratic
   variation, Itô and strong-solution statements: construct F_t-measurable representatives
   from the adapted L²/Picard approximants, select strongly progressive a.s.-continuous
   versions using S0.2's lagged predictable replacement, without asserting everywhere
   continuity on an incomplete basis, and prove their identities up to
   indistinguishability. Construct actual raw-F stopping localizers, rather than silently
   reuse augmented stopping times. For a predictable Brownian integrand H, put
   `A_t=∫₀ᵗ‖H_s‖²ds` in [0,∞] and `H*_t=H_t1_{A_t<∞}`. Prove A is
   left-continuous and adapted as an extended-valued process, hence {A<∞} is predictable.
   Prove `A*_t=∫₀ᵗ‖H*_s‖²ds` is nondecreasing and continuous in [0,∞], including
   paths where the original energy becomes infinite immediately to the right of a time.
   For n≥1 set `τ_n=inf{t:A*_t≥n}`; prove `{τ_n≤t}={A*_t≥n}∈F_t`,
   τ_n>0 and `A*_(t∧τ_n)≤n`, yielding stopped L² bounds. On a fixed finite
   horizon with A_T<∞ a.s., H*=H there outside a single null set and τ_n∧T→T a.s.
   If A_T<∞ a.s. for every finite T, prove τ_n→∞ a.s. Export compatibility
   with the usual augmentation. The continuous-local-martingale and strong-solution adapters
   must likewise export raw adaptation and native localizing sequences; a construction on
   the completed space alone is insufficient.

   **Identification with the semimartingale integral.** On a usual basis, let B be a filtered
   Brownian motion with continuous paths. It is a continuous martingale, hence a semimartingale
   (SemimartingaleIntegration §3.1), and ⟨B⟩_t=t (§3.1). Prove that for every predictable H
   with `∫₀ᵗH_s²ds<∞` almost surely for every t (`LocallyBrownianIntegrable F P H`), H belongs to
   L(B) for the scalar multiplication and every Itô integral I with `IsItoIntegral F P B H I` is
   indistinguishable from `H ●[F, P] B` (`semimartIntegral`, SemimartingaleIntegration §5.3).
   Route: both integrals are continuous extensions of the elementary integral. For bounded
   predictable H, the Itô integral agrees with `H ● B` on simple processes, is linear, and
   satisfies dominated convergence uniformly on compacts in probability, by the Itô isometry
   and Doob's L² inequality, as the integral of SemimartingaleIntegration §4.3 does
   (SemimartingaleIntegration §4.5, target 3); so the property "the Itô integral of H is indistinguishable from
   `H ●[F, P] B`" holds for simple processes and passes to sums and to dominated limits, and the
   monotone class principle of SemimartingaleIntegration §4.3 (target 10), as in the uniqueness
   theorem of SemimartingaleIntegration §4.6, gives it for every bounded predictable H (that
   integral is `semimartIntegral` on locally bounded integrands, SemimartingaleIntegration §5.3,
   target 3). For general H, the energy
   localizer τ_n above gives `∫₀^(τ_n)H²ds≤n`, so H is in the decomposition class of B and
   belongs to L(B) by Mémin's theorem (SemimartingaleIntegration §5.5, target 1). The integrals
   of the truncations `H1_{|H|≤k}` converge to `H ●[F, P] B` in the Émery topology
   (SemimartingaleIntegration §5.3, target 2), hence uniformly on compacts in probability
   (SemimartingaleIntegration §5.1, target 2), and they converge in the same sense to the Itô integral of H, by the Itô
   isometry on each stopped stage `[0,τ_n]` and Doob's L² inequality; limits uniformly on
   compacts in probability are unique up to indistinguishability (SemimartingaleIntegration
   §4.5, target 1). With §3.3,
   which identifies the L² Brownian integral with the isometric integral of
   SemimartingaleIntegration §2.3, the Brownian Itô calculus of this roadmap is the
   semimartingale calculus of SemimartingaleIntegration for the integrator B.

*Needs:* §2.4, §3.1, §3.2, §3.3; GeneralTheoryOfProcesses §2.5, §2.6; SemimartingaleIntegration
§2.1, §3.1, §§4.3–4.6, §§5.1–5.5, §8.5.

**Checks.**

- H=2 has expected and pathwise energy 4T, hence belongs to both domains.
- H(t)=1/sqrt(t) for t>0 has infinite energy on (0,1]; it belongs to neither domain.
- For an independent F₀ Cauchy variable Z, H(t)=Z has finite pathwise energy TZ²,
  but infinite expected energy at T=1; locality does not mean global L².

### 3.5 finite variation and Fubini

The pathwise Stieltjes integral against adapted càdlàg processes of finite variation, with
the measurability of their random Stieltjes measures and of the integral process, is the case
`ι = ℝ≥0` of GeneralTheoryOfProcesses §4.2 and §4.3 (targets 3–4), on the path measures of
§0.0. Include the source's explicit Poisson finite-variation calculation: for S0.6's
   regularized rate-α Poisson process N with jump times τ_k, `M_t=N_t−αt` and continuous
   adapted X, prove for every ω and every finite horizon that
   `∫_(0,t]X_s dM_s = Σ_{k≥0: 0<τ_k≤t}X_{τ_k} − α∫₀ᵗX_sds`,
   with S0.6's zero-based enumeration; equivalently index the jump times by j=k+1 and sum
   over j≥1. Every path has finitely many jumps on a bounded horizon and τ₀>0, so the sum is
   finite, never evaluates X at `τ_k=∞`, and the open left endpoint matches S0.0's convention
   ν_g({0})=0. For another version of N the identity holds only where that version agrees with
   the regularized one at every time; no claim is made for an arbitrary version. Derive it
   from the Stieltjes integral against the counting measure and the Lebesgue integral of the
   compensator αt. First analyze truncated dyadic left-point sums:
   on each finite horizon T, let π_n be the dyadic mesh with T adjoined and
   include the terminal partial interval for each t≤T. For a continuous path X and BV
   path M, bound the error between `Σ_i X_(t_i)(M_(t_(i+1)∧t)−M_(t_i∧t))` (using only
   indices with t_i<t) and `∫_(0,t]X_s dM_s` by
   `Var_[0,T](M)·ω_X(mesh π_n)`. Uniform continuity makes this tend to zero uniformly
   for t≤T. Include jump endpoints and the no-zero-atom convention; continuity of X
   identifies the limiting jump contribution with `X_(τ_k)`.
   Separately retain the literal physical-p178 sum
   `S_n(t)=Σ_{k=0}^{⌊2ⁿt⌋}X_(k/2ⁿ)(M_((k+1)/2ⁿ)−M_(k/2ⁿ))`,
   whose final interval overshoots t even when t is a mesh point. For each
   fixed t≤T put `k_n=⌊2ⁿt⌋`; its difference from the sum truncated at t is
   `X_(k_n/2ⁿ)(M_((k_n+1)/2ⁿ)−M_t)`. For continuous X and right-continuous
   M of bounded variation on `[0,T+1]`, prove this remainder tends to zero
   at each fixed t by right continuity, giving the source's pointwise limit.
   Uniform convergence for t≤T is asserted for the truncated sums only;
   give a one-jump M and X≡1 counterexample to uniform convergence of the
   overshooting sums. Keep S0.6's filtration-relative Poisson hypotheses explicit rather than
   treating this identity as a consequence of the generic stochastic-integral API alone. For càdlàg BV paths F,G, specialize the native
   left-/right-limit product rule
   and obtain `F_tG_t−F₀G₀=∫F₋dG+∫G₋dF+Σ_(0<s≤t)ΔF_sΔG_s` when using
   left-limit integrands in both integrals. Equality with stochastic integrals when both
   are defined is SemimartingaleIntegration §5.4 (target 1): for an adapted process of
   finite variation and a predictable integrand integrable for its Stieltjes measures, the
   integral on L(X) is the pathwise Stieltjes integral (SemimartingaleIntegration §1.1, target 7,
   for simple processes).
   Continuous finite-variation local martingales are constant (GeneralTheoryOfProcesses §4.2,
   target 14, and §4.6, target 10). Prove stochastic Fubini on finite parameter/time spaces
   under explicit square-integrability (and its localized form) (Protter, Chapter IV, §6,
   Theorems 64–65), for the integral `semimartIntegral` of SemimartingaleIntegration §5.3
   against real semimartingales, including matrix deterministic
   kernels used by linear SDEs. This is a connecting theorem beyond ordinary Bochner Fubini.

*Needs:* §0.0, §0.6, §2.1, §3.3, §3.4; GeneralTheoryOfProcesses §§4.1–4.3, §4.6;
SemimartingaleIntegration §1.1, §5.3, §5.4.

### Examples

H=2 gives integral 2B and energy 4T. For T=3 the isometry gives 12 on both sides. The empty elementary grid and a repeated grid point both contribute 0.

### Dependencies

Each section of this layer states its needs. The direct Brownian integral of §3.2 uses
Layers 0–1, simple processes, elementary conditional orthogonality and native Lp completion,
and not the Doob–Meyer decomposition.

## Layer 4: Quadratic variation, covariation and semimartingales

### 4.1 continuous brackets

Define `IsQuadraticVariation F P M A` to mean that A is
   strongly progressive, almost surely continuous, nondecreasing and zero at time 0, and that
   `M²−M₀²−A` is a native local martingale.
   - For an almost surely continuous native local martingale M on a raw filtration, prove
     `exists_isQuadraticVariation` (some A satisfies the predicate) and
     `isQuadraticVariation_unique` (two such A are indistinguishable: their difference is a
     continuous local martingale of finite variation starting at 0) (Revuz–Yor, Continuous
     Martingales and Brownian Motion, Ch. IV, Thm 1.8).
   - For a filtered Brownian B, prove `brownian_quadraticVariation`:
     `IsQuadraticVariation F P B (fun t _ => t)`, since `B_t²−t` is a martingale.

   The quadratic variation of a continuous local martingale is the case `ι = ℝ≥0` of
   SemimartingaleIntegration Layer 8. On the usual augmentation, a continuous local martingale
   M is a semimartingale (SemimartingaleIntegration §3.1), and `[M]=M²−M₀²−2∫M dM` is its
   quadratic variation `semimartQuadVariation` (SemimartingaleIntegration §8.2): adapted,
   nondecreasing, null at 0, the limit in probability of squared-increment sums along refining
   partitions, and continuous because `Δ[M]=(ΔM)²=0` (SemimartingaleIntegration §8.2, targets
   1–3). The process `M²−M₀²−[M]=2∫M dM` is a local martingale (SemimartingaleIntegration §5.6,
   target 3), `[M]=⟨M⟩` (SemimartingaleIntegration §8.3, target 9, with continuous martingale
   part M−M₀), `E[M]_t=E[(M_t−M₀)²]` when M is square integrable (SemimartingaleIntegration §8.3,
   target 5), and stopping and version invariance are SemimartingaleIntegration §8.2 (target 9). Uniqueness: two continuous increasing A with `M²−M₀²−A` a local martingale
   differ by a continuous local martingale of finite variation null at 0, which vanishes
   (GeneralTheoryOfProcesses §4.2, target 14). A continuous L² martingale's square
   decomposition has an integrable increasing term and a genuine martingale term. Select the
   strongly progressive raw representative from the raw adapted partition approximants and
   transport conditional identities back across completion.

   For QV and integrals choose F-strongly-progressive, a.s.-continuous representatives,
   using S0.2's lagged predictable version after the adapted representative is constructed.
   Progressive measurability ensures literal adaptation even when stopping at a raw
   continuous-range time. For a native local M that is not literally adapted, retain its
   original localizers σ_n: `1_{σ_n>0}(M²−M₀²−[M])^σ_n` is adapted from the native
   stopped M and the progressive QV. Apply descent or the stopped-version adapter to these
   adapted stages through a direct bounded-localizer route. Apply the raw bounded-localizer
   theorem to M first, producing actual raw stops ρ_n whose native stages Zⁿ are
   bounded martingales. Construct their square identities using the usual-basis theorem
   above for bounded martingales, and prove the localization identity
   [Zⁿ]=1_(ρ_n>0)[M]^(ρ_n).
   Thus the native ρ_n-stage of M²−M₀²−[M] is literally
   (Zⁿ)²−(Zⁿ₀)²−[Zⁿ], an actual martingale. This one sequence proves the raw
   native Locally conclusion directly. The QV localization and restriction identities
   must be established before this use. No right-continuous-filtration Locally-of-Locally
   theorem or stability of bare raw martingales is used. Do not apply raw descent to
   the unlocalized M² process. For a strongly progressive Brownian integral apply the
   stopped-version adapter to its energy-stopped martingale versions. These steps supply
   the raw-F conclusions in S3–S4 without changing the ambient raw sigma-algebra.

*Needs:* Layer 1, Layer 2, Layer 3; GeneralTheoryOfProcesses §2.6, §4.2;
SemimartingaleIntegration §3.1, §5.6, §8.2, §8.3.

**Checks.**

- For M=B the choice `A_t=2t` fails: `B_t²−2t` has drift −t, so it is a strict
  supermartingale and not a local martingale; `A=0` fails because `E[B_t²]=t≠0`.
- For a process constant in time, `M_t=M₀`, the predicate holds with A=0.
- Scope: for the compensated Poisson process `N_t−t` the choice `A_t=t` satisfies the
  predicate (`(N_t−t)²−t` is a martingale since `Var N_t=t`), yet the optional bracket is
  `[N−t]=N`; the predicate identifies `[M]` only for continuous M, and S4.4 keeps the
  jump brackets separate.

### 4.2 partition limits

Deterministic vanishing-mesh sums of squared increments converge
   in probability to `[M]`; bounded continuous M gives L², L² martingales L¹. Along the
   refining partitions of SemimartingaleIntegration §8.2 (targets 2 and 6) this holds for every
   semimartingale; for continuous M prove it along every deterministic vanishing-mesh sequence. Prove uniform
   on compact time convergence in probability and weighted sums for bounded continuous adapted
   integrands, with localized extension. For standard Brownian motion on [0,T],
   prove `E[(Q_π−T)²]=2Σ_i(Δt_i)²≤2T·mesh(π)` for every deterministic
   finite partition π, specializing to `2T²/n` for n equal intervals. Prove
   dyadic almost-sure convergence and the source's nested finite-partition almost-sure
   theorem by a proved reverse-martingale/conditional Gaussian argument. Do not infer that
   stronger assertion solely from an L² estimate without its extra argument.
   For the source p.235 right-endpoint weighted sums, keep the anticipative endpoint distinct from the adapted left endpoint. For a deterministic partition and continuous B, prove
   `|Σ_j B_(t_(j+1))(ΔB_j)^2−Σ_j B_(t_j)(ΔB_j)^2| ≤ max_j|ΔB_j| Σ_j(ΔB_j)^2`; continuity makes the maximum tend to zero and quadratic-variation convergence makes the second factor tight. Apply the left-endpoint quadratic-variation theorem only after this estimate; consume the result in S3.5.
   Each sequence consists of finite partitions spanning [0,T], including endpoints 0,T,
   with mesh tending to zero. For each fixed deterministic nested sequence, insert one point per step
   and write its quadratic sums as Q_n. On the canonical Brownian path law,
   use reflection after the inserted deterministic time to prove
   `E[Q_n|G_{n+1}]=Q_{n+1}`, where `G_n=σ(Q_n,Q_{n+1},…)`. Future sums
   are reflection invariant and the cross term changes sign. Tower then
   gives `Q_n=E[Q₀|G_n]`; consume Tau Ceti's decreasing-field conditional
   convergence theorem and identify its a.s. limit using the L² variance
   estimate. Transfer by the Brownian path law and recover the original
   sequence as a subsequence. No summability of the original meshes is
   required. The exceptional null set may depend on the sequence; there is
   no simultaneous assertion over all partition sequences. See
   [Lalley, Theorem 7](https://galton.uchicago.edu/~lalley/Courses/383/BrownianMotion.pdf).
   Also prove the following polynomial partition estimates for standard real
   Brownian B with B₀=0. For 0≤s≤t,
   `E[(B_t²−B_s²)²]=4s(t−s)+3(t−s)²`. For a deterministic finite partition
   0=t₀<⋯<t_n=T, write d_i=t_(i+1)−t_i, Δ_i=B_(t_(i+1))−B_(t_i),
   δ=mesh(π), `C_π=Σ_iΔ_i³` and `R_π=Σ_iB_(t_i)Δ_i²`. Establish
   `E C_π²=15Σ_i d_i³≤15Tδ²` and
   `E[(R_π−∫₀ᵀB_s ds)²]≤5T²δ`. Prove these directly from independent
   Gaussian moments: the centered square error has second moment
   `2Σ_i t_i d_i²`, and the ordinary Riemann error
   `Σ_iB_(t_i)d_i−∫₀ᵀB_s ds` has second moment `(1/3)Σ_i d_i³`.
   Keep the off-diagonal terms in R_π: for i<j their expectation is
   `E[B_(t_i)B_(t_j)Δ_i²Δ_j²]=t_i d_i d_j`; the partition 0,1,2,3 gives
   E R_π²=11, whereas the diagonal contribution alone is 9.
   Use `B_T³/3=Σ_iB_(t_i)²Δ_i+R_π+C_π/3` and S3's isometry to obtain
   `B_T³=3∫₀ᵀB_s²dB_s+3∫₀ᵀB_s ds`. The step-integrand squared L² error is
   `Σ_i(2t_i d_i²+d_i³)≤3T²δ`. This gives L² convergence along every
   deterministic vanishing-mesh sequence and a.s. convergence along the dyadic
   sequence by summable second-moment errors. This polynomial example precedes
   and does not use S5's general Itô theorem. Treat T=0 by empty sums and zero
   integrals; strict finite partitions above are used for T>0.

### 4.3 mutual variation

The mutual variation `[M,N]` is SemimartingaleIntegration §8.2's covariation
`semimartCovariation`. For continuous local martingales and continuous semimartingales at time
`ℝ≥0`, its polarization, symmetry and bilinearity, partition sums, finite variation, the
Kunita–Watanabe inequality and the stochastic product decomposition
`MN=M₀N₀+∫M dN+∫N dM+[M,N]` are SemimartingaleIntegration §8.2 (targets 1 and 4–7), and
`[∫H dM,∫K dN]=∫HK d[M,N]` with its vector and matrix versions is SemimartingaleIntegration §8.5
(targets 4–5 and 7–8). Adding a continuous process of finite variation does not change the
bracket (SemimartingaleIntegration §8.3, target 1).
Semimartingales, their decompositions, congruence and localization are SemimartingaleIntegration
§3.1, rather than local-martingale QV notation on an undefined larger class. A continuous
semimartingale X has a unique decomposition `X=X₀+M+A` with M a continuous local martingale and
A a continuous adapted process of finite variation, `M₀=A₀=0`: uniqueness because a continuous
local martingale of finite variation null at 0 vanishes (GeneralTheoryOfProcesses §4.2, target
14); existence from the canonical decomposition of X, which is special
(SemimartingaleIntegration §3.2, targets 3 and 5), whose predictable part has no jumps where X
has none (GeneralTheoryOfProcesses §4.8).
   
   Prove `continuous_bdg`, the Burkholder–Davis–Gundy inequalities stated below
   (Baudoin, Lecture 24, the unnumbered theorem headed Burkholder–Davis–Gundy
   inequalities; Revuz–Yor, Chapter IV, §4). For each p>0 choose constants
   0<c_p≤C_p<∞, depending only on p, such that every continuous real local
   martingale M with M₀=0 a.s. and stopping time τ satisfy, in extended nonnegative expectations,
   the following bounds. On a raw basis choose the progressive a.s.-continuous
   representative M̃ from S2.4/S0.2 and the progressive QV representative.
   Define U_T as the supremum of |M̃_(q∧τ)| over nonnegative rational q≤T,
   adjoining T itself, and V_T=√([M]_(T∧τ)). Prove these are measurable and
   agree a.s. with the full stopped-path suprema/brackets. Set U=sup_n U_n
   and V=sup_n V_n for the infinite horizon; all BDG, good-λ and layer-cake
   expressions below use these measurable representatives:
   `c_p E([M]_τ^(p/2)) ≤ E(sup_(s≤τ)|M_s|^p) ≤ C_p E([M]_τ^(p/2))`.
   For τ=∞ define both quantities by increasing finite-horizon suprema. Prove stopping,
   localization and vector versions; for finite-dimensional Hilbert-space integrals
   `M=∫σ dW`, replace [M] by `∫‖σ‖_HS²dt`. Include both good-λ estimates for
   `U=sup_(s≤τ)|M_s|` and `V=√([M]_τ)`: for each β>1 there are finite K_β and δ_β>0 such that
   `P(U>βλ,V≤δλ)≤K_βδ²P(U>λ)` and
   `P(V>βλ,U≤δλ)≤K_βδ²P(V>λ)` for λ>0 and 0<δ<δ_β.
   Prove the stopping construction first on a usual basis, after S2.4's upward
   adapter for raw inputs; choose progressive representatives of QV and integrals.
   Transport the final moment inequalities back to the raw measure by the common a.e.
   path identities. Construct the good-λ estimates using stopped L² estimates and the square/bracket decomposition,
   then integrate tails and absorb the small coefficient. First stop so that U is bounded
   for the upper estimate and V is bounded for the reverse estimate, making the absorbed
   p-moment finite; remove the stops and finite horizons by monotone convergence.
   This route uses S2/S3 and
   S4's square decomposition, so S5's general Itô theorem is not a prerequisite.
   Export the conjugate-martingale and stochastic-integral maximal bounds used by
   S6 local time/Hardy theory and S9–S10 moment, flow and generator estimates.

*Needs:* §4.1, Layer 2, Layer 3; GeneralTheoryOfProcesses §4.2, §4.8; SemimartingaleIntegration
§3.1, §3.2, §8.2, §8.3, §8.5.

### 4.4 jump compatibility

For càdlàg locally L² martingales at time `ℝ≥0`, the optional quadratic variation `[M]` with
`Δ[M]=(ΔM)²` is SemimartingaleIntegration §8.2 (target 3), the predictable compensator ⟨M⟩ is
SemimartingaleIntegration §2.2, and the mutual brackets are SemimartingaleIntegration §8.2
(target 4) and §2.2 (target 7) (Protter, Chapter II, §6, and Chapter III for the compensator);
`[M]=⟨Mᶜ⟩+Σ(ΔM)²` (SemimartingaleIntegration §8.3, target 9). The integral isometry uses the
predictable bracket (SemimartingaleIntegration §2.3), while the semimartingale product and jump
Itô formulas use the optional quadratic variation (SemimartingaleIntegration §8.2, target 1, and
Layer 9). Give
`[N−αt]=N` and `⟨N−αt⟩=αt` for S0.6's regularized rate-α Poisson process, whose paths have
jumps of size one, up to indistinguishability: `[N−αt]_t=Σ_{s≤t}(ΔN_s)²=N_t`, since N−αt has
finite variation (SemimartingaleIntegration §8.3, target 1), and its compensator is S2.5's
`αt`. Scalar semimartingale integration and the jump corrections of Itô's formula are
SemimartingaleIntegration §5.3 and Layer 9; continuous formulas do not transfer unchanged.

*Needs:* §0.6, §2.5; SemimartingaleIntegration §2.2, §8.2, §8.3.

### Examples

For M=2B, the bracket at t=3 is 12. For compensated rate-2 Poisson counts at t=3, optional bracket is N₃ while predictable bracket is 6; the path with one jump distinguishes 1 from 6.

### Dependencies

*Needs:* Layer 1, Layer 2, Layer 3; SemimartingaleIntegration §3.1, §8.2.

The BDG route uses stopped L² estimates and the square decomposition; the general Itô formula
of Layer 5 is not an input.

## Layer 5: Itô, Stratonovich and exponential calculus

### 5.1 Itô formula

Prove `brownian_ito_C2` for scalar Brownian B and C² f, with a predictable
representative of f′(B) as in Layer 3: `f(B_t)=f(0)+∫f′(B)dB+½∫f″(B)dt`
(Karatzas–Shreve, §3.3). Its representative-level Lean statement assumes f′(B)
is predictable; the general statement uses the adapter and indistinguishable transfer. It is
the case X=B of SemimartingaleIntegration §9.1 at time `ℝ≥0`, through `[B]_t=t` (§4.1) and the
identification of the Itô integral with `semimartIntegral` (§3.4).

Itô's formula for semimartingales is SemimartingaleIntegration Layer 9: for real
semimartingales (SemimartingaleIntegration §9.1), in finite dimension (SemimartingaleIntegration §9.2) and in
Hilbert spaces (SemimartingaleIntegration §9.3), with the jump sum and the tensor quadratic variation. For f of class
C² on all of `ℝ^(m+n)` and the continuous semimartingale `X=(M¹,…,Mᵐ,A¹,…,Aⁿ)`, the case
`ι = ℝ≥0` of SemimartingaleIntegration §9.2 is
`f(X_t)=f(X_0)+Σ_i∫∂_if(X)dX^i+½Σ_{i,j≤m}∫∂_{ij}f(X)d[M^i,M^j]`: the jump sum vanishes, and so
do the brackets with a continuous coordinate of finite variation (SemimartingaleIntegration
§8.3, target 1). The targets below refine it.

For continuous local martingales `M¹,…,Mᵐ` and continuous adapted
   finite-variation processes `A¹,…,Aⁿ`, prove the C²/C¹ change-of-variables formula on an open
   domain, stopped before its boundary. Mixed second derivatives use mutual brackets; include
   time as a finite-variation coordinate. Prove Taylor remainder estimates first for bounded
   C³ derivatives, then localize and approximate C² functions with a controlled mollifier.
   Pass to simultaneous-time equality using continuous versions. Give Fréchet-derivative,
   coordinate and complex real/imaginary formulations and smooth-map naturality.

*Needs:* §0.0, Layer 3, Layer 4; DifferentialGeometry §0.3; SemimartingaleIntegration §8.2,
§8.3, §9.1, §9.2.

### 5.2 semimartingale rules

The product, chain and integration-by-parts identities for semimartingales, and Itô's formula
with jumps, are the case `ι = ℝ≥0` of SemimartingaleIntegration §8.2 (target 1, integration by
parts `XY=X₀Y₀+∫X₋dY+∫Y₋dX+[X,Y]`) and Layer 9 (Protter, Chapter II, §6, for
integration by parts and §7 for Itô's formula with jumps); vector stochastic integrals are the
integral on L(X) of SemimartingaleIntegration §5.3 for a bilinear pairing. Apply them to
transformed SDEs. For a real càdlàg semimartingale X and f of class C², state the formula at
time `ℝ≥0` with the continuous part of the bracket:
`f(X_t)=f(X_0)+∫_(0,t]f′(X_{s−})dX_s+½∫_(0,t]f″(X_{s−})d[X]ᶜ_s+Σ_{0<s≤t}(f(X_s)−f(X_{s−})−f′(X_{s−})ΔX_s)`,
where `[X]ᶜ=[X]−Σ(ΔX)²=⟨Xᶜ⟩` (SemimartingaleIntegration §8.3, targets 2 and 9). Derive it from
SemimartingaleIntegration §9.1, whose jump sum carries the second-order term, and prove that this jump series
converges absolutely almost surely on each finite horizon, from `Σ_{s≤t}(ΔX_s)²≤[X]_t` and the
Taylor bound on the compact range of the path after localization, rather than assume it is
finite for infinitely many small jumps.

*Needs:* Layer 4; SemimartingaleIntegration §5.3, §8.2, §8.3, §9.1.

### 5.3 Stratonovich

For continuous semimartingales (SemimartingaleIntegration §3.1) define
   `∫H∘dX=∫H dX+½[H,X]`, with `[H,X]` the covariation of SemimartingaleIntegration §8.2 and
   H itself a continuous semimartingale (Protter, Chapter V,
   §5; Karatzas–Shreve, §3.3). Prove chain/product
   rules, covariance under smooth changes of state and the coefficient drift correction.
   For all continuous semimartingales H,X, prove symmetric-endpoint sums converge in
   probability along deterministic vanishing-mesh partitions to this integral. Prove the
   temporal-midpoint limit separately for X=B and H_t=f(t,B_t), with f∈C^(1,2) locally
   on finite time/state regions, using localization. State these hypotheses on the
   midpoint theorem; arbitrary bounded adapted H alone supplies no such limit. Verify `∫B dB=(B²−t)/2` and
   `∫B∘dB=B²/2` for a centered start.
   Verify the source's Brownian example `∫₀ᵗ e^{B_s}∘dB_s=e^{B_t}−1` for `B₀=0`; in Itô form its drift correction is `½e^{B_s}ds`. Also construct the C¹ state-function extension: for every continuous semimartingale
   X and h:ℝ→ℝ of class C¹, define [h(X),X] as the UCP limit of
   partition cross-increment sums, and prove [h(X),X]=∫h′(X)d[X] from weighted-QV convergence and uniform continuity
   of h′ on localized compact ranges. Define its symmetric integral by
   ∫h(X)∘dX=∫h(X)dX+(1/2)∫h′(X)d[X], without requiring h(X) itself to be
   a semimartingale. Prove convergence of symmetric-endpoint sums and the chain
   rule ∫h(X)∘dX=H(X_t)−H(X₀) for H′=h, using the C² Itô formula for H.
   For Brownian X=B also prove temporal-midpoint convergence for every C¹ h
   by localization, Brownian half-increment estimates and smooth approximation.
   The Brownian case is the headline pair `brownian_stratonovich_symmetric_sums` and
   `brownian_stratonovich_midpoint_sums`: for Brownian B, C¹ h with primitive H, and
   deterministic partitions `0=t₀≤…≤t_k=t` with mesh tending to zero, the sums
   `Σ½(h(B_{tᵢ})+h(B_{tᵢ₊₁}))ΔBᵢ` and `Σh(B_{(tᵢ+tᵢ₊₁)/2})ΔBᵢ` converge in probability
   to `H(B_t)−H(B₀)`. The first follows from the Itô sums and the cross term
   `½Σ(h(B_{tᵢ₊₁})−h(B_{tᵢ}))ΔBᵢ=½Σh′(ξᵢ)(ΔBᵢ)²→½∫₀ᵗh′(B_s)ds`, the second from the
   half-increment split `h(B_m)ΔB=h(B_m)(B_{tᵢ₊₁}−B_m)+h(B_m)(B_m−B_{tᵢ})`. For `h(x)=x` the
   symmetric sums telescope to `(B_t²−B₀²)/2` exactly on every grid, and the midpoint sums
   have mean `t/2` plus the Itô sums, so both reach `B_t²/2` while the left-point sums
   reach `(B_t²−t)/2`.
   Include the deterministic-clock test: for 0<p<1, p≠1/2, construct the
   atomless biased-binary law μ_p on [0,1] with zero-digit probability p,
   its continuous distribution function A, and M_t=W_(A(t)). On dyadic grids
   show Σ_j(M_(mid_j)−M_(left_j))ΔM_j→p A(1) in L²: its expectation
   is p A(1) and its variance is at most 2 max_j ΔA_j A(1)→0.
   Hence temporal-midpoint sums for h(x)=x differ from the symmetric integral
   by (p−1/2)A(1). This example pins the Brownian hypotheses on temporal midpoints.

**Checks.**

- `∫₀ᵗB∘dB=B_t²/2` while the Itô integral is `(B_t²−t)/2`: the correction `½[B,B]_t=t/2`
  enters with the sign that makes the ordinary chain rule hold, and the opposite sign would
  give `(B_t²−2t)/2`.
- For H≡1, `∫₀ᵗ1∘dX=X_t−X₀` for every continuous semimartingale X, since `[1,X]=0`.
- If X is continuous of finite variation, then `[H,X]=0` and the Stratonovich and Itô
  integrals coincide; with h(x)=x and X=B the C¹ extension gives `[h(B),B]_t=t`, recovering the
  first Check.

### 5.4 stochastic exponentials

Construct the continuous Doléans exponential
   `exp(M−M₀−½[M])`, its integral equation, positivity, inverse/product identities and stopped
   consistency. It is a local martingale; give true-martingale/L² criteria and the nonnegative
   supermartingale expectation bound. For jump extensions state the product correction and
   positivity condition `ΔM>−1`. Prove Novikov's finite-horizon criterion
   `E exp(½[M]_T)<∞` and Kazamaki at a finite horizon: the exponential submartingale
   `exp((M−M₀)/2)` is of class D on that horizon, then the bounded Brownian-integrand
   corollary. For continuous adapted M and continuous adapted increasing A starting
   at 0, prove both equivalences: M is local with `[M]=A` iff
   `exp(α(M−M₀)−α²A/2)` is local for every real α, and iff the literal source p173
   process `exp(αM−α²A/2)` is local for every real α. Also prove the source p.173 L² implication: when `A=[M]`, if M is an L² martingale, `Z₀^α∈L²`, and `E∫₀ᵗ(Z_s^α)²dA_s<∞` for every finite t, then `Z^α` is an L² martingale, by its stochastic-integral representation and Itô isometry. For the uncentered form,
   localize the F₀-measurable finite exponential initial value; no global integrability
   of that initial value is assumed. No measure change from a local density of expectation less than 1.

### 5.5 Lévy characterization and Brownian versions

The original-process conclusion is `levy_characterization_adapted`;
`exists_predictable_brownian_of_localMartingale` is its selected-version counterpart.
`filteredBrownian_of_brownianLaw_localMartingale` uses the native Brownian law,
literal strong adaptation and locality to deduce future independence.
`exists_predictable_brownian_version` selects a predictable indistinguishable version
of a filtration-relative Brownian motion. These are the four interfaces detailed below.

For the original real process M,
   assume literal `StronglyAdapted F M`, native
   `Locally (fun Y => Martingale Y F P) F M P`, continuity outside one common null set,
   `M₀=0` a.s., and `IsQuadraticVariation F P M (fun t _ => t)`.
   Prove `levy_characterization_adapted`, concluding `IsFilteredBrownian F P M`: conditional characteristic functions give
   `E(exp(iα(M_t−M_s))|F_s)=exp(−α²(t−s)/2)` for every s≤t and real α,
   hence centered Gaussian increments independent of F_s (Lévy's characterization:
   Karatzas–Shreve, Theorem 3.3.16; Revuz–Yor, Chapter IV, Theorem 3.6). Independence is a
   conclusion, not an additional premise. Use S2.4's actual raw bounded localizers, the stopped
   exponential identities and bounded conditional convergence. No completeness or right
   continuity of F is imposed. Literal adaptation is separate from native locality.

   For a finite-dimensional vector M, retain strong adaptation and common-null path
   continuity, centered start, coordinate native locality and the full cross-bracket
   identities `[Mⁱ,Mʲ]_t=δ_ij t`. Apply the scalar conditional characteristic-function
   argument to every linear projection to prove the joint conditional Gaussian law,
   independent vector increments and the filtered vector Brownian conclusion (the
   vector statement of Karatzas–Shreve, Theorem 3.3.16).
   Separate scalar Brownian coordinate conclusions do not establish that joint law.

   Prove the filtered Wiener-law corollary for an original **strongly adapted** M:
   if its continuous-path law is Wiener and it is a native local martingale for F,
   transport deterministic-partition QV convergence through the path law and use S4's
   uniqueness to obtain the simultaneous bracket identity, then apply this characterization.
   Do not assume future-increment independence from F. For finite F₀-measurable M₀,
   apply the centered theorem to M−M₀; the conclusion is `M=M₀+B` with B standard
   F-Brownian, and M itself is standard only when M₀=0 a.s.

   Separately, for **bare native locality**, common-null continuous paths, centered start
   and the same bracket (or Wiener-path-law hypotheses), construct a predictable
   F-Brownian version B with `∀ᵐω, ∀t, B_t(ω)=M_t(ω)`. First use S2.4's pointwise
   limit of the native stopped martingales (zero on limit failure) to obtain a literally
   strongly adapted surrogate, then S0.2's lagged predictable version. Prove that it
   retains native locality through the actual stopped-stage/descent adapter and that
   S4's indistinguishability/uniqueness comparison transports QV. Apply the original-
   process theorem to this selected version. The uncentered branch centers at its
   selected finite F₀-measurable initial value, equal to M₀ a.s. This proves the original
   process's Brownian path law without claiming its literal raw adaptation. Preserve
   both interfaces under indistinguishable replacement at exactly these stated scopes.

### Examples

For f(x)=x², Itô gives B_t²=2∫₀ᵗB_s dB_s+t. At T=1, ∫₀¹B_s dB_s has mean 0, whereas ∫₀¹B_s ∘dB_s=B₁²/2 has mean 1/2. For f=3 both derivative terms are 0.

### Dependencies

*Needs:* §0.0, Layer 3, Layer 4; DifferentialGeometry §0.3; SemimartingaleIntegration §3.1, §8.2.

DifferentialGeometry §0.3 supplies the differential and pullback notation of coordinate changes,
and §5.1 supplies Taylor localization and C² approximation.

## Layer 6: Brownian paths, Markov and potential theory

Before the strong-Markov kernel argument, prove the source p.19 Lemma 3.5.2 adapter. For measurable real random variables X₁,X₂ and a measurable event A, assume X₂ is
independent of `σ(A,X₁)`. Define the finite restricted image measure
`ν_A(B)=P(A∩{X₁∈B})` and the law `ν₂=P.map X₂`. For nonnegative measurable f prove
`∫_A f(X₁(ω),X₂(ω))dP(ω)=∫y ∫x f(x,y)dν_A(x)dν₂(y)` by measurable sections and Tonelli.
State the signed version under `∫_A |f(X₁,X₂)|dP<∞`, proving the corresponding product
integrability. The source notation `P_{X₁|A}` denotes this unnormalized restricted measure,
not division by P(A); the formula includes P(A)=0. Preserve the actual joint independence
premise rather than replacing it by pairwise independence. Consume this adapter in the restart/kernel proof below.

### 6.1 restart

The headline `brownian_strongMarkov` gives the restarted
   Brownian law and independence of the full future path from the stopped sigma algebra
   at an almost-surely finite stopping time; Lalley, Theorem 5, p.13 states the natural-filtration case, and the deterministic-increment and decreasing-grid argument below supplies the extension to the declared filtration.
   `brownian_martingaleRepresentation` states the terminal L² form: for T≥0 and an L²
   variable ξ measurable in the natural Brownian filtration at T, find a predictable
   finite-horizon L² integrand H with `ξ=Eξ+∫₀ᵀH dB` almost surely; set H to zero after T.
   The completed-filtration form uses the same a.e. classes (Karatzas–Shreve, §3.4).
    Let B be Brownian relative to the chosen arbitrary filtration,
   with a.s.-continuous adapted paths, B₀=0 a.s., and each increment B_t−B_s
   independent of F_s with centered Gaussian covariance (t−s)id. Select the
   predictable indistinguishable version supplied by S0.2 and use that version,
   denoted B here, in every stopped evaluation, kernel and localizing event below.
   Its progressive measurability gives literal stopped-value measurability. Transfer
   the resulting identities to the original version a.s. by indistinguishability;
   no everywhere-continuous adapted modification on the raw basis is presumed.
   Prove the right-continuous-hull adapter needed by the source's strict optional-time
   convention. For `F⁺_s=⋂_{u>s}F_u`, show that Brownian increments after s are independent of
   F⁺_s and retain their centered Gaussian laws: test against A∈F⁺_s, first use independence of
   `B_t−B_u` from F_u for u↓s, then pass to the limit using path continuity. A time τ satisfying
   `{τ<s}∈F_s` for every s is an F⁺-stopping time; identify its usual F⁺ stopping σ-algebra with
   the source's strict `F_{τ+}` by the two definitions and countable rational approximation.
   Prove restart first for countably-valued stopping times by deterministic-time independent
   increments. Approximate a bounded F⁺-stopping time τ from above by forward dyadic grid times
   `τ_n=2^(−n)(⌊2^nτ⌋+1)` (and τ_n=∞ when τ=∞). Verify directly from `{τ<s}∈F_s` that
   each τ_n is an F-stopping time; the nested dyadic grids make τ_n pointwise
   nonincreasing (not necessarily strictly), while τ_n>τ and τ_n→τ. For bounded
   continuous cylinder functions pass to the limit by path continuity and dominated convergence,
   then extend to bounded Borel future functionals by a monotone class, retaining localization and
   `{τ<∞}` for general times. Since each forward-grid time τ_n satisfies τ_n>τ, also prove
   `F_{τ+}⊆F_{τ_n}`: for A∈F_(τ+),
   `A∩{τ_n≤t}=(A∩{τ<t})∩{τ_n≤t}∈F_t`. The source's claim that the first hit of an arbitrary Borel
   set is a stopping time is not a raw-filtration theorem: prove it through the completed-usual
   debut theorem of S0.4, while retaining the direct arbitrary-filtration result already stated
   for continuous paths and open-domain exit.
   Prove strong Markov for the
   whole shifted Brownian future at stopping times in that filtration, with strict stopping sigma-algebra
   `F_{τ+}` and event `{τ<∞}`. Give the a.s.-finite unconditional restart; for general τ give
   the restricted identity and normalize only on positive-probability events. Establish the
   kernel identity first for nonnegative measurable functions using native `condLExp`
   and the S2.1 tower/pull-out API, and for signed functions using S2.1’s
   sigma-integrable extension. For measurable `g` with
   `E|g(x+B_t)|<∞` at every deterministic start x and time t, construct the measurable
   transition kernels `q(z)=E|g(z+B_t)|` and `h(z)=E[g(z+B_t)]`, and prove `q(B_τ)<∞`
   on `{τ<∞}`. Extend the stopped expression by zero on `{τ=∞}`. Localize
   on `A_n={τ=∞}∪({τ<∞}∩{q(B_τ)≤n})`, which are increasing
   `F_{τ+}`-measurable events exhausting Ω up to a null set. The nonnegative
   kernel identity gives `E[1_{A_n}|g(B_{τ+t})|]≤n` for the zero extension.
   Apply ordinary L¹ conditional expectation there and S2.1’s gluing theorem
   to identify its generalized conditional expectation with
   `1_{τ<∞}h(B_τ)`. Ordinary L¹ conditional expectation of `g(B_{τ+t})` is a separate specialization requiring `E|g(B_{τ+t})|<∞`; fixed-start
   integrability alone does not imply this. Prove the filtration/augmentation adapter to the
   usual natural Brownian basis without replacing the arbitrary-filtration theorem's
   hypotheses. Prove `brownian_natural_augmentation_isRightContinuous`, right continuity of
   the ambient-null augmentation `ambientNullAugmentation (Filtration.natural B hm) P` of the
   raw natural Brownian filtration, and Blumenthal germ zero–one using the
   independent-increment/germ argument (Mörters–Peres, Theorem 2.5, p. 38, for the
   independence of the post-s increments from the hull `F_{s+}`, and Theorem 2.7, p. 38, for
   the germ law; Karatzas–Shreve, §2.7.A): an event of `F_{t+}` is independent of the
   post-t increments, hence differs from an event of `F_t` by an ambient-measurable null
   set. No circular use of strong Markov or usual augmentation.
   After this natural-filtration construction, prove the L² martingale representation
   theorem in that usual natural Brownian filtration, integrand uniqueness in predictable
   time×P L², finite/infinite horizons and the local-martingale version by localization.
   Build density of exponential/cylinder Gaussian functionals as the proof engine. For Brownian
   motion started at zero and a strictly increasing finite grid 0=t₀<t₁<⋯<t_k=T, prove that
   `∏ᵢ H_(nᵢ)(ΔBᵢ/√Δtᵢ)/√(nᵢ!)`, indexed by tuples of nonnegative integers, is an
   orthonormal basis of the grid-generated Gaussian L² space; H_n are the probabilists'
   Hermite polynomials. Consume Completed/OrthogonalL2Bases Part D's built
   `gaussianHermitePiBasis` and generic `piHilbertBasis`/finite product-basis API for the
   tensor-product basis and its orthonormality/completeness. This roadmap owns only the normalized
   Brownian-increment law pullback, the finite-grid sigma-field L² isometry, and dyadic-grid
   density in the completed natural Wiener sigma-algebra; do not rebuild the multidimensional
   Gaussian basis. For each T>0, prove that the
   union of these subspaces over the nested grids tᵢ=iT/2ⁿ is dense in L² of the completed
   natural Wiener σ-algebra at T: continuous-path dyadic evaluations generate the finite-horizon
   Borel σ-algebra, and increasing conditional expectations converge in L². Use the natural
   filtration augmentation comparison already constructed here to identify this completion
   with the usual natural filtration at T. Increasing integer horizons give the whole-path
   density statement for the infinite-horizon representation theorem. For the
   source's finite-history Markov property, define a real-valued process X to be Markov by
   `P(X_{t_{n+1}}∈U | X_{t₁},…,X_{t_n})=P(X_{t_{n+1}}∈U | X_{t_n})` for every finite
   ordered history and Borel U. Prove its equivalent conditional-expectation forms: the same
   identity for every integrable measurable `f(X_{t_{n+1}})`, and, for every integrable variable
   measurable with respect to the future process σ-algebra, conditioning on the full natural past
   equals conditioning on `X_t`. Specify the integrability and natural-filtration hypotheses and
   prove the extensions by indicator/simple-function and monotone-class arguments. To pass from
   the one-step finite-history identity to a variable measurable with respect to several future
   coordinates, induct on the number of future times, applying the tower property at each step;
   only after the finite-cylinder identity is established extend to the full future process
   sigma-algebra by a π/λ or monotone-class argument. This generic Markov-process result is
   distinct from the Brownian strong-Markov theorem.
   For the source's independent-initial-information example, prove explicitly that if A is
   independent of the whole Brownian path σ-algebra, then B is Brownian relative to
   `A∨F^B_t` for every t, by checking each future increment against finite intersections from A
   and the Brownian past and extending by a monotone class. Extra independent initial sigma
   algebras receive the full product/disintegration adapter; representation is not asserted for
   arbitrary filtration enlargements.

**Checks.**

- Standard Brownian motion has the finite-history Markov property, with transition law
  `N(y, t_{n+1}−t_n)` from the current value y.
- The integrated Brownian motion `Y_t=∫₀ᵗB_s ds` does not: it is centered Gaussian with
  `Cov(Y_s,Y_t)=s²(3t−s)/6` for s≤t, and at times 1, 2, 3 the products
  `Cov(Y₁,Y₃)·Var(Y₂)=32/9` and `Cov(Y₁,Y₂)·Cov(Y₂,Y₃)=35/9` differ, whereas a nondegenerate
  centered Gaussian Markov process makes them equal. The pair (B,Y) is Markov.
- Let X₀ be a fair random sign, X₁=0 and X₂=X₀ (times 0, 1, 2). Then
  `P(X₂=1|X₀,X₁)=1_{X₀=1}` while `P(X₂=1|X₁)=1/2`, so X is not Markov; a definition
  conditioning only on the last two times would not see the dependence on X₀.

### 6.2 reflection and one-dimensional exits

The exit headlines `brownian_hitting_laplace` and `brownian_interval_exit` below
state almost-sure finiteness together with the level Laplace transform and integrable
interval-exit mean, respectively (Karatzas–Shreve, §2.8).

Prove `brownian_reflection`:
   for standard real Brownian B, a>0 and t≥0,
   `P(∃s≤t, B_s≥a)=2P(B_t≥a)` (Lalley, equation (32), p.16).
   At t=0 both probabilities are 0; allowing a=0 at t=0 would instead give 1=2.
    Reflection at a level, maximum law,
   hitting/exit probabilities, `brownian_interval_exit` with interval exit mean `K²−x²` inside and0 outside, and hitting
   `brownian_hitting_laplace` with level Laplace transform `exp(−√(2θ)|a−x|)`. The hitting density is
   `|a−x| exp(−(a−x)²/(2t))/√(2πt³)` for x≠a; x=a gives Dirac0. Prove its transform and
   probability normalization analytically. Identify the law directly from the reflection
   CDF `P_x(τ_a≤t)=2P(B_t≥|a−x|)` for t>0 and x≠a, where B is centered Brownian;
   differentiating that CDF gives the displayed density. This identification does not
   require an additional Laplace-transform uniqueness supplier.
   For K>0 and |x|≤K, first sample `B²−t` at `t∧τ`, where τ exits (−K,K).
   Derive `E[t∧τ]=E[B_(t∧τ)²]−x²≤K²−x²`; monotone convergence gives
   integrability of τ, and bounded convergence of the stopped square gives the exact mean.
   At or outside the interval the exit time is zero. Relate open- and closed-interval
   exit times using Brownian immediate boundary crossing, rather than continuity alone.
   For every proper open `A⊊ℝ` and start x, prove the source p.247 finiteness assertion. If x∉A, the exit time is zero; otherwise choose y∉A and use the a.s.-finite one-dimensional level-hitting time of y to bound the first exit from A. Retain the source’s separate compressed two-dimensional recurrence argument as a source proof route, not as a premise of this proof.
   For θ>0, x<a and `α=√(2θ)`, the exponential residual on
   `{τ_a>t}` is bounded by `exp(αa−θt)`, which tends to zero. This supplies the
   limit needed for bounded-time optional sampling. At θ=0 use the previously proved
   a.s.-finite hitting time/probability normalization, or the θ↓0 limit of the positive-
   parameter transform by bounded convergence; the displayed residual bound alone is 1.
   Reflection sends both x and a
   to −x and −a for x>a. The x=a case has τ_a=0. Preserve these starting-point
   conventions when deriving the density and its analytic Laplace transform.
   Also derive the exact truncated Gaussian exponential identity, for t>0 and α∈ℝ,
   `E_x[exp(αB_t−α²t/2)1_(B_t<a)]
     =exp(αx)Φ((a−x−αt)/√t)`, using `Φ(x)=cdf (gaussianReal 0 1) x` from StandardDistributions, with the conventions consumed in S6.2.
   Complete the square with center x+αt and prove the Gaussian-tail limit used in
   the level-hit calculation; this gives the direct Gaussian-integral proof as well.

### 6.3 path growth

Prove `brownian_lil`: outside one null set the
   limsup and liminf of `B_t/sqrt(2t log log t)` at infinity are 1 and −1
   (Karatzas–Shreve, §2.9). The normalization is used only for sufficiently large t;
   the totalized logarithms and division at t=0 or t=1 do not affect these limits.
    Gaussian tail/reflection estimates; consume S1.4’s infinity limit
   `B_t/t→0`. Prove the local law of iterated logarithm with exact two-sided constants and
   normalization: for each fixed deterministic `t`, almost surely the limsup and liminf of
   `(B_{t+h}−B_t)/sqrt(2h log log(1/h))` as `h↓0` are `+1` and `−1`. The exceptional null
   set may depend on `t`; this assertion does not give a simultaneous local LIL at every time,
   and rational-time local LILs cannot be extended to all times by countability. Separately prove
   the global-at-infinity LIL: almost surely the limsup and liminf of
   `B_t/sqrt(2t log log t)` are `+1` and `−1`. For every T>0 prove
   `brownian_exact_uniform_modulus`, Lévy's exact scalar uniform modulus (Mörters–Peres,
   Theorem 1.14, p. 16, stated there on [0,1] in limsup form; Remark 1.18, p. 17, and
   Exercise 1.7, p. 31, give the limit form; Brownian scaling moves [0,1] to [0,T]): a.s., as h↓0,
   `sup_{s,t∈[0,T], |s−t|≤h}|B_t−B_s| / sqrt(2h log(1/h)) → 1`.
   The exceptional event may depend on T. Separately prove
   `brownian_simultaneous_nowhere_differentiable` (Mörters–Peres, Theorem 1.30, p. 21;
   Lalley, Proposition 9, p. 25) by the three-consecutive-dyadic-increments lower-bound
   argument of Paley–Wiener–Zygmund / Dvoretzky–Erdős–Kakutani. For a dyadic mesh h=2^(−n)
   on a finite horizon, independence and the Gaussian small-ball estimate bound
   the probability that three consecutive increments all have absolute value
   at most M h by `C M³ h^{3/2}`. A union bound over O(h^(−1)) positions is
   summable in n. Borel–Cantelli, then countably many integer M and horizons,
   excludes every time admitting a finite derivative: such a derivative would
   force all three increments in an adjacent mesh window to be O(h) at every
   sufficiently fine scale. Handle endpoints with one-sided windows. Uniform
   modulus upper bounds alone do not supply this argument. Also prove fixed-time
   nondifferentiability (Mörters–Peres, Theorem 1.27, p. 20).
   Quadratic variation yields infinite total variation on every nontrivial interval using
   countable rational intervals. Formalize finite Gaussian moments
   and corrected square-increment estimates used by the course's stochastic-integral
   approximations.
   Both path headlines are stated on native `IsBrownianReal`. Check their normalization: replacing B by 2B doubles the
   uniform-modulus limit to 2, whereas a deterministic line has modulus ratio
   tending to 0 and derivative 1. At T=0 the increment supremum is 0, so the
   unit-limit theorem requires T>0. Keep the positive-time simultaneous
   nondifferentiability event and the one-sided endpoint statement distinct
   from the fixed-time local LIL.

### 6.4 spatial behavior

Define `IsBrownianVector P B` for `B : Fin d → ℝ≥0 → Ω → ℝ`: every coordinate satisfies native
`IsBrownianReal`, and the coordinate paths are independent as random variables valued in
`ℝ≥0 → ℝ` (`iIndepFun`). A standard Brownian motion in a d-dimensional real inner-product space
is one whose coordinates in an orthonormal basis satisfy it; S5.5's vector Lévy
characterization adds the filtration.

**API.**

- For d=1 the predicate is equivalent to `IsBrownianReal` of the single coordinate.
- Every subfamily of coordinates satisfies the predicate in the smaller dimension.
- An orthogonal matrix applied to the coordinates preserves the predicate: the new coordinates
  are jointly Gaussian processes with covariance `min(s,t)·δᵢⱼ`, hence independent Brownian
  motions.
- Each vector increment `B_t−B_s`, s≤t, is centered Gaussian with covariance `(t−s)·Id` and
  is independent of the coordinate paths up to time s.

**Checks.**

- With d=2 and both coordinates equal to one scalar Brownian motion W, each coordinate is
  Brownian but the coordinates have covariance `min(s,t)≠0`, so the predicate fails; this
  diagonal process reaches the point (1,1) almost surely, because W hits 1, so point polarity
  fails for a definition without the independence clause.
- For d=2 the coordinates `(B₀+B₁)/√2` and `(B₀−B₁)/√2` again satisfy the predicate: their
  cross-covariance is `(min(s,t)−min(s,t))/2=0` and the pair is jointly Gaussian.
- For d=0 the predicate holds vacuously, and for d=1 a point a≠x is hit at a positive time
  with probability 1 by one-dimensional recurrence; polarity needs d≥2.

Prove `brownian_point_polar`: for d≥2, every deterministic start x∈ℝ^d and every fixed target
a, `P(∃t>0, x+B_t=a)=0`, including a=x (Mörters–Peres, Corollary 2.26, p. 47, stated for
times in (0,1]; Brownian scaling covers every bounded horizon). An initial hit at t=0 is kept
separate: with t≥0 allowed and a=x the event has probability 1.

Prove the harmonic radial annulus exit probabilities (logarithmic in
   dimension 2, powers in higher dimensions; Mörters–Peres, Theorem 3.18, p. 72),
   neighborhood recurrence in dimensions 1 and 2 and transience in dimensions≥3
   (Mörters–Peres, Theorem 3.20, p. 72), and the point polarity above by the following route.
   For x≠a first fix R>‖x−a‖ and send the inner annulus radius ε↓0: the
   planar hit-before-outer-exit bound is `log(R/‖x−a‖)/log(R/ε)→0`,
   and the higher-dimensional power-ratio bound also tends to zero. A point
   hit implies every inner-sphere hit, so it has probability zero before that
   outer exit. Exhaust integer outer radii. For x=a use each deterministic
   time s=1/n: its Gaussian transition law gives B_s≠a almost surely; Markov
   restart and the off-target result exclude hits at or after s. The union
   over n excludes every positive-time hit. Prove bounded-domain exit finiteness
   and spherical harmonic measure. For planar Brownian motion, prove the range is dense almost
   surely by showing every rational disk is hit a.s. (use the annulus hitting probability with
   arbitrary center and send the outer radius to infinity), then intersect over a countable
   basis; do not take an uncountable intersection of probability-one events. For the three-dimensional inverse-radius example at deterministic x≠0, prove
   finiteness for t>0 and `E_x[1/‖B_t‖]→0` as t→∞ directly from its Gaussian
   density. Split at radius R: the near contribution is at most
   `(2πt)^(−3/2)∫_(‖y‖≤R)‖y‖⁻¹dy=O(R²t^(−3/2))`; the far contribution
   is at most 1/R because the Gaussian density has total mass one. First
   let t→∞ for fixed R, then R→∞. This does not depend on the later Bessel
   kernel theorem; S9.4a gives the exact expectation and strict-local-martingale comparison.
   Double points
   occur a.s. in dimensions≤3 and are absent a.s. in dimensions≥4 (Mörters–Peres, Theorem 9.22,
   p. 272, on the time interval [0,1]); build the required Gaussian
   two-path intersection bounds and potential/capacity estimates, their independent-block
   amplification and zero–one step. This dimension threshold does not follow just from
   recurrence.

### 6.5 harmonic measure


   **S6.5.0 exit kernels, ball exit law and Dirichlet comparison.** Construct exit kernels for domains, measurability in the start,
   stopped Markov/disintegration laws, Brownian occupation kernels and spatial null-set zero
   occupation time. For each bounded ball, prove finite exit almost surely and uniqueness of the rotation-invariant probability on its sphere by orthogonal-group averaging. For continuous boundary data, identify the Brownian exit expectation with the ball Dirichlet solution using stopped Itô/Kakutani under explicit regularity and integrability hypotheses. Dirichlet uniqueness identifies the exit law against every continuous test function; Riesz uniqueness gives equality of finite Borel measures. This establishes the center-start uniform exit law and the ball exit representation consumed below.

   For bounded Borel boundary f on a bounded domain D,
   set `u(x)=E_x[f(B_τ_D)]`; prove it measurable and bounded. For each closed ball contained
   in D, strong Markov at its exit gives the sphere mean-value identity for u. Own the
   deterministic implication from a measurable locally bounded all-ball mean-value function
   to a smooth harmonic function, by convolution with radial mollifiers and differentiation.
   This proves harmonicity of u without assuming a general-domain Dirichlet solution. For
   continuous boundary data on bounded regular domains, prove boundary attainment from exit-law
   concentration and uniform continuity, and uniqueness via PDE's maximum principle. Establish
   regularity criteria sufficient for the examples. For bounded domains in ℝⁿ with C² boundary, prove every
   boundary point regular by two distinct arguments. Pin both formulations:
   immediate exit means `P_{x₀}(τ_D^+=0)=1`, with
   `τ_D^+=inf{t>0:B_t∉D}` for a boundary start, while interior exit-law
   concentration means `P_y(‖B_{τ_D}−x₀‖≥δ)→0` as y∈D tends to x₀ for
   every δ>0. For these C² domains prove that both arguments establish both
   formulations and hence the same regularity conclusion. The cylinder estimates
   also apply at y=x₀ and at arbitrarily small horizons, giving immediate exit.
   Conversely, the pathwise proof gives arbitrarily early points strictly outside
   the closed domain; continuity and coupling `B^y=y+B` transfer those excursions
   to all sufficiently nearby starts, while the small-time path supremum keeps
   the exits within δ. Dominated convergence gives interior concentration.
   Use only translations and orthogonal
   rotations to present the local graph, preserving the standard Brownian law. For a quantitative Gaussian/reflection
   cylinder proof, in a boundary chart write the boundary as a tangent graph
   `x_n=φ(x')`, `φ(0)=0`, `Dφ(0)=0`, and `|φ(v)|≤M|v|²`; choose the normal coordinate so
   its positive side is exterior. Given a target neighborhood radius `δ>0` and error `0<ε<1`, choose
   `κ>0` with `P(sup_{0≤u≤1}B^n_u≥κ)>1−ε/2`, and choose `K` large enough that
   `P(max_i sup_{0≤u≤1}|B^i_u|≤K)>1−ε/2` for all n coordinates. Put
   `ℓ=κ√t` and `R=K√t`. Choose `t>0` sufficiently small and then `0<η<ℓ/4` so
   `√n R+η<min(δ, chart radius)` and
   `M(√(n−1)R+η)²<ℓ/2`; when n=1 the tangent term is omitted. For every interior starting
   point y with `‖y−x₀‖<η` of the fixed boundary point x₀ at the chart origin, Brownian scaling gives the two cylinder
   events with joint probability greater than `1−ε`. Before the positive normal coordinate
   reaches `ℓ`, all coordinates remain in the chart; at its hitting time the outward normal
   coordinate exceeds the graph by at least `ℓ−η−ℓ/2>0`. Thus the path exits the domain
   within the target neighborhood with probability at least `1−ε`. On compact C² boundary
   pieces, make the estimates uniform over a finite atlas.

   Separately give the pathwise local-LIL boundary proof: at a fixed boundary point, tangent
   coordinates are `O(√(h log log(1/h)))` in absolute value, while the outward normal has
   positive excursions of that order along arbitrarily small times. The quadratic graph error
   is `O(h log log(1/h))`, so those normal excursions dominate it and force immediate exit.
   This pathwise LIL argument is distinct from, and does not supply, the quantitative
   reflection-probability bounds above.
   Consume the native ball-Poisson API in
   TauCeti.Analysis.PDE.GreenFunction.Ball and PoissonIntegral.Ball:
   ballPoissonKernel_pos_on_sphere, integral_ballPoissonKernel with n≠0,
   harmonicOnNhd_ballPoissonIntegral for integrable surface data,
   tendsto_ballPoissonIntegral for continuous data, and
   exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere.
   Consume the native ball continuous-data Dirichlet theorem in the PDE Poisson/Perron
   program, together with the native ball-Poisson kernel/API. This roadmap owns the
   finite-boundary-measure extension and weak-* recovery
   adapter specified in S6.5.1; neither the continuous-data theorem nor the native integrable-data
   harmonicity theorem asserts that stronger result. Keep the native kernel's `volume.toSphere`
   convention explicit: its mass-one theorem is the area normalization converted in S6.5.1.


   **S6.5.1 finite-boundary-measure extension and weak-* radial recovery.** Work on the unit
   ball in `EuclideanSpace ℝ (Fin d)`, `d≥2`. Distinguish native area measure
   `σ_area=volume.toSphere` from the normalized probability measure used in the following
   Hardy and Brownian-exit formulas. Set
   `c_d=d * volume.real (ball (0 : EuclideanSpace ℝ (Fin d)) 1)`;
   `Measure.toSphere_real_apply_univ` identifies `σ_area(S^(d−1))=c_d>0`. Define
   `σ_prob=ENNReal.ofReal(c_d⁻¹) • σ_area` and the normalized-kernel convention
   `K_prob(x,ζ)=c_d * ballPoissonKernel d x ζ=(1−‖x‖²)/‖x−ζ‖^d`. The native theorem
   `TauCeti.integral_ballPoissonKernel` states `∫ K_area(x,ζ) dσ_area(ζ)=1`, where
   `K_area=ballPoissonKernel`; therefore `∫ K_prob(x,ζ) dσ_prob(ζ)=1` for `‖x‖<1`.
   Export and use the symmetry `K_prob(rζ,η)=K_prob(rη,ζ)` on the unit sphere in both the
   total-variation and Fubini arguments. This is the normalization used by the subsequent
   normalized-sphere Hardy norms and by
   Brownian exit probabilities. For density data `g`, native `ballPoissonIntegral g` agrees
   with `∫ K_area(x,ζ)g(ζ)dσ_area(ζ)` by `ballPoissonIntegral_def`; converting to `σ_prob`
   and `K_prob` gives `∫ K_prob(x,ζ)g(ζ)dσ_prob(ζ)`, with no hidden area factor. Consume
   `harmonicOnNhd_integral_smul_of_contDiffOn` through the existing proof of
   `harmonicOnNhd_ballPoissonIntegral` in `PoissonIntegral/Ball.lean`; its density hypothesis
   is integrability against `volume.toSphere`, with joint `ContDiffOn ℝ 2` kernel regularity off the boundary diagonal, which includes each fixed-boundary interior-variable slice. The generic theorem is in
   `InnerProductSpace/Laplacian/ParametricIntegral.lean`; it requires an integrable weight,
   continuous parameter map, an open off-diagonal domain, `ContDiffOn ℝ 2` for the kernel there,
   and harmonicity of each fixed-boundary-point slice.

   For every finite signed Borel boundary measure `μ_prob` under the normalized convention
   define `P_prob[μ_prob](x)=∫ K_prob(x,ζ)dμ_prob(ζ)` as a finite signed-measure integral,
   defined by the two Jordan-part integrals `∫K_prob dμ⁺−∫K_prob dμ⁻`; positivity and
   boundedness of the kernel on each fixed interior sphere make both terms finite. When an
   integrable density `g` is used, bind the signed vector measure precisely as
   `σ_prob.withDensityᵥ g`; its set integral is `∫_A g dσ_prob` by Mathlib's
   `Measure.withDensityᵥ_apply`, and its variation is the density `‖g‖ₑ` by
   `Measure.variation_withDensityᵥ`. Set `‖μ‖TV=(μ.totalVariation univ).toReal`.
   Prove harmonicity on the open ball, mass preservation for positive measures, and both
   conversions `μ_area=c_d • μ_prob` and `μ_prob=c_d⁻¹ • μ_area` in the real signed-measure carrier. Define
   `P_area[μ_area](x)=∫ K_area(x,ζ)dμ_area(ζ)` and prove the paired function identity.
   Prove the total-variation bounds
   `∫ |P_prob[μ_prob](rζ)|dσ_prob(ζ)≤‖μ_prob‖TV` and
   `∫ |P_area[μ_area](rζ)|dσ_area(ζ)≤‖μ_area‖TV`, and
   `‖μ_area‖TV=c_d‖μ_prob‖TV`. Prove weak-* radial recovery in both normalizations,
   meaning convergence against every continuous boundary test function. For a continuous test
   `φ`, use Fubini and symmetry to rewrite the pairing as the integral against `μ` of
   `P[φ](rη)`. Apply native `tendsto_ballPoissonIntegral` to get pointwise convergence to
   `φ(η)`; positivity and mass one bound the integrand by `‖φ‖∞`. Dominated convergence
   against each finite Jordan part gives the required limit. Establish uniqueness of the finite signed
   boundary measure from its Poisson integral by testing radial recovery against continuous
   functions. For positive `μ`, also retain positivity and preservation of total mass.
   State the conversion whenever translating a p=1 boundary representation. Thus the p=1 measure representation and L¹ density norm use
   `σ_prob`, consistently with the normalized-sphere convention defined above.

   For arbitrary finite signed `μ`, write `μ=μ⁺−μ⁻` and apply native
   `harmonicOnNhd_integral_smul_of_contDiffOn` separately to its finite positive Jordan parts,
   with weight `g≡1`. Its inputs are a compact second-countable parameter space, integrable
   weight, continuous parameter map, open `W⊆E×P`, open `U` with `U×ι(α)⊆W`, joint
   `ContDiffOn ℝ 2` of the kernel on `W`, and harmonicity of each fixed-boundary slice on `U`.
   Pin this declaration in `Analysis/InnerProductSpace/Laplacian/ParametricIntegral.lean`; do
   not add a separate differentiation-under-the-integral proof. The native
   `harmonicOnNhd_ballPoissonIntegral` consumes the density specialization and
   `tendsto_ballPoissonIntegral` the continuous-data boundary target. The finite-measure
   adapter remains SC-owned, not PDE C15.
   For every `‖x‖<1`, prove Brownian exit from start `x` has distribution
   `K_prob(x,·) • σ_prob` (equivalently `K_area(x,·) • σ_area`). Derive this for continuous
   data from the ball Dirichlet/Kakutani formula, then use uniqueness of finite Borel measures
   on the sphere. Deduce for every Borel A the identity
   `P_x(B_τ∈A)=∫_A K_prob(x,ζ)dσ_prob(ζ)`. Define `v_A` on the closed ball by this Poisson integral in the interior and `v_A(ζ)=1_A(ζ)` on the sphere. Prove by strong Markov that `v_A(B_(t∧τ))=E[1_A(B_τ)|F_(t∧τ)]`; it is the bounded stopped martingale used in S6.5.3's noncentral-start and indicator arguments. No continuous boundary extension of the indicator Poisson integral is assumed.

   In the disk case define `m` as the pushforward of `dt/(2π)` on `[0,2π)` under `t↦e^{it}`;
   prove it is normalized `σ_prob` under `ℂ ≃ EuclideanSpace ℝ (Fin 2)` and state the
   corresponding kernel identity explicitly: for `z=re^{iθ}`, `ζ=e^{it}`,
   `K_disk(z,ζ)=(1−r²)/(1−2r cos(θ−t)+r²)` and
   `P[f](re^{iθ})=∫₀^(2π)K_disk(re^{iθ},e^{it})f(e^{it})dt/(2π)`;
   prove `∫K_disk dm=1`. For signed measures, state the exact dual formula
   `‖μ‖TV=sup{|∫f dμ| : f continuous, ‖f‖∞≤1}` on the compact boundary and use it
   for weak-* lower semicontinuity. Own the finite-positive-Borel-measure maximal function on
   `S¹` and its weak `(1,1)` bound; PDE Lane B8 provides a function maximal function only.
   For an open U and a C² real function with nonnegative Laplacian on U, apply
   `TauCeti.le_setAverage_ball_of_laplacian_nonneg` to each positive-radius ball whose
   closed ball lies in U. Restrict C² regularity to the open ball and continuity to its
   closure; these are the theorem's separate hypotheses. Openness supplies arbitrarily
   small such radii, giving the frequent inequalities in `TauCeti.SubharmonicOn`.
   The additional targets here are extension from frequent small-radius inequalities
   to every contained ball, preservation under locally uniform limits, and the measurable-to-
   continuous and finite-boundary-measure bridges used above.

   **Checks.**

   - On the unit disk, u(x)=‖x‖² has Δu=4 and center submean inequality 0≤1/2.
   - The negative quadratic has Δu=−4 and center value 0 greater than its ball average −1/2;
     it fails the nonnegative-Laplacian hypothesis.
   - A constant u=3 has Δu=0 and both center and ball average 3 for every positive radius;
     radius zero is excluded because the totalized empty-ball average is 0.

   **S6.5.2 harmonic Hardy boundary representation.** For p>1 prove radial Lp convergence, Poisson representation by the Lp boundary
   function, equality of its Lp norm with the supremum of radial Lp norms, and the
   converse trace theorem for every Lp boundary datum. These boundary targets include
   higher-dimensional balls; the distribution comparison in S6.5.3 is the disk
   theorem. At p=1 give the finite signed boundary-measure representation and recover an
   L¹ boundary-function representation when that measure has an L¹ density. Prove the
   existence direction by uniform radial L¹ bounds as follows. For `r<1`, put
   `dμ_r(ζ)=u(rζ)dσ_prob(ζ)`; its positive and negative parts are uniformly bounded by the
   H¹ norm. On the compact sphere extract a common weak-* convergent subnet of the two positive
   parts, producing a finite signed boundary measure μ. For any fixed interior x and r>‖x‖,
   apply the Dirichlet formula to the radius-r ball:
   `u(x)=∫K_prob(x/r,ζ)u(rζ)dσ_prob(ζ)`. As r↑1, these kernels converge uniformly in ζ
   to `K_prob(x,ζ)`; weak-* convergence therefore yields `u=P_prob[μ]`. For the converse
   construction from μ, harmonic dilation `u_r(ζ)=u(rζ)` is continuous boundary data on the
   unit sphere and the Dirichlet formula on the ball of radius r gives
   `u(r x)=∫K_prob(x,ζ)u_r(ζ)dσ_prob(ζ)` for ‖x‖<1. Existence and uniqueness of this
   continuous-data solution use PDE's Dirichlet/Poisson formula and maximum principle. The
   approximate-identity upper bound already proved gives
   `sup_(r<1)∫|P_prob[μ](rζ)|dσ_prob≤‖μ‖TV`; weak-* lower semicontinuity of total variation
   applied to the radial measures `P_prob[μ](r·)σ_prob`, together with radial recovery,
   gives `‖μ‖TV≤liminf_(r↑1)∫|P_prob[μ](rζ)|dσ_prob`. Hence equality. The compactness
   argument yields a finite signed measure, not necessarily an L¹ density; a singular boundary
   measure shows why a radial H¹ bound alone does not imply an L¹ density.
   Consume PDE's deterministic kernel/continuous-data Dirichlet APIs; this roadmap owns the
   finite-measure circle maximal theorem, the additional subharmonic bridges, Brownian comparison, and harmonic
   Hardy boundary representations. ConformalMapping supplies conformal
   maps where used and has no duplicate Hardy boundary target.

   **S6.5.3 Hardy spaces and Brownian maximal comparison.** In the unit disk,
   for 0<σ<1 let Ω_σ(θ) be the interior of the convex hull of the σ-disk and e^(iθ); define
   `N_σu = sup_{Ω_σ(θ)}|u|` and `u* = sup_{t<τ}|u(B_t)|` with Brownian start 0. For real
   harmonic u prove constants 0<c_σ≤C_σ with
   `c_σ m{N_σu>λ}≤P{u*>λ}≤C_σ m{N_σu>λ}` for every λ>0, where m is normalized circle
   measure. Own the finite-positive-Borel-measure circle maximal
   function Mμ and prove m{Mμ>λ}≤C μ(S¹)/λ, including singular measures,
   with centered arcs and normalized arclength. Use the S6.5.1 finite-measure Poisson adapter and disk kernel bounds to prove the nontangential estimate
   N_σP[μ]≤C_σMμ by dyadic arc decomposition. This Hardy specialization and
   the following Brownian distribution comparison are owned here.
   Own the planar geometric estimates for the distribution comparison. For the upper
   bound put A={N_σu>λ}. For proper open A⊂S¹ define
   `Ω_A=⋃_(θ∉A) Ω_σ(θ)` and prove the shadow estimate
   `P[1_A](z)≥c_σ>0` on the part of ∂Ω_A inside the disk. Optional sampling
   of this bounded harmonic function gives
   `P₀(B leaves Ω_A before τ)≤m(A)/c_σ`; |u|≤λ on Ω_A yields the upper bound.
   Handle A=S¹ directly and prove the required measurability and exhaustion limits.
   For the lower bound prove that every component K of {|u|>λ} has closure meeting
   S¹, by the maximum principle. Fix a sufficiently large finite aperture a_σ,
   with a_σ≥π/(1−σ), and put δ=1−|z|. For z≠0 take the shadow I_z centered
   at z/|z| with angular half-width min(π,a_σδ), taking the whole circle when
   a_σδ≥π and also at z=0. Prove the cone-shadow inclusion and
   `m(I_z)=min(1,a_σδ/π)`, so `m(I_z)≍_σ δ`, including the central disk.
   Prove the planar connected-set hitting estimate
   `P₀(T_K<τ, B_τ∈I_z)≥c_σ m(I_z)` for every open connected K⊆D containing
   z and meeting S¹ in its closure. Own its quantitative intermediate lemmas:
   select a compact continuum C⊂K∩closedBall(z,δ/2) containing z with
   diameter at least δ/2; prove `P₀(T_C<τ)≥cδ` uniformly in z and C by
   planar Beurling/capacity estimates, including annular crossing and normalization.
   Prove `inf_(w∈C) P_w(B_τ∈I_z)≥c_σ` directly from the disk Poisson kernel;
   strong Markov at T_C gives the joint bound. All constants are independent of K
   and z. These geometric and potential-theoretic lemmas are targets here. Use a Vitali-disjoint family
   of these shadow arcs covering {N_σu>λ} up to bounded dilates; the corresponding
   exit-arc events are disjoint and contained in {u*>λ}. Assign arc endpoints
   disjointly or discard them using the atomless uniform exit law. This gives the lower bound.
   The comparison uses harmonic level-set geometry: a general positive superharmonic
   hitting potential has no such nontangential weak-(1,1) bound. Prove localization
   and disk exhaustion. Deduce both
   Lp maximal comparisons explicitly: for every p>0,
   `c_(p,σ)∫|N_σu|^p dm ≤ E[(u*)^p] ≤ C_(p,σ)∫|N_σu|^p dm`.
   For u(0)=0, its harmonic conjugate v with v(0)=0 satisfies
   `E[(u*)^p] ≍_p E[(v*)^p]`, by the equal brackets of u(B),v(B) and S4.3's
   BDG/good-λ bounds, first stopped at the exit τ_r from the radius-r disk, r<1,
   then by monotone convergence as r↑1. Prove the Burkholder–Gundy–Silverstein theorem on the disk:
   for real harmonic u and conjugate v normalized by v(0)=0, for every p>0,
   `u+iv∈H^p ⇔ N_σu∈L^p(m) ⇔ u*∈L^p(P_0)` (Burkholder–Gundy–Silverstein,
   §5, Theorems 1′ and 3′, pp.150–151).
   For holomorphic F on open U⊆ℂ and q:ℝ with q>0 prove
   `TauCeti.SubharmonicOn (fun z => ‖F z‖ ^ q) U`, with Real.rpow and the native continuous sub-mean-value predicate. Consume the predicate and comparison theorem `TauCeti.SubharmonicOn.le_of_le_sphere` from the native `TauCeti/Analysis/InnerProductSpace/Harmonic/Subharmonic.lean`.
   Apply `TauCeti.le_setAverage_ball_of_laplacian_nonneg` with the contained closed-ball,
   positive-radius and C² hypotheses of S6.5.1. Use the additional implications from
   frequent small radii to all contained balls and closure under locally uniform limits. The all-radius implication uses the
   existing continuous-data Dirichlet theorem and SubharmonicOn.le_of_le_sphere
   before passing limits of normalized ball integrals; function-dependent
   good-radius witnesses are not intersected. Apply these implications to
   (ε+|F|²)^(q/2) and the identity
   Δ(ε+|F|²)^(q/2)=2q|F′|²(ε+|F|²)^(q/2−2)(ε+(q/2)|F|²)≥0
   and its locally uniform limit to handle zeros. Independently obtain the stopped
   Brownian submartingale on each smaller disk by Itô for these C² regularizations
   and conditional dominated convergence; prove the required boundedness on each
   compact smaller disk. This submartingale construction is owned here. Apply this with q=p/2 and Doob's L² inequality, then pass r↑1, to prove
   the H^p-to-Brownian-maximal implication.
   Define analytic H^p by the supremum of the radial circle integrals of |u+iv|^p;
   its pth-root quantity, `‖N_σu‖_p` and `(E[(u*)^p])^(1/p)` are comparable.
   Restore u(0) by subtracting/adding that constant and the corresponding constant terms
   in norm estimates. The harmonic boundary-Lp representation/norm theorem is at p>1. Do not infer this distribution equivalence for arbitrary nonharmonic
   functions. For each unit ball in ℝ^d, d≥2, define real harmonic H^p, p>0,
   by finiteness of `sup_(0<r<1)∫_(S^(d−1))|u(rζ)|^p dσ(ζ)`, with normalized
   rotation-invariant surface measure `σ=σ_prob` defined above, and prove similarity transport to other balls.

**Checks.**

- The constant function 3 lies in analytic H^p and in harmonic H^p for every p>0, with
  radial integrals of `|3|^p` equal to `3^p` and norm 3.
- `F(z)=1/(1−z)` lies in analytic H^p exactly for p<1: its radial circle integrals of
  `|1−re^{iθ}|^{−p}` stay bounded as r↑1 if and only if p<1.
- The Poisson kernel `P(·,ζ)` of the unit disk (or ball) is positive harmonic with every radial
  integral equal to 1, so it lies in harmonic H¹; it lies in no harmonic H^p with p>1, because
  its boundary measure is the point mass at ζ, while for p>1 S6.5.2 represents every member by
  an `L^p` boundary function.

### 6.6 local time and reflected motion

Prove `exists_brownian_localTime`,
   simultaneously constructing the occupation density and the Tanaka formula below
   (Revuz–Yor, Chapter VI, §1).  Construct jointly continuous real Brownian local time L_t^a with occupation
   normalization `∫₀ᵗF(B_s)ds=∫ℝ F(a)L_t^a da` for nonnegative Borel F.
   Set sgn(0)=0 and prove
   `|B_t−a|=|B₀−a|+∫₀ᵗsgn(B_s−a)dB_s+L_t^a`, and the positive-part
   formula with correction (1/2)L_t^a. Prove the one-sided and two-sided Skorokhod reflection maps and the
   reflected Brownian barrier/rectangle models.
   The radial Brownian Bessel process is identified in S9. Do not treat mere absolute value
   as Brownian motion without its local-time correction.

### 6.7 Brownian dynamical models

Construct two-sided Wiener noise and measure-preserving
   increments shift `θ_sω(t)=ω(t+s)−ω(s)`, its cocycle, ergodicity/mixing through cylinder
   approximation and independent separated increments (Arnold, Random Dynamical Systems,
   Appendix A, for the Wiener shift as an ergodic metric dynamical system; the proof here
   is the own argument that for events `A`, `B` depending on increments over bounded time
   windows, `P(A∩θ_s⁻¹B)=P(A)P(B)` once `s` separates the windows, so that mixing, hence
   ergodicity, follows by π-system approximation). Overlapping interval increments use
   their induced joint law, not the product of all interval marginal laws. Brownian translation
   flow gives the basic measurable skew-product example and cocycle law; state
   the shift of noise when composing times.

### Examples

At T=1, E[L₁⁰]=E|B₁|=sqrt(2/π); half that local time would fail Tanaka. For the constant harmonic function u=3, the Poisson integral, radial norm and Brownian exit value are all 3.

### Dependencies

*Needs:* Layers 0–2 for strong Markov and natural-filtration comparison; Gaussian tensor bases from OrthogonalL2Bases Part D and Layer 3 for representation. Layers 4–5 for local time and potential theory; PDE Lanes C12/C15 and the pinned Poisson/parametric integral APIs for deterministic harmonic inputs. The finite-measure and Hardy bridges are §6.5 targets here.

## Layer 7: Clocks and changes of measure

### 7.1 deterministic clock tools

On a usual basis, for continuous adapted nondecreasing A with A₀=0 prove the
   strict inverse `T(s)=inf{t:A_t>s}` with values in `[0,∞]`, right continuity
   where finite, continuity when A is strictly increasing, and plateau identities,
   substitution between Lebesgue and Stieltjes measures, stopping-time and stopping-filtration
   constructions (Revuz–Yor, Chapter V, §1). A continuous local martingale is constant on
   its QV plateaus (Revuz–Yor, Chapter IV, §1); prove this before asserting continuity of
   the time-changed process.

**Checks.**

- For `A_t=2t` the inverse is `T(s)=s/2`; for `A_t=t` it is the identity.
- For `A_t=min(t,1)` the strict inverse is `T(s)=s` for `s<1` and `T(s)=∞` for `s≥1`,
  whereas the non-strict inverse `inf{t : A_t≥s}` gives `T(1)=1`.
- For `A_t=t` on [0,1], `A_t=1` on [1,2] and `A_t=t−1` after 2 (an interior plateau),
  `T(s)=s` for `s<1` and `T(s)=s+1` for `s≥1`: T jumps by the plateau length at `s=1` and is
  right-continuous there, `A_{T(s)}=s` for every s, and `T(A_t)=2≠t` for `t∈(1,2)`, the
  plateau identity.

### 7.2 Dambis–Dubins–Schwarz

Prove `dambisDubinsSchwarz`: for a centered
   continuous local martingale M with bracket A tending to infinity a.s., there is
   a standard real Brownian B with `M_t=B_(A_t)` simultaneously for all t a.s.
   (Karatzas–Shreve, §3.4). The nonnegative clock uses `Real.toNNReal`; its
   nonnegativity follows from monotonicity and A₀=0.  For centered continuous local M with `[M]_∞=∞` a.s.,
   first use S2.4/S0.2's selected predictable indistinguishable version M̃. Construct
   `B_s=M̃_{T(s)}` in ℱ_(T(s)) and prove its literal strong adaptation there, common-null
   continuity and bracket s before applying S5.5's original-process characterization.
   Show Brownian and `M_t=B_[M]_t` simultaneously a.s. Preserve the selected adapted
   versions through the inverse clock, stopping filtration and independent-noise product
   extension; do not infer literal adaptation of an arbitrary raw original from pathwise
   a.s. equality. Prove integral
   substitution and localized clock compatibility. If the terminal bracket is finite, first
   identify a stopped Brownian motion, then extend with independent Brownian noise on a
   product probability space; do not claim a full BM on the original space without that
   extension. Own the vector conformal-clock theorem as follows. For centered
   continuous local martingales `Z=(Z¹,…,Zᵈ)` with
   `[Zⁱ,Zʲ]_t=δ_ij A_t`, where A is continuous increasing and A₀=0, select the joint
   predictable adapted version and retain its cross brackets through the common clock.
   Prove literal strong adaptation of that vector in the stopping filtration, then prove
   that the common inverse-clock process is d-dimensional Brownian motion up
   to the terminal clock `A_∞`. Use the vector Lévy characterization to prove
   independent components; separate scalar DDS applications do not imply this.
   Include constancy on clock plateaus and independent-noise extension when
   the terminal clock is finite. For a connected plane domain D, z∈D, planar
   Brownian motion B started at z and `τ_D` its first exit, let F be nonconstant
   holomorphic on D. Itô and the Cauchy–Riemann equations give the common
   clock `A_t=∫₀^(t∧τ_D)|F′(B_s)|²ds` and zero cross bracket for
   `F(B)−F(z)`, interpreted before the lifetime when boundary values do not
   exist. Prove strict increase before exit from discreteness of the critical
   set and Brownian zero occupation time at points. The inverse-clock image
   is planar Brownian motion started at F(z), up to lifetime
   `A_(τ_D−)=∫₀^τ_D|F′(B_s)|²ds`; state the terminal limit or independent
   extension separately. Prove the required geometric and
   radial interfaces here; S9's Bessel application consumes the clock/substitution API.

### 7.3 density martingales

Define `stochasticExponential I θ t ω = exp(I_t(ω)−½∫₀ᵗθ_s(ω)²ds)` when I
is the integral of a locally Brownian-integrable θ. Prove `novikov_expectation`:
finite expectation of `exp(½∫₀ᵀθ²)` implies the terminal density has expectation 1
(Karatzas–Shreve, §3.5).

**API.**

- The exponential starts at 1, is positive and is a local martingale for the stated integral.
- Stopping preserves the exponential identity and the same quadratic-energy normalization.
- Under the expectation-one criterion the terminal density defines a probability measure.

**Checks.**

- θ=0 and I=0 give density 1 and expectation 1 on every horizon.
- θ=2 at T=3 gives `exp(2B₃−6)`; its expectation is `exp(6−6)=1`.
- Reversing the sign of the cross term changes the tilted mean from 6 to −6 at T=3;
  omitting the half-energy term gives expectation e⁶ instead of 1.

Bayes conditional-expectation formula, restriction to
   deterministic/stopping sigma algebras, density process `ρ_t=E[ρ|ℱ_t]`, UI/càdlàg version,
   equivalent-measure/localization and integrability transport. Prove M local under Q iff
   ρM local under P with the actual positive density/version/local conditions. A finite-horizon
   terminal density gives a measure on that horizon; consistency of horizon measures and an
   infinite-horizon extension/equivalence are separate assertions.

### 7.4 Girsanov

Define `IsBrownianOn F Q T X` by a zero start Q-a.s., Q-a.s. continuous paths on
[0,T], strong adaptation, and Gaussian increment laws with independence from F_s
for s≤t≤T. Prove `girsanov_on_horizon`: under the expectation-one density above,
`B_t−∫₀ᵗθ_s ds` satisfies this predicate under Q (Karatzas–Shreve, §3.5).

**API.**

- Restriction from T to S≤T preserves the horizon predicate and its increment laws.
- The tilted terminal density is strictly positive, so P and Q have the same null events.
- The drift correction has a minus sign for the positive-cross-term exponential.

**Checks.**

- θ=0 leaves both the measure and Brownian process unchanged.
- θ=2, T=3 gives Q-mean B₃=6 and corrected mean 0, with variance 3.
- Tilting only at T=1 by θ=1 gives Q-mean B₂=1; subtracting 2 yields −1,
  so the Brownian conclusion cannot be extended past the declared horizon.

For continuous positive density martingale ρ and continuous local M,
   define finite-variation correction `∫ρ⁻¹ d[ρ,M]`; prove existence by localization and
   `M−correction` Q-local with unchanged QV. For a predictable Brownian drift θ that is locally square-integrable in time, prove the change-of-measure conclusion. If θ is initially supplied only as adapted/progressive, consume S3.4's predictable-equivalence adapter before defining the stochastic exponential. Under a true density
   `Z_T=exp(∫θ·dB−½∫‖θ‖²dt)`, `B−∫θdt` is Brownian on[0,T]. Derive probability,
   positivity/equivalence and independence laws; use S5 Novikov/bounded criteria rather than
   assume the conclusion in a “Girsanov data” structure.
   Apply this theorem to S1.4's Volterra transform: for finite T≥0 and continuous K on [0,T],
   prove equivalence of its Gaussian image law with Wiener measure. On
   canonical Wiener space set `θ_s=−K(s)B_s` and
   `Z_T=exp(∫₀ᵀθ_s dB_s−½∫₀ᵀθ_s²ds)`. Prove `Z_T` has expectation one without assuming
   Novikov's condition: stop when `|B|` reaches n, apply bounded-integrand Girsanov, and under
   the stopped tilted laws use the Girsanov convention `W_t=B_t−∫₀ᵗθ_sds`, so before the
   stop `B_t=W_t+∫₀ᵗθ_sds=W_t−∫₀ᵗK(s)B_sds`. Gronwall/Doob show the tilted probability
   of stopping before T tends to zero. By locality of the stochastic integral,
   `Z_T=Z^n_T` on `{τ_n>T}`. Monotone convergence on these increasing events and
   `Q^n(τ_n≤T)→0` give `E_P[Z_T]=1`. The nonnegative local martingale Z is a
   supermartingale; its constant expectation on [0,T] then makes it a true martingale,
   which is the density hypothesis required by Girsanov. Under the equivalent tilted law,
   `T_KB=B+∫₀^.K(s)B_sds=W` is Brownian; hence its law under
   Wiener measure is equivalent to Wiener measure on `C₀([0,T])`. State T<∞ and K continuous
   (thus bounded) on [0,T]; this conclusion uses the linear-growth stopped argument, not a
   blanket Novikov assertion for arbitrary adapted drifts.

### 7.5 finite versus infinite horizon

Bounded drift gives each finite-horizon L² density (Karatzas–Shreve,
   §3.5.A, Theorem 3.5.1, for the change of measure on each finite horizon).
   For bounded Borel nonanticipative drift functionals on canonical Wiener paths,
   construct the infinite-path law by finite-time consistency and countable-projective
   restriction/continuity (Karatzas–Shreve, §3.5.C, for the consistent family of drifted
   laws on canonical space); this does not assert extension on an arbitrary original Ω. Infinite
   equivalence requires a UI density martingale with terminal density positive P-a.s.; nonzero constant
   drift laws are singular at infinity by `B_t/t` limits (an own computation: under the
   drifted law `B_t/t→θ≠0`, under Wiener measure `B_t/t→0` by Mörters–Peres, Corollary 1.11,
   and the two limit events are disjoint). For bounded Borel drift b and f∈C¹ with f′ locally absolutely continuous and
   `½f″+bf′=0` Lebesgue-a.e., prove and apply the generalized Itô formula for an absolutely
   continuous derivative (Revuz–Yor, Chapter VI, §1: the Itô–Tanaka formula together with the
   occupation-times formula, applied to f, which is locally a difference of convex
   functions); this keeps Borel b in scope, unlike C² hypotheses that force b
   continuous wherever f′ is nonzero. With f bounded or f′ bounded and verified moment bounds,
   prove the drifted harmonic ODE
   representation for every t≥0: with P^x the Brownian law started at x,
   `f(x)=E_{P^x}[f(B_t) exp(∫₀ᵗb(B_s)dB_s−(1/2)∫₀ᵗb(B_s)²ds)]`.
   This equals E_(Q^x)f(B_t) under the drifted law; prove the needed moment/UI
   bounds for the bounded-f or bounded-f′ alternatives. The representation is an own
   corollary of the finite-horizon Girsanov theorem and the generalized Itô formula: under
   `Q^x` the coordinate process solves `dX=b(X)dt+dW`, and `f(X)` is a `Q^x`-martingale
   because its drift `½f″(X)+b(X)f′(X)` vanishes a.e. in time by the occupation-times formula.

### Examples

For M_t=2B_t and A_t=4t, the DDS process W_s=2B_(s/4) has variance s and W_(A_t)=2B_t. With θ=2,T=3, the positive density tilts the Brownian mean to 6 and subtracting 6 restores zero.

### Dependencies

*Needs:* Layers 3–5 for integrals, brackets, Lévy and stochastic exponentials; Layer 1 for independent Brownian extensions when the clock stops. Deterministic inverse-clock and stopping-filtration constructions are §7.1 inputs to DDS.

## Layer 8: Cameron–Martin and Wiener translations

Prove `cameronMartin_equivalence` and `cameronMartin_singularity` for every finite
horizon T≥0 and every continuous deterministic shift h on [0,T]. Mutual absolute
continuity holds exactly when there exists a strongly measurable L² velocity u with
`h(t)=∫₀ᵗu(s)ds` for all t≤T, expressed by `IsCameronMartinShift`; otherwise the
translated and original laws are mutually singular (Revuz–Yor, Chapter VIII).
The density statement is `cameronMartin_pushforward`. At T=0 equivalence means
h(0)=0; a nonzero h(0) gives two disjoint Dirac laws.

**Checks.**

- `h(t)=2t` on [0,3] is a shift with velocity `u=2` and energy `∫₀³u²=12`; the velocity is
  unique up to a Lebesgue-null set.
- `h(t)=√t` on [0,1] is not a shift: the only candidate velocity is `1/(2√t)`, whose
  square integral `∫₀¹dt/(4t)` diverges, so `MemLp u 2` fails.
- A shift with `h(0)=1` does not exist: the integral over the empty interval `(0,0]` is 0,
  so `h(0)=0` for every shift; a definition integrating over `[0,t]` with a possible atom
  at 0 would not force this.


### 8.1 Gaussian supplier

Construct the Gaussian Banach-space Cameron–Martin RKHS,
   continuous injection and isonormal coordinates here (Hairer, An Introduction to
   Stochastic PDEs, §4.2 and Definition 4.26, p. 27, for the space, and Theorem 4.44, p. 31,
   whose statement is absolute continuity of translates exactly along it; mutual
   singularity otherwise is shown inside its proof, p. 31, by a total-variation bound, and is
   stated as a theorem for Wiener measure on `C[0,1]` by Mörters–Peres, Theorem 1.38(1),
   p. 25), following the Mathlib Cameron–Martin proposal's design and
   names, including `cameronMartin` and `cmCoe`; adopt native declarations with this interface. Build the finite-moment dual
   closure, inner-product/completion/evaluation range identities, Gaussian coordinate laws,
   positive translation density and inverse/equivalence. Discharge missing total-variation
   distance bounds needed by non-RKHS translation singularity; there is no placeholder TV
   axiom in the completed theorem. Do not duplicate Mathlib's finite-dimensional Gaussian
   transforms or the external design's norms on a conflicting type.

### 8.2 Wiener identification

Prove that the Wiener RKHS consists exactly of
   `h(0)=0`, h absolutely continuous and h′∈L²(0,T), isometrically with norm²=∫‖h′‖²
   (Hairer, Exercise 4.29, p. 27, for this identification on `C([0,1])`).
   Its isonormal coordinate equals the deterministic S3 integral ∫h′·dB. Construct translation
   on based continuous paths and its cylinder/Borel measurability for every continuous based
   shift.
   For every continuous based deterministic shift h and every finite grid
   0≤t₁<⋯<t_k≤T, compute the translated coordinate-vector law of B+h: it is
   Gaussian with mean (h(t_i))_i and covariance (min(t_i,t_j))_(i,j) for standard
   centered real Brownian B. Prove independence of disjoint increments and their
   normal laws with mean h(t)−h(s) and variance t−s. Prove these finite-dimensional
   law statements for every such h, independently of the Cameron–Martin density
   criterion; they are an own computation from the Brownian finite-dimensional laws, since
   a deterministic translate of a Gaussian vector is Gaussian with the same covariance.
   For Cameron–Martin shifts prove preservation of the completed Wiener sigma-algebra
   in both directions, using the positive density identity to transport null sets. Prove density
   `exp(∫h′·dB−½∫‖h′‖²)` for the **pushforward** under ω↦ω+h, and singularity for a
   continuous shift outside this space (Revuz–Yor, Chapter VIII, for the density;
   Mörters–Peres, Theorem 1.38, p. 25, for the equivalence/singularity dichotomy on
   `C[0,1]`; Hairer, Theorem 4.44, p. 31, and its proof for the general Gaussian case).
   Prove translation composition/density cocycle,
   restriction and vector/isometry transport. An equivalent finite-horizon shift law is not
   a pathwise derivative of Brownian motion.
   For an arbitrary continuous shift, transport completions with respect to its pushforward
   law; Borel measurability alone does not assert preservation of the original Wiener completion.

### 8.3 constructive proof dictionary

Polygonal interpolation through finite grids,
   uniform approximation, Gaussian finite-grid translation and energy convergence
   (Mörters–Peres, Theorem 1.38, p. 25, for the Cameron–Martin dichotomy on `C[0,1]` with
   F(0)=0). Make the
   finite-grid-to-Wiener-density construction explicit for every Cameron–Martin h, with only
   h absolutely continuous and u=h′∈L²(0,T), T>0. On the dyadic grid
   `t_i=iT/2^n`, put `Δ_i=t_i−t_(i−1)`, `a_i=h(t_i)−h(t_(i−1))`, and
   let u_n equal `a_i/Δ_i` on `(t_(i−1),t_i]`. Prove u_n is the orthogonal
   L² projection of u onto the grid-step functions, `‖u_n‖₂²=Σ_i a_i²/Δ_i`,
   `‖u_n‖₂²↑‖u‖₂²` and u_n→u in L². This uses interval averages of u;
   no pointwise derivative tags or mean-value theorem for an a.e. derivative are needed.

   On based Wiener space define `G_n=σ(B(t_i):0≤i≤2^n)` and
   `I_n=Σ_i(a_i/Δ_i)(B(t_i)−B(t_(i−1)))`,
   `D_n=exp(I_n−½‖u_n‖₂²)`. From the independent Gaussian increment law prove
   the exact translated finite-grid density D_n for the map B↦B+h. In particular,
   for bounded Borel F depending only on this grid,
   `E[F(B+h)]=E[F(B)D_n]`. Prove the analogous product-Gaussian formula for
   arbitrary finite grids with positive interval lengths. The small-cylinder ratios
   of the handwritten solution are a finite-dimensional calculation, not a theorem
   identifying the density by shrinking events to individual Wiener paths.

   Construct the jointly Gaussian deterministic Wiener-integral adapter from S3's
   isometry and finite step approximations. For `I=∫u dB`, prove I−I_n is independent
   of G_n, centered Gaussian with variance `‖u‖₂²−‖u_n‖₂²`: its covariance with
   each grid coordinate vanishes by the projection property. For
   `D=exp(I−½‖u‖₂²)` deduce `E[D|G_n]=D_n`, hence the nonnegative
   likelihood martingale and its mean1 normalization. Prove, for every real p,
   `E[D_n^p]=exp(p(p−1)‖u_n‖₂²/2)` and
   `E[D^p]=exp(p(p−1)‖u‖₂²/2)`, with integrability of these positive real powers.
   For p>1 this gives uniform Lᵖ bounds. Establish the exact error
   `E[(D−D_n)²]=exp(‖u‖₂²)−exp(‖u_n‖₂²)`, and convergence almost surely and
   in every Lᵖ, 1≤p<∞, using conditional-expectation convergence and the higher
   moment bounds. All projections and conditional expectations retain their actual
   L² or L¹ carriers; finite-grid likelihoods are not pathwise Brownian derivatives.

   Since the nested grids generate the based path-space Borel σ-algebra, extend
   the finite-grid identity to bounded Borel functionals and then nonnegative
   measurable ones by a monotone-class argument. Obtain the positive-sign pushforward
   density D and the inverse-shift density with u replaced by −u, proving equivalence
   from strict positivity. This constructs S8.2's Wiener density without assuming it
   in the conditional-expectation step. At T=0 both laws are the point mass at the
   zero path and the density is 1.

   The source's stronger
   derivative-BV case gets a pathwise Stieltjes integral, Abel-sum uniform bounds on bounded
   path sets, continuous-functional translation, generating-cylinder/null-set extension and
   RN uniqueness. Connect this proof to S8.2, including Gaussian linear-functional MGF/entire
   extension. For the source BV linear functional I and complex z, prove integrability
   and local parameter continuity of exp(zI) using the bound `|exp(zI)|≤exp(MI)+exp(−MI)`
   on |z|≤M. Use the finite real exponential moments, Fubini for finite smooth contours,
   Cauchy's theorem for exp(zI), Morera and the identity theorem to obtain the entire
   extension from the real MGF identity. Consume
   `Complex.isConservativeOn_and_continuousOn_iff_isDifferentiableOn` in
   `Mathlib/Analysis/Complex/HasPrimitives`, matching its rectangle-integral formulation. Mean-value Riemann sums alone are not justified for arbitrary a.e. derivatives.
   Check h(t)=t²: energy½∫₀ᵀ4t²dt=2T³/3 and the positive-coordinate pushforward sign.

   For the derivative-BV case on [0,1], let h(0)=0, h′ exist everywhere and
   have bounded variation. Define the pathwise cross term by integration by
   parts `I(h,x)=h′(1)x(1)−h′(0)x(0)−∫x dh′`, and identify it with the S3
   deterministic Wiener integral almost surely. With
   `J(h,x)=exp(−½∫|h′|²−I(h,x))`, prove the source change-of-variables identity
   `∫F(y)dW(y)=∫F(x+h)J(h,x)dW(x)` for continuous F bounded on bounded
   uniform-norm sets and integrable under W. The pushforward density for x↦x+h
   is instead `J(−h,x)`. Establish both signs from the finite Gaussian density;
   a page ending halfway through the exponent does not give a second identity
   omitting the cross term. Prove I(h,·) is a continuous linear functional on
   the based uniform-norm path space, hence J(h,·) is measurable and strictly
   positive. Apply the continuous-functional identity to F=1 to prove
   `J(h,·)∈L¹(W)` and `∫J(h,x)dW(x)=1`; use this integrable density for the
   weighted dominated-convergence steps below.

   Own the following explicit approximation API. Polygonal interpolation L_n
   is linear, sup-norm nonexpanding and determined continuously by its grid
   coordinates.
   For every integer n≥1 on [0,1], let P_n be the subspace of based continuous
   paths affine on each interval of the equal n-grid, with its inherited uniform
   topology. Define q_n(x)=(x(1/n),…,x(1)) and construct the continuous linear
   interpolation map i_n:ℝⁿ→P_n, taking the initial value to be zero. Prove
   q_n∘i_n=id and i_n∘q_n=L_n, where the latter equation uses the inclusion
   P_n→C₀([0,1],ℝ). Prove that q_n restricted to P_n is a homeomorphism with
   inverse i_n; the grid sup norm equals the interpolated path sup norm. For
   every real-valued functional F on the based continuous-path space, set
   H=F∘i_n (with that same inclusion) and prove F∘L_n=H∘q_n. If F is continuous
   for the uniform topology, prove H is continuous on ℝⁿ.
   Set `C_M={‖x‖∞≤M}` and `C_M^n={‖L_n x‖∞≤M}`; prove dyadic
   nesting/intersection and exhaustion by C_M. For a grid with N intervals and
   tags ξ_i in interval i, prove the correctly indexed Abel identity
   `Σ_(i=1)^N h′(ξ_i)(z_i−z_(i−1))
   =h′(ξ_N)z_N−h′(ξ_1)z_0−Σ_(i=1)^(N−1)(h′(ξ_(i+1))−h′(ξ_i))z_i`.
   With z=h/2+x, derive the uniform energy-plus-cross-sum bound from the
   variation and sup norm of h′. For the translated truncated sets
   `{x:x+h∈C_M^n}`, apply this bound to the grid values
   `z_i=(x+h)_i−h_i/2`, whose norms are at most `M+‖h‖∞/2`;
   do not assume these x lie in C_M. Prove weighted dominated convergence on
   these sets and then exhaustion, applying the nonnegative argument to |F|
   before deducing absolute integrability and the signed formula.

   For semi-open cylinder rectangles `(α_i,β_i]`, construct continuous ramps
   with exactly that pointwise endpoint limit; include infinite rays and the
   whole line using one-sided ramps and the constant 1. Prove finite-coordinate
   refinement/disjoint-union and countable-union/decreasing-intersection APIs,
   Gaussian inner/outer approximation of arbitrary cylinder bases, and the
   completed-set representation `Γ=G\N` with G a decreasing intersection of
   countable cylinder unions and N null. For outer approximation adjoin ∅ and the whole
   space to the cylinder algebra, restrict Wiener measure to an `AddContent`, and use native
   `AddContent.measure`, `OuterMeasure.ofFunction_eq_iInf_mem` and
   `MeasureTheory.ext_of_generate_finite` to obtain countable algebra covers with arbitrarily small
   excess. Cover the Borel null envelope as well for completed sets. Refine each algebra
   set into finitely many cylinders. Use S1.2 to identify the generated sigma-algebra
   with path-space Borel sets. Use the positive density identity to
   transport null sets and prove that both translation and inverse translation
   preserve the completed Wiener sigma-algebra. Export the weighted integral
   identity on every such Γ for nonnegative extended-valued F, then for signed
   extended F whenever its positive and negative integrals are not both infinite;
   for real Bochner integrals prove equivalence of absolute integrability.

### 8.4 full support of Wiener measure

Prove `brownian_fullSupport`: for a probability measure on `C(ℝ≥0, ℝ)`, with the compact-open
topology (uniform convergence on compact sets), whose coordinate process satisfies
`IsBrownianReal`, every open set of paths that contains a path ω with ω(0) = 0 has positive
measure. The paths starting at 0 form a closed set of full measure, so the topological support of
Wiener measure is exactly that set.

Route. First the tube around the zero path: for ε, T > 0 choose δ > 0 with
`4P(B_δ ≥ ε/4) < 1`. The restart of §6.1 at the deterministic times jδ makes the increment path on
[jδ, (j + 1)δ] a Brownian motion independent of the path up to jδ. By reflection (§6.2) it stays
within ε/4 of its start with probability at least `1 − 4P(B_δ ≥ ε/4)`, and by the symmetry
B ↦ −B it does so with an end increment of either prescribed sign with at least half that
probability. Choosing the sign against the current position keeps |B| < ε/2 at the grid times and
|B| < 3ε/4 between them, so

    P(sup over [0, T] of |B| < ε) ≥ (½(1 − 4P(B_δ ≥ ε/4)))^⌈T/δ⌉ > 0.

The strictly positive Cameron–Martin density of §8.2 and §8.3 carries this positivity to every tube
{sup over [0, T] of |ω − h| < ε} around a Cameron–Martin path h. Polygonal paths from 0 are
Cameron–Martin paths and are dense, uniformly on [0, T], among continuous paths from 0, and every
compact-open neighbourhood of a path from 0 contains such a tube. Through the continuous map
ω ↦ (t ↦ ω(t) − tω(1)), Tau Ceti's `TauCeti.standardBrownianBridgePath`, from based paths onto
the paths on [0, 1] vanishing at both ends, the standard Brownian bridge law, which Tau Ceti's
`TauCeti.standardBrownianBridgeMeasure` defines as the image of Wiener measure under that map,
has full support in that closed set of paths as well.

**Checks.**

- The open set {ω(0) > 1} has measure 0, so the support is not all of `C(ℝ≥0, ℝ)`: the
  hypothesis that the open set meets the paths starting at 0 cannot be dropped.
- With ε = 1, T = 1 and δ = 1/16, `P(B_δ ≥ ε/4) = P(N ≥ 1)` for N standard normal, about 0.159,
  so `4P(B_δ ≥ ε/4) ≈ 0.635 < 1` and the bound is (½ · 0.365)^16 > 0.
- The standard Brownian bridge law on C([0, 1], ℝ) gives the tube {sup over [0, 1] of |X| < ε}
  around the zero path positive measure for every ε > 0, since |ω(t) − tω(1)| < ε whenever
  sup over [0, 1] of |ω| < ε/2; but the open set {X(1) > 0} has measure 0. So its support is the
  closed set of paths vanishing at both ends, not all of C([0, 1], ℝ).

*Needs:* §1.2 (Wiener space), §1.4 (the bridge law), Tau Ceti `TauCeti.standardBrownianBridgePath`
and `TauCeti.standardBrownianBridgeMeasure` (the bridge map and its image of Wiener measure);
§6.1 (restart at deterministic times), §6.2 (reflection), §8.2 and §8.3 (the Cameron–Martin
density and polygonal interpolation).

### Examples

For h(t)=2t on [0,3], the velocity is 2, energy is 12 and density is exp(2B₃−6). For h(t)=sqrt(t) on [0,1], the derivative-square integral is infinite; the translated law is singular. For h(0)=1, the initial evaluations already separate the two laws.

### Dependencies

*Needs:* Layers 1 and 3 for Wiener laws and deterministic Brownian integrals; §8.1 constructs the missing Gaussian RKHS translation interface in the stated external design. Layer 0.0 finite-measure uniqueness supplies the finite-grid extension route.
§8.4 also needs Layer 6: §6.1 for the restart at deterministic times and §6.2 for reflection.

## Layer 9: Strong and weak SDEs, flows and approximation

### 9.1 solution theory

Prove `exists_strongSolution` and
   `strongSolution_pathwise_unique` for scalar Borel coefficients with spatial Lipschitz
   and growth constants bounded on each finite time horizon, Brownian noise relative to F,
   and arbitrary finite F₀-measurable initial data (Karatzas–Shreve, §5.2).
   The uniqueness statement needs the Lipschitz hypothesis and two existing solutions;
   it needs neither a separate growth premise nor a moment premise on their common initial data.
   For b(t,x)=tx and σ=0, L_T=T is valid although there is no global time-uniform constant.

**Checks.**

- For `b=σ=0` the solution is `X_t=ξ` for every finite `F_0`-measurable ξ, with no moment
  bound; a definition requiring `ξ∈L²` would exclude a Cauchy initial value.
- For `b(t,x)=tx` and `σ=0`, `X_t=ξ exp(t²/2)`, with Lipschitz constant `L_T=T` on [0,T]
  and no global constant.
- Without spatial Lipschitzness, `b(x)=2√|x|`, `σ=0`, `ξ=0` admits both `X=0` and `X_t=t²`,
  so the uniqueness theorem's Lipschitz hypothesis is not removable.
    Coefficients `b(t,x):V`, `σ(t,x):H→L[ℝ]V`, adapted initial
   ξ and Brownian noise relative to the chosen basis; define the stochastic integral equation,
   solution law, stopping/restart and indistinguishability. Global spatial Lipschitz and linear
   growth, measurability in t and finite-horizon uniform constants give strong existence,
   pathwise uniqueness, moment estimates and stability. In the full finite-dimensional
   bounded globally Lipschitz case of Theorem 6.2.3 of the MATH5695 notes, let the two solutions use the
   same Brownian noise and F₀-measurable initial states with `X₀−Y₀∈L²`; neither individual
   initial state need be L² for this difference estimate. If the drift Lipschitz constant is
   K_b and the diffusion Lipschitz constant in Hilbert–Schmidt norm is K_σ, prove
   `E sup_(u≤T)‖X_u−Y_u‖² ≤ 3 E‖X₀−Y₀‖² exp(c_T T)` with the explicit valid choice
   `c_T=3T K_b²+12K_σ²`. Derive the three-term bound by Cauchy–Schwarz, the Hilbert-valued
   Doob L² inequality and Itô isometry, then apply Gronwall. This realizes the source's
   `c_T T` convention without assigning an unprinted value to its constant. Prove
   indistinguishability for the same initial state on a common basis and law uniqueness
   separately. Construct Picard iterates, the finite
   L² contraction or factorial estimate, continuous versions, horizon stitching and adaptedness.
   For the linear-growth construction take jointly measurable adapted inputs Y with
   `∫₀ᵀ‖Y_s‖²ds<∞` a.s. for every finite T; the L² Picard iteration starts in
   `E∫₀ᵀ‖Y_s‖²ds<∞` with an L² initial value. Define the Picard map on this domain by
   `Φ(Y)_t=Y₀+∫₀ᵗb(s,Ỹ_s)ds+∫₀ᵗσ(s,Ỹ_s)dW_s` using one common Brownian motion,
   where Ỹ is the S0.2 progressive modification of a jointly measurable adapted
   input Y. Both the drift integral and the stochastic integral use this same
   progressive representative, preserving their adaptedness on arbitrary
   filtrations. S0.2's finite-horizon modification-to-product-a.e. Fubini theorem proves independence of the
   chosen representative, and continuous output versions make Φ(Y) unique up to
   indistinguishability. Include the
   bounded, globally spatially Lipschitz coefficient/common-noise Picard difference estimate
   for all adapted jointly measurable inputs Y,Z with only `Y₀−Z₀∈L²`: on each finite horizon state the estimate
   `E sup_(u≤t)‖Φ(Y)_u−Φ(Z)_u‖² ≤ 3 E‖Y₀−Z₀‖²
   + C_T E∫₀ᵗ‖Y_s−Z_s‖² ds`,
   with constants from the coefficient bounds/Lipschitz constants and horizon. Interpret the
   right side as an extended nonnegative expectation, so an infinite value gives a vacuous
   bound. Define the left side with the supremum over rational u∈[0,t], adjoining t,
   and prove agreement a.s. with the continuous-version supremum. Thus the raw supremum
   is AEMeasurable; no everywhere-continuous raw version is assumed.
   Obtain progressive modifications from S0.2 and use its finite-horizon
   modification-to-product-a.e. Fubini theorem
   for integral inputs, without separate L² assumptions on Y or Z or an assumption that their
   pathwise suprema are measurable. State inherited bounded coefficient/common noise hypotheses. Prove
   the signed integral Gronwall inequality on each finite horizon: for integrable signed f,g,
   if `f(t)≤g(t)+c∫₀ᵗf(s)ds` a.e. and `c≥0`, then
   `f(t)≤g(t)+c∫₀ᵗexp(c(t−s))g(s)ds` a.e. Nonnegativity of f,g is not required; the inequality requires c≥0. Start with ξ∈L² for
   the estimate, then truncate ξ to obtain mere F₀-measurable initial data under the same
   global Lipschitz/linear-growth hypotheses, using F₀ truncation and locality of the solution
   map. Do not impose an unnecessary L² initial condition on every existence theorem. For
   pathwise uniqueness with only a finite a.s. F₀-measurable common initial value, localize before
   the expectation/Gronwall step: on `{‖ξ‖≤m}`, stop both solutions at their first exit from a
   ball of radius R>m. The stopped coefficients and initial values are bounded, so the usual
   BDG/Itô estimate for the stopped difference is finite; Gronwall with zero initial difference
   gives equality up to that stop. Let R→∞ on each finite horizon, then m→∞. Record that the
   unlocalized estimate needs these localization and limit steps; do not assume the original
   random initial value is L² merely to make the proof estimate finite.

### 9.2 local and maximal solutions

Local spatial Lipschitz uniformly on compact
   time/state regions, locally bounded coefficients, exit-ball localization, compatible
   truncated solutions and explosion time (Karatzas–Shreve, Theorem 5.2.5, for pathwise
   uniqueness under local Lipschitz coefficients; Protter, Chapter V, for the unique solution
   up to an explosion time under locally Lipschitz coefficients). Prove maximality/uniqueness
   and no finite explosion
   under a coercive C² Lyapunov function with finite-horizon generator bound `L_tV≤C_T(1+V)`
   for t∈[0,T] (Khasminskii, Stochastic Stability of Differential Equations, Theorem 3.5,
   restated as Lee, Theorem 2.2: a positive C² function `V` with `LV≤CV` and
   `inf_{‖x‖>R}V→∞` excludes explosion; the affine bound reduces to it by replacing `V`
   with `V+1`, which keeps coercivity and gives `L_t(V+1)≤C_T(V+1)`); the source's
   `‖σ(x)‖_HS²≤C(1+‖x‖²)` and `⟨x,b(x)⟩≤C(1+‖x‖²)` is a corollary via `V(x)=1+‖x‖²`,
   for which `LV=2⟨x,b(x)⟩+‖σ(x)‖_HS²≤3C·V`.
   This is weaker than imposing linear growth of the full drift. Initial moment estimates
   require corresponding moments; nonexplosion itself is localized in the initial state.

### 9.3 weak theory

The scalar headlines are `exists_weakSolution_boundedDrift` and
`weakSolution_boundedDrift_law_unique` (Karatzas–Shreve, §5.3). For a jointly Borel drift
`b : ℝ≥0 → ℝ → ℝ` bounded by a constant and a starting point x∈ℝ, prove that some filtered
probability space carries a filtered Brownian motion B and a process X satisfying
`IsStrongSolution` with diffusion coefficient 1 and initial value x, by Girsanov's theorem on
the canonical space and consistency of the finite-horizon tilted laws; and prove that any two
such solutions, on possibly different filtered probability spaces, have the same path law on
`ℝ≥0 → ℝ`, by removing the drift with the inverse density, which is a functional of the
solution path. A weak solution is the filtered space, the Brownian motion and the solution
together; `IsStrongSolution` asks for adaptation to the given filtration only, not to the
filtration generated by B. The finite-dimensional and locally bounded statements below are the
general forms of these two headlines.

**Checks.**

- Tanaka's equation `dX=sgn(X)dB`, X₀=0, with sgn(0)=−1, has the weak solution X=W, a
  Brownian motion, with `B=∫sgn(W)dW`; every solution is Brownian by Lévy's characterization,
  so the law is unique. No solution is adapted to the augmented filtration of B, which is that
  of |X| by Tanaka's formula, so weak existence with uniqueness in law gives no strong solution.
- For b≡1 the solution is `X_t=x+t+B_t`, with law `N(x+t,t)` at time t; a sign error in the
  drift term would give mean x−t.
- With zero diffusion uniqueness in law fails even for a bounded Borel drift:
  `b(y)=min(2√|y|,2)` and X₀=0 admit the solutions X≡0 and `X_t=t²` on [0,1], two different
  laws. The unit diffusion in the headline is what excludes this.

Weak solutions as actual probability spaces/laws satisfying the
   integral identity. For finite-dimensional V construct weak solutions to
   `dX_t=b(t,X_t)dt+dW_t`, with standard V-valued Brownian W and diffusion id,
   by canonical Girsanov for bounded Borel b. Extend to locally bounded Borel b
   under `⟨x,b(t,x)⟩≤C_T(1+‖x‖²)` for every t∈[0,T], x∈V, each finite T,
   with C_T≥0. This is S9.2's quadratic Lyapunov bound for the additive-noise equation.
   Start at a deterministic `x∈V`; then cover every probability initial law ν by the
   independent product of `ξ∼ν` and centered Brownian motion. The exit estimate for
   `1+‖X‖²` uses a finite initial second moment. For arbitrary finite-a.s. ξ, prove
   it on the `F₀` events `{‖ξ‖≤m}`; let the exit radius tend to infinity for fixed m,
   then m tend to infinity. Establish `E[Z_T|F₀]=1` for the constructed density, so
   the initial law is preserved without imposing an unnecessary global moment.
   For locally bounded Borel b with `⟨x,b(t,x)⟩≤C_T(1+‖x‖²)`, prove the true-martingale
   Girsanov extension without Novikov: stop at exit balls; on each stopped interval bounded
   drift gives a martingale density. Under the stopped tilted laws, bound exit probabilities
   uniformly by Itô applied to `1+‖X‖²` and Gronwall. Let the radius increase to prove
   expectation one for the finite-horizon density. Prove finite-horizon consistency, preservation
   of the initial law and the canonical infinite-path law by restriction to all finite horizons;
   claim equivalence only on each finite horizon. Prove uniqueness in law for the additive-noise
   locally bounded Borel drift/Lyapunov regime, including the OU weak-law construction. Prove
   both Yamada–Watanabe conclusions: pathwise uniqueness plus weak existence gives a measurable
   strong solution and uniqueness in law. On Polish path spaces disintegrate
   over `(ξ,W)`, with ξ the initial value. Own the nonanticipation compatibility
   lemma: the conditional law of `X|_[0,t]` given `(ξ,W)` has a version
   measurable in `σ(ξ,W|_[0,t])`. Prove it by independence of future Brownian
   increments from F_t and a cylinder π–λ argument. For two possibly distinct
   weak solutions with the same initial law, `(ξ,W)` has the same product law;
   couple their conditional solution kernels independently over this common
   pair. Use compatibility to prove W remains Brownian in the joint filtration
   generated by ξ,W and both solution pasts, and that both equations still hold
   there. Pathwise uniqueness then makes the coupled solutions equal. Applying
   this first to two copies of one kernel proves it is Dirac almost surely;
   applying it to the two different kernels proves the Dirac values agree.
   Extract a measurable solution map and prove its nonanticipating versions
   from the same compatibility lemma, giving a strong solution on any basis
   carrying the prescribed initial variable and Brownian noise, and uniqueness
   of the solution law for every prescribed initial law.

### 9.4 named examples

The Bessel-process items below follow Revuz–Yor, Chapter XI, §1. For the scalar OU equation `dX_t=−λX_tdt+σdB_t`, state and prove
   `X_t=e^(−λt)X₀+σ∫₀ᵗe^(−λ(t−s))dB_s` for finite F₀-measurable X₀. For integrable X₀ prove `E[X_t|F₀]=e^(−λt)X₀`; no ordinary L¹ conditional expectation is asserted for an arbitrary finite nonintegrable initial value. With `Z_t=σ∫₀ᵗe^(−λ(t−s))dB_s`, for λ≠0 and s≤t its noise covariance `Cov(Z_s,Z_t)` is `σ²e^(−λ(t−s))(1−e^(−2λs))/(2λ)` (for λ=0 it is `σ²s`). When λ>0 and X₀ is independent centered Gaussian with variance `σ²/(2λ)`, prove the stationary covariance `Cov(X_s,X_t)=σ²e^(−λ|t−s|)/(2λ)`. Retain the general locally bounded drift/Lyapunov theorem as a separate result. Include deterministic
   matrix linear equations/variation of constants, and constant-coefficient GBM
   `dS_t=μS_tdt+σS_tdW_t` for μ,σ∈ℝ, including σ=0. For finite F₀-measurable
   S₀ prove the unique solution `S_t=S₀ exp((μ−σ²/2)t+σW_t)` and positivity
   when S₀>0. For p>0 and E|S₀|^p<∞ prove
   `E|S_t|^p=E|S₀|^p exp((pμ+p(p−1)σ²/2)t)` using independence of Brownian
   increments from F₀. More generally, for progressive real coefficients μ,σ with
   `∫₀ᵀ(|μ_s|+σ_s²)ds<∞` a.s. on every finite horizon, and finite F₀-measurable S₀,
   construct the unique continuous adapted solution up to indistinguishability
   `S_t=S₀ exp(∫₀ᵗσ_s dW_s+∫₀ᵗ(μ_s−σ_s²/2)ds)`.
   Build the progressive stochastic-integrand version and localization adapter using S3.4;
   prove existence by Itô and uniqueness by the stopped inverse integrating factor from
   S5.1/S5.4. Include S₀=0 and σ=0; positivity is asserted when S₀>0. No initial moment
   assumption is imposed for existence or uniqueness. For deterministic μ,σ and deterministic
   S₀>0, identify the Gaussian law of log S_t. For p>0 and E|S₀|^p<∞, with deterministic
   μ,σ and F₀-measurable S₀, prove
   `E|S_t|^p=E|S₀|^p exp(p∫₀ᵗμ_s ds+(p(p−1)/2)∫₀ᵗσ_s² ds)`.
   For progressive random μ,σ bounded on [0,T] by deterministic K_μ,K_σ≥0 and the
   same initial p-moment, prove for t≤T
   `E|S_t|^p≤E|S₀|^p exp((pK_μ+max(p(p−1),0)K_σ²/2)t)`
   using the true stochastic exponential of pσ and its conditional expectation at F₀.
   An adapted random σ does not by itself make its stochastic integral Gaussian. FinancialMathematics M0.1 and
   MarketImpact consume this generic theorem for their asset models; M0.4 owns pricing.
   Also construct Brownian bridges up to terminal time, radial Bessel for integer dimension≥2/positive start,
   inverse three-dimensional Bessel as a positive strict local martingale, hyperbolic solution
   `X_t=sinh(C+t+B_t)` solving
   `dX=(√(1+X²)+X/2)dt+√(1+X²)dB`, and Lamperti/Stratonovich transforms on intervals where inverse derivatives
   and initial values are valid. For the source equation
   `dY=f(Y)dX+f(Y)d[X]`, let X be a continuous local martingale, f∈C¹(ℝ),
   and first work on a usual basis; also export the raw-filtration adapter of S3.4.
   For every finite F₀-measurable initial Y₀, construct the unique maximal solution
   on the original probability space, up to explosion. Build the continuous-driver
   version of S9.2's Picard argument here using the S3 isometry/Doob bounds on small
   bracket-clock slices and localization of f and the initial state. Its drift clock
   is [X], not Lebesgue time. Prove compatibility under stopping and extension of the
   driver. For this particular scalar equation also prove nonexplosion for every
   f∈C¹(ℝ), without imposing linear growth: use the coercive C² function
   `V(y)=log(1+y²)`. Its bracket-clock drift is
   `LV=2y f(y)/(1+y²)+(1−y²)f(y)²/(1+y²)²`.
   For y²≥2, put u=f(y)/(1+y²) and prove `2yu+(1−y²)u²≤2`
   by completing the square. On a compact interval continuity of f bounds LV above,
   hence LV≤C globally. Stop additionally at [X]=n and |Y|=R; Itô and the
   martingale expectation give the exit-probability bound with denominator log(1+R²).
   First restrict to each F₀-event {|Y₀|≤m}, so no initial moment is assumed.
   Let R→∞, then m,n→∞, using [X]_T<∞ a.s. for every finite T. Conclude the
   maximal solution is global on the driver's time domain. Inverse-chart exit remains
   a separate restriction on the g-representation, not explosion of Y.
   For the representation, take g∈C²(I) on an open interval I with `g′=f∘g`,
   F₀-measurable z₀∈I and `Y₀=g(z₀)`, and center X at X₀.
   Preserve this C¹ generality: it does not imply local Lipschitz continuity of `f′∘g`.
   On a branch with g′≠0, define Z=g⁻¹(Y) on the original space and apply Itô to get
   `Z_t=z₀+X_t−X₀+[X]_t−½∫₀ᵗf′(g(Z_s))d[X]_s` and Y=g(Z), until inverse-chart exit.
   Prove local pathwise uniqueness by transferring to Y, rather than assuming the
   transformed drift is locally Lipschitz. If g′ vanishes at the starting point,
   use uniqueness for `g′=f∘g` to identify its connected constant branch;
   the matching root `f(Y₀)=0` gives the constant Y solution. Treat this case separately.
   Use S7.2 DDS on X−X₀ only for the Brownian-clock representation. The original Y and Z
   have already been constructed; on a finite-clock product extension use their pullbacks,
   so no new solution is silently descended from the enlarged space. Prove the inverse-clock
   identities up to the available bracket horizon and constancy on flat clock intervals.
   In Brownian clock U=g⁻¹(V) satisfies `dU=dW+[1−½f′(g(U))]du`, where
   `dV=f(V)dW+f(V)du`. Then `K_u=U_u−W_u` satisfies the random ODE
   `K′_u=1−½f′(g(W_u+K_u))`, K₀=z₀. State its adaptedness and branch interval;
   the uniqueness obtained above is for the adapted stochastic solutions, not for every
   continuous driving path. Global existence requires nonexplosion, and the local
   formula is restricted to the common maximal interval and inverse-chart exits.
   For the arcsin–sech example, retain the source branch z<C and prove the global
   extension `g(z)=2 arctan(exp(z−C))`, agreeing with that branch and satisfying g′=sin g.
   Give both the stopped branch formula and the global-extension model with their initial ranges.
   For the scalar autonomous ODE `z′(t)=1−½tanh(C−z(t))`, define
   `F_C(z)=−(4/3)(C−z)−(2/3)log(2cosh(C−z)−sinh(C−z))`.
   Prove positivity of the logarithm's argument and
   `F_C′(z)=1/(1−½tanh(C−z))`, with `2/3<F_C′(z)<2`.
   Deduce that F_C is a strictly increasing smooth bijection of ℝ and that the unique global
   solution starting at z₀ is `z(t)=F_C⁻¹(t+F_C(z₀))`.
   For z₀<C its first hit of C is `F_C(C)−F_C(z₀)`, a finite positive time;
   the arcsin–sech branch representation therefore still has its stated interval.
   The Brownian-clock representation above uses the random ODE for K with W_u in
   its coefficient; the autonomous formula supplies the separate deterministic ODE target.
   In the arcsin–sech case, f′∘g is nonconstant on every open branch interval, so the
   failed `h(X,[X])` calculation rules out a C² function satisfying the displayed
   coefficient equations on an open state region. This obstruction is not asserted for
   arbitrary f: for f(y)=y in the exponential chart g=exp, the explicit
   `h(x,a)=z₀+x+a/2`, x=X−X₀, retains the initial chart value z₀. It does not prove impossibility
   of every representation for a particular driver or initial state.
   Include this explicit linear system for independent standard Brownian coordinates A,B:
   `dX=(X+Y)dt+t dA+dB`, `dY=Ydt−t dB`, `(X₀,Y₀)=(C₁,C₂)∈ℝ²`.
   Prove on every finite horizon
   `Y_t=eᵗ(C₂−∫₀ᵗs e⁻ˢdB_s)` and
   `X_t=eᵗ(C₁+tC₂+∫₀ᵗs e⁻ˢdA_s+∫₀ᵗ[1−s(t−s)]e⁻ˢdB_s)`.
   Use the integrating-factor identity `∫₀ᵗs e⁻ˢdB_s=C₂−e⁻ᵗY_t` and
   prove the deterministic-kernel stochastic-Fubini step on finite horizons.
   Derive `E[Y_t]=C₂eᵗ` and `E[X_t]=(C₁+tC₂)eᵗ`, with actual finite second
   moments of the deterministic-kernel integrals. For the hyperbolic example,
   require centered B₀=0 and C=arsinh(X₀); state F₀-measurability and the
   corresponding moment conditions separately from pathwise existence.
   For inverse three-dimensional Bessel started at a fixed deterministic x≠0, prove finite
   second moments and a uniform-in-time L² bound depending on x, and prove that no deterministic
   pathwise bound holds. Distinguish L²-boundedness from a bounded local martingale;
   the latter is a true martingale under S2.4's adaptation hypotheses.

   **S9.4a radial Bessel processes and their kernels.** For every integer d≥2 and
   deterministic r>0, construct the unique global positive strong solution of
   `dR_t=((d−1)/(2R_t))dt+dW_t`, `R_0=r`. Work first on annuli `(ε,A)` with
   S9.2's local Lipschitz construction. Prove nonattainment of 0 using the stopped
   harmonic scale functions log r for d=2 and r^(2−d) for d>2; use the R²
   Lyapunov estimate to exclude finite explosion. Local pathwise uniqueness and
   these exit estimates give global uniqueness. For d-dimensional standard Brownian motion B started at zero and deterministic x≠0,
   prove the radial identification `R_t=‖x+B_t‖` and the stochastic-integral identity
   `W_t=Σ_i∫_0^t ((x+B_s)^i/‖x+B_s‖)dB_s^i`.
   Use S3's selected strongly progressive stochastic integral for W, retaining its literal
   strong adaptation and common-null continuity. Compute all cross brackets, prove
   `[W]_t=t` and W₀=0, and apply S5.5's adapted original-process Lévy characterization
   on the same filtration; adaptation comes from this construction. The nonhitting proof precedes use of
   the singular coefficients. Prove strong Markov, Brownian scaling and generator
   `Lf(r)=f''(r)/2+(d−1)f'(r)/(2r)` on smooth compactly supported functions in
   `(0,∞)`, with the stopped Itô/martingale identity. Derive the radial strong Markov property by applying
   S6.1 to vector Brownian motion and the norm map; use orthogonal invariance of standard vector
   Brownian motion to show the conditional radial future law depends on the present vector only
   through its norm. Then identify the radial transition law with
   the S9.2 radial SDE using annular pathwise uniqueness, S9.3's Yamada–Watanabe
   implication from strong existence and pathwise uniqueness to uniqueness in law, and
   nonattainment/nonexplosion to pass from annuli to the global process. Do not defer this
   identification to S9.5 or S10.1.

   The modified Bessel function is StandardDistributions' `Real.besselI` (§8.1), consumed
   on orders ν>−1 and positive arguments: its positive series
   `I_ν(z)=(z/2)^ν Σ_(k≥0) (z²/4)^k/(k! Γ(k+ν+1))`, convergence, positivity, joint
   continuity and measurability, the derivative identity `I_ν'=I_(ν+1)+(ν/z)I_ν`, and the
   adjacent-order recurrence, used here at order ν+1 in the form
   `I_ν−I_(ν+2)=2(ν+1)I_(ν+1)/z`. The sphere measure is the unnormalized
   `volume.toSphere` with total mass `2π^(d/2)/Γ(d/2)` (StandardDistributions §12.1), and
   the spherical integral identity
   `∫_(S^(d−1)) exp(z θ₁)dS=(2π)^(d/2) z^(1−d/2) I_(d/2−1)(z)` for d≥2 and z>0 is the
   von Mises–Fisher normalizer identity of StandardDistributions §12.2 at the unit
   direction θ₁. This milestone uses only these positive-argument facts; it needs no
   complex-order or complex-argument Bessel theory. On top of them prove, for ν≥0 and
   z>0, that `z ↦ I_ν(z)` is smooth and satisfies the modified Bessel equation
   `z²I_ν''+zI_ν'−(z²+ν²)I_ν=0`: differentiate the derivative identity, rewrite
   `I_(ν+1)'` by the derivative identity at order ν+1, and eliminate `I_(ν+2)` and
   `I_(ν+1)` with the recurrence and the derivative identity; only orders ν, ν+1, ν+2,
   all in the supplier's range ν>−1, occur (DLMF 10.25.1, 10.29.1, 10.29.2).
   *Needs:* StandardDistributions §8.1, §12.1, §12.2.

   Put ν=d/2−1. For t,r,y>0 define the Lebesgue transition density
   `p_t(r,y)=(y/t)(y/r)^ν exp(−(r²+y²)/(2t)) I_ν(ry/t)`.
   Derive it by pushing the d-dimensional Gaussian law through the norm and
   integrating the angular variable using the spherical identity. Construct the
   probability kernels on `(0,∞)`, prove measurability, nonnegativity, total mass
   1, and Chapman–Kolmogorov, and identify them with the preceding strong
   solution's transition laws. At t=0 the kernel is δ_r. Prove scaling and
   weak convergence to δ_r as t↓0. Check the d=2 formula with I₀ and the d=3
   formula using `I_(1/2)(z)=sqrt(2/(πz)) sinh z`. In d=3 also evaluate
   `E_r[1/R_t]=(2Φ(r/√t)−1)/r<1/r` for t>0, where Φ is the standard normal
   CDF from S6.2; together with Itô this identifies 1/R as a positive strict
   local martingale. The kernels, their Chapman–Kolmogorov law, the half-integer
   closed form and the inverse-radius expectation are owned here; the function
   `Real.besselI` and its series, recurrence and sphere-integral API are owned by
   StandardDistributions.

### 9.5 solution maps and flows

Under S9.1's global Lipschitz/linear-growth hypotheses (Karatzas–Shreve, §5.2; Kunita,
   Chapters 3–4 for the flows),
   construct jointly measurable nonanticipating dependence on time/start/noise, Lp stability
   under its stated moment hypotheses, and the restart identity by pathwise uniqueness and
   the post-stopping Brownian increments from S6.1. Localize this construction in S9.2's
   nonexplosive locally Lipschitz regimes. These measurable maps and restart identities do
   not require spatial differentiability. For each k≥1, spatial `C_b^(k+1)` coefficients, continuous in time with
   uniform bounds on finite time intervals, construct C^k solution flows and their variational SDEs,
   invertibility under explicit global completeness/nonexplosion conditions, and smooth-map
   coordinate compatibility through S5. Translation flow is the basic acceptance case.
   Combine these flows with S6.7's two-sided Wiener shift to construct measurable
   skew-product examples, proving the cocycle law with the shifted noise.

### 9.6 numerical supplier

Euler–Maruyama recurrences and continuous interpolants on
   declared deterministic meshes, Gaussian increment independence and measurability. Under
   global Lipschitz/linear growth, time bound
   `‖b(t,x)−b(s,x)‖+‖σ(t,x)−σ(s,x)‖_HS≤C(1+‖x‖)|t−s|^(1/2)`
   and ξ∈L² prove strong mean-square order ½
   uniformly over finite horizons; give localized consistency/convergence under local hypotheses
   without asserting a global rate. For spatial `C_b^4` drift/diffusion and `C_b^4` test
   functions, with time C¹ coefficients and uniformly bounded mixed derivatives through
   those orders on finite horizons, prove weak order 1 by the generator expansion
   (Talay–Tubaro, Theorem 1, stated there under (H1): `C^∞` coefficients with bounded
   derivatives of every order; the finite-order weak Taylor convergence theorem is
   Kloeden–Platen, §14.5), using S10.3's `C^(1,2)` backward solution for `C_b^4` data as the
   expansion's regularity input: the one-step error involves the backward solution's
   spatial derivatives through order 4. Expose the error constants and finite-horizon regime. Multiplicative Euler need not preserve positivity, so logarithmic
   finance consumers use a positivity-preserving scheme or proved truncation/good-event control.
   Model-specific nonlinear PDE schemes and statistical market calibration remain the consumer's
   work, not unexplained consequences of generic Euler convergence.

### Examples

The scalar Ornstein–Uhlenbeck and geometric Brownian equations of §9.4 and the translation
flow of §9.5 are the acceptance examples; the three Checks of §9.1 pin the solution notion.

### Dependencies

*Needs:* Layers 3–5 and 7 for integral estimates, Itô and changes of measure; Layer 6.1 for strong Markov in the Bessel examples; StandardDistributions §§8.1 and 12.1–12.2 for Bessel/sphere normalizers. Maximal solutions and measurable solution maps are constructed in §§9.2–9.5.

## Layer 10: Diffusions, generators and probabilistic PDEs

### 10.1 kernels and Markov theory

Construct SDE solution-law kernels measurable in
   initial state (Karatzas–Shreve, §5.4, for well-posedness and the strong Markov property of
   solution laws), transition/Chapman–Kolmogorov identities, independent initial mixtures,
   autonomous Markov semigroups and time-inhomogeneous two-parameter evolution kernels,
   strong Markov in the well-posed nonexplosive S9 regimes. For strong solutions use S9.5's
   measurable nonanticipating solution/restart map, S9.1–S9.2 uniqueness and S6.1's post-stopping
   Brownian increments. For S9.3's weak-law regimes, prove that the conditional restarted
   process is a weak solution with the stopped initial state, then identify its law by S9.3's
   uniqueness in law and conditional compatibility. Supply stopping-time approximation with
   the applicable stability and measurability hypotheses. The martingale-problem formulation is constructed
   separately in S10.2.
   Use native ProbabilityTheory.Kernel and IsMarkovKernel for transition laws.
   Use ZeroAtInftyContinuousMap V ℝ for the C₀ Banach space and the
   OneParameterSemigroups Part A StronglyContinuousSemigroup, with its LinearPMap
   generator and shared resolvent R(λ,A), for the autonomous Feller action.
   Feller continuity under global Lipschitz coefficients using S9 stability. For C₀
   preservation prove the compact-escape condition `P_x(X_t∈K)→0` as x leaves every compact
   set, for each compact K; bounded drift/diffusion is a sufficient target regime. Prove strong
   continuity in the C₀ sup norm under those bounds, and construct killed/stopped kernels on
   domains with their Feller conditions. Consume generic kernel and semigroup structures; do not call every diffusion
   semigroup C₀ without verifying its function space and norm continuity.

### 10.2 generators and martingale problems

Following Karatzas–Shreve, §5.4, and Revuz–Yor, Chapter VII, §1, define
   `Lf=⟨b,Df⟩+½trace(σσ*D²f)` on its declared smooth test domain and prove
   `f(X_t)−f(X₀)−∫Lf(X_s)ds` local martingale, integrable Dynkin identities and stopped
   occupation formulas. A solution of the martingale problem for `L` is a law on
   `C([0,∞);ℝ^d)` under which `f(X_t)−f(X₀)−∫_0^t Lf(X_s)ds` is a martingale of the natural
   filtration for every `f ∈ C_c^∞`; the problem is well posed when there is exactly one solution
   from every initial law. This form is for coefficients that are deterministic Borel functions of
   `(t, x)`, locally bounded in time and space; when they depend on `t`, the test functions are
   `f ∈ C_c^∞` of `(t, x)`, `Lf` includes `∂_t f`, and solutions start at every time `s`. For these
   coefficients prove the equivalence of weak SDE laws with this
   martingale problem, for existence and for uniqueness in law (Ethier–Kurtz, Corollary 5.3.4,
   p. 295). For S9's progressive coefficients, only the local-martingale property of
   `f(X_t)−f(X₀)−∫Lf(X_s)ds` is claimed: the state alone need not be Markov. For the reverse
   direction consume the unique finite-dimensional Moore–Penrose inverse σ⁺ from
   OperatorTheory/PolarDecomposition PD-C19–PD-C27. Prove Borel measurability of
   A↦A⁺, including rank changes, by identifying that existing inverse with the
   pointwise regularized limit `A⁺=lim_(k→∞) A*(AA*+(k+1)⁻¹Id)⁻¹`.
   Derive from PD-C19 that `AA⁺` and `A⁺A` are the orthogonal projections onto `ran A`
   and `(ker A)⊥` (they are self-adjoint idempotents, and `AA⁺A=A`, `A⁺AA⁺=A⁺` fix their
   ranges); the supplier states no projection identity. Then prove the measurable
   matrix-process substitutions needed for stochastic integration. Check
   `A=diag(2,0)`, where `A⁺=diag(1/2,0)` and both range projections are
   `diag(1,0)`; `A=0`, where its inverse and range projection are zero; and
   invertible A, where `A⁺=A⁻¹`. The independent noise acts on the complementary
   noise-space projection `Id−σ⁺σ`. With these comparisons construct the driving
   Brownian motion from the coordinate local martingale plus independent
   noise on an extension. Retain the coordinate martingale's literal strong adaptation,
   use S3's selected progressive integrals against it, and prove that these remain strongly
   adapted in the extended filtration. Prove common-null continuity, the zero start and
   all matrix brackets of the reconstructed noise before using S5.5's vector Lévy
   characterization. A bare-locality input first uses S5.5's predictable-version interface;
   do not claim the arbitrary raw representative is adapted. Rank-changing/degenerate σ must
   not be treated as invertible. Prove conditional-law measurability and strong-Markov
   well-posedness: in the deterministic coefficient regimes where S9 gives, from every starting
   time and initial law, a global weak solution (S9.1, S9.3, or S9.2 with its nonexplosion
   criteria) and uniqueness in law, prove through the equivalence with weak SDE laws that this
   problem is well posed, that `x ↦ P_x` is measurable and that the solutions are strong Markov.
   Local Lipschitz continuity alone does not suffice:
   for `b(x)=x²`, `σ=0` and `X₀=1` the solution `1/(1−t)` explodes at time `1`.
   For autonomous bounded spatial C_b^4 coefficients prove that C_c^∞ is a
   core for the C₀ Feller generator. Use OneParameterSemigroups Part A's single
   StronglyContinuousSemigroup/LinearPMap generator and resolvent API, including
   the native resolvent API. State and prove here the exact equivalence for this generator: for λ in the resolvent set and linear D≤A.domain, density of (λI−A)(D) is equivalent to graph-norm density of D, expressed by density inside native A.graph.
   The shared bounded resolvent is continuous into that graph via
   A(Ry)=λRy−y. This roadmap proves the diffusion-specific dense-range premise.
   Construct smooth-data resolvents using flow
   derivative bounds, approximate with cutoffs/mollifiers in graph norm, and prove
   dense resolvent range. Identify the generator with the closure of L in this regime;
   no such identification is inferred for other coefficients without their own core proof.
   For the SC Brownian reference process `W_r`, identify the C₀ Feller generator as the closure of
   `(1/2)Δ` on `C_c^∞`, using the heat-semigroup law and this core theorem.
   Time-inhomogeneous coefficients use the two-parameter evolution family, not an autonomous
   C₀ semigroup. The forward equation for solution-law measures is proved in weak/distribution form by
   Itô plus Fubini and compactly supported smooth tests. For bounded spatial C_b^4
   coefficients continuous in time, S9.5 flow derivatives and dominated differentiation
   construct the backward C^(1,2) solution for C_b^4 terminal data; prove the time
   derivative using the Markov/difference-quotient argument, not a missing PDE theorem.

*Needs:* §3.3 for the selected progressive integrals; Layer 5 for Itô's formula, with §5.5
for the vector Lévy characterization and the predictable-version interface; Layers 4.3, 6 and 9;
10.1; OneParameterSemigroups Part A; OperatorTheory/PolarDecomposition PD-C19–PD-C27.

**Checks.**

- For Brownian motion (b=0, σ=1 in dimension 1) `L x²=1`, matching `E[B_t²]=t`; the
  probabilists' factor ½ is pinned, and `Lf=f″` would give 2.
- Every constant is annihilated, `L1=0`, so `f(X_t)−f(X₀)−∫Lf(X_s)ds` vanishes for constant f.
- For the Ornstein–Uhlenbeck equation `dX=−λX dt+σdB`, `L x=−λx` and `L x²=−2λx²+σ²`,
  consistent with `d/dt E[X_t]=−λE[X_t]` and `d/dt E[X_t²]=−2λE[X_t²]+σ²`.

### 10.3 Feynman–Kac

Write
   `L_tu=⟨b(t,x),∇u⟩+(1/2)tr(σ(t,x)σ(t,x)*D²u)` and fix the backward
   terminal-value convention `∂_t u+L_tu+q(t,x)u+f(t,x)=0`, `u(T,x)=φ(x)`.
   Prove, for the solution X started from x at time t,
   `u(t,x)=E_(t,x)[exp(∫_t^T q(r,X_r)dr)φ(X_T)
     +∫_t^T exp(∫_t^s q(r,X_r)dr)f(s,X_s)ds]`.
   Killing by V≥0 means q=−V. The stated headline is `feynmanKac_scalar`, the scalar
   bounded case (Karatzas–Shreve, Theorem 5.7.6): for a strong solution X started at the
   point x under S9.1's finite-horizon Lipschitz and growth constants, bounded Borel q and
   bounded `u∈C²(ℝ×ℝ)` with bounded `∂ₓu` solving `∂ₜu+b∂ₓu+½σ²∂ₓₓu+qu=0` on [0,T]×ℝ,
   `u(0,x)=E[exp(∫₀ᵀq(s,X_s)ds)u(T,X_T)]`. Apply Itô to `exp(∫₀ᵗq)u(t,X_t)`: its drift is
   the left side of the equation, and its Brownian integrand `exp(∫q)σ(t,X_t)∂ₓu` lies in
   `L²(dt×P)` by the linear-growth moment bounds, so the integral is a true martingale and
   expectations at 0 and T agree. Check with `b=0`, `σ=1`, `q=½`, `u=sin x`: the equation
   reads `−½sin x+½sin x=0` and `E[e^{T/2}sin(x+B_T)]=e^{T/2}e^{−T/2}sin x=sin x`; with the
   sign of q reversed the right side is `e^{−T}sin x`, so the weight `exp(+∫q)` is pinned.
   At T=0 both sides are `u(0,x)`. Use the stochastic product rule for representation
   and uniqueness for
   `u∈C^{1,2}([0,T)×ℝ^d)∩C([0,T]×ℝ^d)` with its prescribed terminal data,
   bounded or uniformly polynomial growth and the corresponding S9 moments. Bounded signed potential
   is allowed on finite horizons by exponential bounds; unbounded/sign-indefinite potentials
   require named exponential-integrability/UI hypotheses. Prove the converse regularity/existence
   statement here for spatial C_b^4 drift/diffusion/potential/source and terminal data,
   with uniform finite-horizon bounds and continuous time dependence, using S9.5 flow
   derivatives and the S10.2 Markov time-derivative argument. This constructs C^(1,2)
   regularity without requiring ellipticity. For the polynomial-growth representation
   theorem, a supplied C^(1,2) solution and the proved moment/UI bounds remain hypotheses;
   smoothness of an arbitrary expectation is not inferred. Deterministic PDE supplies
   only its explicitly specified harmonic/elliptic/weak-parabolic tools.

### 10.4 stopped Schrödinger/Dirichlet

For relatively compact open E with closure inside D,
   bounded Borel q and ψ∈C²(D), derive the stopped identity for `½Δψ+qψ=0` a.e., using the
   zero-occupation spatial-null-set theorem. Stopped Brownian coordinates are local martingales,
   not finite variation. For the representation on D assume separately
   `ψ∈C²(D)∩C(D̄)` bounded and the stated terminal-weight integrability/UI.
   Prove exhaustion exit times increase to τ_D by path continuity and compact containment;
   no Dirichlet regularity is needed for this representation of the supplied ψ.
   Retain the bounded-potential gauge criterion. For bounded connected open D⊂ℝ^d,
   d≥1, and bounded Borel q, define on D̄
   `g(x)=E^x exp(∫₀^(τ_D^+)q(B_s)ds)`, with `τ_D^+=inf{t>0:B_t∉D}`.
   On interior starts this equals the ordinary exit-time gauge. Prove finiteness at one
   interior point implies `sup_(x∈D̄)g(x)<∞`. Construct the strong-Markov decomposition,
   small-domain exponential estimates and Harnack chaining, then prove the bound on the
   entire closure, including irregular boundary points. Prove the d=1 bounded-interval
   case separately with its strong-Markov/Dirichlet interval estimates.
   Use Chung–Rao, [*Feynman–Kac Functional and the Schrödinger Equation*](https://link.springer.com/chapter/10.1007/978-1-4612-3938-3_1),
   Seminar on Stochastic Processes 1981, pp.1–29, as the ordinary-gauge proof reference.
   Chung's [1985 article](https://www.numdam.org/item/SPS_1985__19__496_0/)
   gives the ordinary statement and a conditional-gauge development; its conditional
   proof is not the proof of the ordinary theorem. For disconnected open sets apply
   the criterion component by component. Boundary continuity is a separate conclusion
   under Dirichlet regularity; no boundary regularity is assumed for the bound.
   State the target precisely: for fixed `x∈D`, bounded Borel `q`, bounded Borel `ψ`, and every family of stopping times `σ_i≤τ_D` (including compact-exhaustion exits), prove the random variables `exp(∫₀^{σ_i}q(B_s)ds)ψ(B_{σ_i})` are uniformly integrable whenever the exit-weight `exp(∫₀^{τ_D}q(B_s)ds)` is integrable under `P^x`; the proof below gives the domination.
   Prove this uniform integrability by the following conditional-expectation domination.
   An enclosing ball gives `sup_x E^xτ_D≤C_D`; Jensen gives
   `g≥c=exp(−‖q‖∞C_D)>0` on D. For the UI argument define the separate
   auxiliary function ĝ=g on D and ĝ=1 on ∂D; the same c satisfies c≤1.
   This does not identify the genuine boundary gauge at an irregular boundary point with 1.
   Strong Markov identifies `e(t∧τ_D)ĝ(B_(t∧τ_D))` with `E^x[e(τ_D)|F_t]`,
   `e(t)=exp(∫₀^t q(B_s)ds)`. Thus for bounded ψ,
   `|e(t∧τ_D)ψ(B_(t∧τ_D))|≤‖ψ‖∞ c⁻¹ E^x[e(τ_D)|F_t]`.
   Use native uniform integrability of the conditional expectations of one integrable
   variable and norm domination. The same argument applies to stopped times and compact
   exhaustions, using conditional expectation at their stopping σ-fields and actual
   exit-time convergence; continuity of ψ on the exit closure identifies the boundary value.
   Terminal integrability at a fixed starting point suffices for this domination there;
   the gauge theorem transfers finiteness between starting points. Also retain the direct
   sufficient bound `E exp(‖q⁺‖∞τ_D)<∞`. Connect to harmonic Kakutani and PDE’s
   deterministic elliptic uniqueness and heat equations. This roadmap's
   Feynman–Kac target owns the bounded-potential stochastic representation;
   PDE's dispersive Schrödinger estimates are a separate interface.

### Examples

For standard Brownian motion, the generator sends x² to 1 because half its second derivative is 1. For a constant potential q=2 and payoff 1 at time T, the Feynman–Kac value is exp(2(T−t)); killing at rate 2 instead gives exp(−2(T−t)).

### Dependencies

*Needs:* Layers 4.3, 6 and 9 for moment bounds, restart and SDE laws; OneParameterSemigroups Part A for closed generator/resolvent theory and PDE Lanes C/F for deterministic Dirichlet/parabolic inputs. The stochastic generator and martingale-problem identification is built in §10.2.

## Worked examples: mathematical corrections

The page labels below refer to MATH5695 in References. These are mathematical targets
and counterexamples, stated independently of any transcription.

| Page locator | Mathematical target or counterexample |
|---|---|
| 1, 185 | For a walk with p=1,q=0 and time index starting at 1, (q/p)^ξₙ is constantly 0; its stopped expectation is 0. Gambler's-ruin sampling with expectation 1 requires 0<p<1. The fair exit probability is s/(r+s). |
| 17 | The ordinary submartingale assertion for ‖X_t‖ᵖ requires finite pth moments for p≥1; a nonnegative extended conditional inequality is a different assertion. |
| 98 | Under a density change Q with terminal density ρ, E^Q f equals E^P[ρf] under the stated integrability hypotheses. |
| 100 | For drift b(x)=αx, c=max(α,0) gives αx²≤c(1+x²); α=3,x=1 refutes c=1. |
| 102 | A centered Gaussian increment of variance Δt has sixth moment 15(Δt)³. The Brownian left-rectangle integral error on an equal mesh has variance T³/(3n²). |
| 111 | For finite measures and C⊆D, μ(C)≤μ(D), with strictness exactly when μ(D∖C)>0. |
| 112 | On a one-atom probability space, f_n=n satisfies uniform small-set absolute continuity but has L¹ norm n; a uniform L¹ bound is needed for the UI converse. |
| 117, 119–123 | Derive dyadic conditional approximation from generating sigma algebras, retain the Doob L² inequality, use the buy-low/hold upcrossing strategy, and include both integrability assumptions in conditional Jensen. |
| 130 | Strong Markov conditions on the stopped sigma algebra with the event {τ<∞} where needed; no standalone stopping-time factor multiplies the event indicator. |
| 148, 178, 235 | Distinguish truncated endpoint sums from sums containing an overshooting increment. Prove the left/right-endpoint difference estimate in §4.2 before using its convergence. |
| 151–153 | Absolute continuity supports FTC; continuous a.e. differentiability with integrable derivative alone does not. The Cantor function has derivative 0 a.e. and endpoint increment 1. |
| 157 | At fixed n the ±1 walk has finite range; a value k requires (n+k)/2 positive steps. For n=3,k=1 this count is 2. |
| 161–163 | Usual conditions include completed ambient measure, null sets at time zero and right continuity; natural-filtration right continuity requires proof. |
| 165 | For three-dimensional Brownian start x≠0, split E[1/‖x+B_t‖] at radius R: the bounds are O(R²t^(−3/2)) and 1/R, giving limit 0 as t→∞ then R→∞. |
| 168, 173 | Local martingales need not be L². For the exponential L² claim in §5.4 require its L² initial value and finite E∫Z²d[M] on each finite horizon. |
| 175 | The original-process Lévy conclusion retains literal strong adaptation; bare locality yields a selected predictable indistinguishable version. |
| 176 | In dimension d, Lebesgue-null spatial sets have zero Brownian occupation by d-dimensional transition densities. Stopped Brownian coordinates are local martingales. |
| 184 | The finite-lot conditional-mean example below has error at most 5/N, with the stated dollar scaling. |
| 186 | Real-time stopping requires the hitting/debut arguments in §0.4; a general stopping time can have uncountable range. |
| 204, 229 | {α∧β≤t} is a union. Stopped L² bounds include the initial value or apply to centered increments. |
| 210, 231, 233, 242 | E[(B_t²−B_s²)²]=4s(t−s)+3(t−s)². At s=1,t=2 this is 7, while E[(B₂−B₁)⁴]=3. Conditional moment estimates use a specified process and filtration. |
| 224 | Predictable step heights measured at t_j occupy (t_j,t_(j+1)], with the F₀ value specified at zero. |
| 246, 268–269 | FinancialMathematics M0.4 owns pricing; §§6.2 and 9.4 supply Gaussian payoff and GBM identities with their stated drifts and densities. |
| 247 | Exit from a proper open subset of ℝ is finite a.s.: a missing point bounds the exit time by a one-dimensional level-hitting time. |
| 252 | Reflection changes both the start x and target a to −x and −a; level-hitting laws depend on |a−x|. |
| 262–263 | For T_h(ω)=ω+h, its pushforward has the positive Gaussian cross term; inverse translation has the negative cross term. |
| 264–265 | If g′=f∘g, the transformed drift is f(Y), not Y in general. A BV-driven term is absolutely continuous only with the additional AC hypothesis on its driver. |

## Worked examples

The formalized examples are part of the scope, not substitutes for the preceding APIs.
Each example below is an explicit target with the stated hypotheses, proved through the
corresponding API.

- For independent integrable real X,Y, prove integrability of XY and
  `E[XY]=E[X]E[Y]`. Under L² hypotheses this gives zero covariance. Prove the
  nonconverse using X uniform on {-1,0,1} and Y=X²: covariance is zero, whereas
  `P(X=0,Y=0)=1/3≠P(X=0)P(Y=0)=1/9`.

- Prove the remaining measure/integration acceptance examples of physical
  pp194–195. For bounded half-open intervals [a,b), a≤b, show length b−a
  is a well-defined finitely additive content on their finite-union ring,
  then prove countable additivity via compact inner approximations and
  finite subcovers. Identify its extension with native Lebesgue measure.
  For finite-valued nondecreasing F:ℝ→ℝ, define the interval content
  ν_F([a,b))=F(b)−F(a), prove its finite-union representation independence,
  and prove it is a premeasure iff F is left-continuous. Obtain the locally
  finite Borel measure by extension and prove the disjoint-interval sum
  identity whenever their union is [a,b). Pin this half-open convention;
  the source does not supply signed/general-variation hypotheses.
  For the point mass δ₀, consume countable additivity and prove the integral
  evaluation at zero. For extended-real f, under absolute-integrability and
  finite-a.e. conventions, integrability is equivalent to finiteness of f(0);
  all other values lie in a δ₀-null set. Give the real-valued native integral
  specialization with its actual measurability/integrability hypotheses.

  For α>0 and x>0 set
  f_k(x)=Σ_(n=1)^k e^(−nx)cos(nx²)/n^α. Use the extended nonnegative sum
  g(x)=Σ_(n≥1)e^(−nx)/n^α and MCT to prove
  ∫_0^∞g=Σ_(n≥1)n^(−1−α)<∞. Prove absolute series convergence for x>0
  by exponential decay, then apply |f_k|≤g and DCT to its limit. Work with
  a finite-a.e. real representative of g; the value at the null singleton
  x=0 need not be finite or the series limit there. For the following
  source DCT exercise, prove that any measurable sequence with
  |f_n(x)|≤e^(−x²) and f_n(x)→0 off {x:cos x=0} has integrals tending
  to zero. Prove countability/nullity of that exceptional set. The solutions
  supply these hypotheses but no formula for f_n; the question sheet jumps
  from printed p1 to p3, so no guessed sequence is part of this target.

  Define f(x)=sin x/x for x≠0 and f(0)=1. Prove
  ∫_(kπ)^((k+1)π)|f|≥2/((k+1)π), k∈ℕ, and use MCT for the cutoffs
  |f|1_[0,(k+1)π) to get ∫_0^∞|f|=∞. Separately prove its improper
  symmetric integral converges, using the near-zero mean-value bound and
  integration by parts with the integrable tail bound 1/x². Prove continuous
  functions on compact intervals integrable by uniform-continuity step
  approximations, and for nonnegative continuous functions on (a,b) prove
  integrability iff the two one-sided improper integrals at a,b are finite.
  Classify 1/x on (0,1] as nonintegrable, x^(−1/2) there with integral2,
  and the function equal to 1 for |x|≤1 and 1/|x| outside as nonintegrable
  on ℝ. Identify 1/[x(ln x−1)²] on (0,1] with the logarithmic example below,
  with integral1 and no Lp membership for p>1. For any measure space, an
  integrable dominator for a family implies the source's UI tail condition;
  on finite-measure spaces a uniformly bounded measurable family satisfies
  it. Retain the separate uniform-L¹ hypothesis in the finite-measure
  small-set converse below.

- Measure/probability exercises consume existing foundations. For probability
  measures μ,ν and positive integers m, Sellke’s RN variational proof
  pp108–110 gets the maximizer of `V(f)=2∫f dν−∫f²dμ` on `0≤f≤m`, identified with the truncated RN density (value m on the singular set)
  and essentially unique for μ+ν, consuming existing RN. Also formalize the
  inserted proof's connecting lemmas: the midpoint identity gives an L²-Cauchy
  maximizing sequence; summable Chebyshev bounds and Borel–Cantelli give its
  μ-a.e. limit. Define the candidate by the pointwise limsup, bounded by m,
  so bounded convergence applies to its μ-square integral and reverse Fatou
  to its ν-linear integral without assuming ν≪μ. Prove attainment. For
  `C_m={f_m<m}`, use two-sided indicator variations on sets bounded away
  from both endpoints and exhaust the interior. At the lower facet `{f_m=0}`,
  positive one-sided variations force ν to vanish; include this step to cover
  all of C_m. On `D_m={f_m=m}`, negative one-sided variations give
  `ν(E)≥mμ(E)`. For `A_m=C_m\⋃_{i<m}C_i` and `D=⋂_mD_m`, prove
  the disjoint partition, `μ(D)=0` from `μ(D_m)≤1/m`, and the
  countable-sum decomposition for every measurable E. These reproduce the
  variational proof using existing measure theory, without a second RN API.
  Prove the variation/Stieltjes and elementary conditional-model adapters, finite
  counting-ring extension and regular-content σ-additivity specified here. On (0,1]
  with Lebesgue measure, prove `f(x)=1/(x log(e/x)²)` is integrable with integral 1,
  while f∉Lp for every real p>1. For any measure space, prove that the uniform
  tail-integral UI condition implies `sup_f ∫_(B_n)|f| dµ→0` whenever B_n decreases
  to ∅ and µ(B₁)<∞: split at a fixed level c and use
  `∫_(B_n)|f|≤cµ(B_n)+∫_{|f|>c}|f|`. On finite measure spaces, prove the converse
  after adjoining uniform L¹ boundedness. A one-atom family f_n=n refutes the bare
  converse; do not impose that extra bound on the general-measure forward implication.
  The regular-content target is precise: for a metric space X, a ring R of subsets and
  a finitely additive µ:R→[0,∞), assume that for every A∈R and ε>0 there are compact
  K and B∈R with B⊆K⊆A and µ(A\B)<ε. Prove continuity from above at the empty set
  for decreasing sequences in R, hence countable additivity whenever their union lies
  in R. Use summably small approximation errors and the finite-intersection property
  of compact sets. K need not belong to R; retain the separate inner set B.
  For finite-subset counting-ring data `μ(A)=Σ_(n∈A)a_n`, `a_n≥0`,
  construct the native atomic measure `Σ_n a_n δ_n` on all subsets of ℕ.
  Its extension is finite, equivalently real-valued on every subset, exactly
  when `Σ_n a_n<∞`; the extended-nonnegative-valued measure exists also
  for divergent sums. Retain the real-valued-extension condition from the exercise.
  For the elementary independence/uncorrelated distinction, consume native
  `IndepFun.integrable_mul` and `IndepFun.integral_mul_eq_mul_integral` from
  `Mathlib.Probability.Independence.Integration`: independent integrable real X,Y
  have integrable product and `E[XY]=E[X]E[Y]`. For the L² formulation use the
  native covariance/variance vocabulary and its actual moment hypotheses.
  Prove the converse fails on the uniform probability on `Fin 3`: take X with
  successive values −1,0,1 and Y=X². Prove their finite second moments,
  `E[X]=0`, `E[Y]=2/3` and `E[XY]=0`, hence zero covariance. The events
  `{X=0}` and `{Y=0}` coincide and have probability 1/3, whereas the product
  of their probabilities is 1/9, so X,Y are dependent. This is an explicit
  finite-law example using the existing independence API, not a new predicate.
  For the infinite fair-coin example use `Ω=ℕ→Fin 2` with the native
  `Measure.infinitePi` of the uniform two-point laws. For every finite set I of
  distinct coordinates and assignment e:I→Fin 2, prove the cylinder probability
  `P{ω:∀i∈I,ω(i)=e(i)}=2^(−|I|)`, including I empty. Use native
  `Measure.infinitePi_pi`, `Measure.infinitePi_cylinder` and
  `iIndepFun_infinitePi` with their probability/measurability hypotheses.
  Distinguish elementary fixed-outcome cylinders, which are not an algebra,
  from arbitrary finite-coordinate inverse images, which form the cylinder algebra.
  Derive the finite-union formula by disjoint refinement to a common coordinate set,
  prove it independent of the presentation, and identify its countably additive
  content with the restriction of the native product probability. Prove uniqueness
  of its extension to the product sigma algebra using its generating cylinders.
  Consume the native product-measure construction rather than reimplement it;
  independent products and arbitrary consistent finite-dimensional laws are
  distinct constructions, the latter having the stated S1.1 hypotheses.
  Cantor-staircase composition
  with `√u sin(1/u)` disproves the source's continuous+a.e.derivative⇒BV claim; AC implies BV.
  Preserve the countable-exception alternative: for continuous real f on [a,b], a≤b,
  a countable S and an interval-integrable derivative g satisfying
  `HasDerivAt f (g x) x` for every `x∈(a,b)\S`, use native
  `MeasureTheory.integral_eq_of_hasDerivAt_off_countable_of_le` from
  `Mathlib.MeasureTheory.Integral.DivergenceTheorem` on every subinterval.
  Thus `f(x)−f(a)=∫ₐˣg`; absolute continuity follows from native
  `IntervalIntegrable.absolutelyContinuousOnInterval_intervalIntegral`,
  and `AbsolutelyContinuousOnInterval.boundedVariationOn` gives BV.
  Obtain `Var_[a,b](f)≤∫ₐᵇ|g|` by summing this identity over each partition.
  Countability concerns the set of points where differentiation may fail;
  replacing it by an arbitrary null set does not justify the conclusion.
  Prove ordinary oscillatory infinite variation; conditional share mean
  `1/(2 log2)−1/4` in the following model: x is uniform on [0,1], conditionally on x,
  y is uniform on [0,1−x], s=1−x−y and B={x≤1/2,y≤1/2}; prove
  `P(B)=(log2)/2`, `E[s1_B]=1/4−(log2)/8`, and the displayed `E[s|B]`.
  Quantify the source p.184 small-share approximation in a declared sequential finite-lot
  model. Let D>0 be the dollar scale and N≥2 an even integer. Choose I uniformly from
  {0,…,N}; conditionally on I=i choose J uniformly from {0,…,N−i}. Put x=I/N,
  y=J/N and condition on A_N={I≤N/2,J≤N/2}. With
  `H_N=Σ_(k=N/2+1)^(N+1) 1/k`, prove
  `E[1−x−y | A_N]=(1/2+1/N)/H_N−1/4−1/N` and
  `|E[1−x−y | A_N]−(1/(2 log2)−1/4)|≤5/N`.
  Derive these by finite conditional sums and `log2≤H_N≤log2+1/N`, retaining the
  nonuniform joint weights `1/((N+1)(N−i+1))`. Multiplication by D gives an absolute
  dollar error at most 5D/N, five share lots. The grid rule specifies the sampling law
  for this finite-lot model; changing that law changes the conditional expectation.
  As a separate model let x,y be independent uniform variables on [0,1/2], set
  s=1−x−y and prove E[s]=1/2. For independent ±1 increments with probabilities
  p,q>0, p+q=1, prove `(q/p)^(ξ_n)` is a martingale for the walk ξ starting at 0,
  including the constant case p=q; identify its actual natural filtration and integrability.
  Also prove conditional expectations on finite
  atoms, the unit square densities, uniform disk and reflection-symmetric maps.
  For Assignment1 Problem3 (source physical pages1 and11, with solutions on155
  and184), use its stated Lebesgue probability on [0,1], `ξ(x)=2x²` and `η(x)=(x−1/2)²`. Prove
  `E[ξ|σ(η)](x)=x²+(1−x)²=2η(x)+1/2` a.s., using reflection
  invariance of the measure and testing on σ(η). Establish measurability
  by the displayed factor through η; extend the integral identity from
  a generating π-system by measure uniqueness. These are the source's own model
  choices, including its stated law of ξ.
  Give the following conditional-model acceptance formulas. All [0,1] examples use
  Lebesgue probability; values on null boundary fibers are chosen measurably and are
  asserted only a.e. Each answer must be measurable for σ(η) and satisfy the
  defining integral identity on that σ-field, using native conditional expectation.

  | Model | Required conditional mean |
  | --- | --- |
  | `ξ(x)=2x²`, η=1,2,0 respectively on the three successive intervals of length 1/3 | `2/27`, `14/27`, `38/27` on those three atoms |
  | Integrable ξ, constant η | `E[ξ]` |
  | `ξ=1_A`, `η=1_B`, `0<P(B)<1` | `P(A∩B)/P(B)` on B and `P(A∩Bᶜ)/P(Bᶜ)` off B |
  | `ξ(x)=2x²`, η=2 on [0,1/2], η=x above 1/2 | `1/6` on the first atom, `2x²` on the identity part |
  | Joint density `x+y` on the unit square | `(2+3η)/(3+6η)` |
  | Joint density `(3/2)(x²+y²)` on the unit square | `(3+6η²)/(4+12η²)` |
  | Normalized uniform area on the unit disk, ξ=x, η=y | `E[ξ²|η]=(1−η²)/3` |
  | Integrable ξ on [0,1], `η(x)=x(1−x)` | `(ξ(x)+ξ(1−x))/2` |

  Give a separate tent-map example on Borel ℝ: set η(x)=min(x,1−x) on
  [0,1] and zero outside, let P be any Borel probability and ξ any P-integrable
  real function. Use native `stronglyMeasurable_condExp` and
  `StronglyMeasurable.exists_eq_measurable_comp` in
  `Mathlib.MeasureTheory.Function.FactorsThrough` to construct a Borel g with
  the chosen version `E[ξ|σ(η)]=g∘η`. Prove that this representative is symmetric
  under x↦1−x on [0,1] and constant on ℝ∖[0,1]; other versions agree P-a.e.
  No reflection invariance of P is required. These declared data specify the
  structural example without assigning a value to the source's unspecified ξ.

  For the discrete-η tower exercise, sum the conditional integral identities over
  its countable fibers and recover `E[E[ξ|η]]=E[ξ]`. For a joint density f and
  integrable first coordinate, prove the general quotient
  `E[ξ|η]=∫x f(x,η)dx / ∫f(x,η)dx` wherever the marginal is finite and positive;
  set a measurable value on the exceptional marginal-zero or infinite set and prove that it is η-law null.
  Prove numerator integrability by signed Fubini. In the disk calculation use its
  vertical slices and marginal `2√(1−y²)/π`. For the reflection formula prove the
  invariant average factors measurably through η, rather than infer σ(η)-measurability
  from symmetry without that argument. For ξ∈L², consume native conditional-L²
  projection onto the closed subspace of G-measurable classes; prove its conditional
  integral characterization by testing orthogonality against `1_A`, A∈G.
  For the coin example, declare independent Bernoulli indicators H₁₀,H₂₀,H₅₀
  with parameters p₁₀,p₂₀,p₅₀, set `ξ=10H₁₀+20H₂₀+50H₅₀` and
  `η=10H₁₀+20H₂₀`, and prove `E[ξ|σ(η)]=η+50p₅₀` a.s. With
  p₅₀=1/2 recover 25,35,45,55 on positive-probability fibers; conditional
  values on null fibers are not uniquely prescribed. This is a declared
  reconstruction of the example's inherited setup. Prove bounded
  gambler's ruin probabilities with 0<p<1. For the fair walk, compute
  the hitting probability directly by stopping its bounded position
  martingale, then compare with the algebraic limit of the biased formula;
  taking that formula's parameter limit alone does not prove continuity
  of event probabilities between different walk laws. Prove the
  infinite-product setwise-limit counterexample: on {−1,1}^ℕ let P_p be the independent
  product law with P_p(ω_i=1)=p, and set `A={lim_n n⁻¹Σ_(i<n)ω_i=0}`.
  Prove `P_(1/2)(A)=1` and `P_p(A)=0` for p≠1/2 by the strong law; finite-cylinder
  probabilities converge as p→1/2 but the laws do not converge setwise on this A.
  These are connecting lemmas/examples, not new RN/Lp/conditional-expectation
  foundations. For the source p153 rule assigning each removed Cantor interval its
  right endpoint, prove that no continuous extension exists. At points inside
  `(1/3−2·3^{−n},1/3−3^{−n})`, n≥2, the assigned values tend to 1/3,
  whereas the value on the first gap `(1/3,2/3)` is 2/3. These two limits at
  1/3 contradict continuity, regardless of whether gap endpoints are included.
  Construct the continuous nondecreasing Cantor staircase c as the uniform
  limit of its piecewise-linear middle-third approximants, with uniform
  Cauchy bound O(2^(−n)), c(0)=0 and c(1)=1. Prove it is onto and constant
  on each removed interval. Use Mathlib's `cantorSet` and `preCantorSet n` carriers
  in `Mathlib/Topology/Instances/CantorSet`. Prove the nullity of `cantorSet`
  from the nth surviving cover of total length (2/3)^n.
  Use this c for the valid
  counterexample `h=f∘c`, `f(u)=√u sin(1/u)` for u>0 and f(0)=0. The function
  h is continuous and locally constant on every removed interval, so h′=0
  almost everywhere without an unjustified chain rule. Since c is onto and
  nondecreasing, pull back finite partitions to prove `Var(h)≥Var(f)=∞`;
  the alternating extrema `u_n=(π/2+nπ)^{−1}` prove the last divergence.

- Discrete maximal and upcrossing proof adapters consume native martingale
  definitions and crossing strategies. For a finite L² martingale and
  `M_n=max_{k≤n}|ξ_k|`, prove the first-crossing estimate
  `λP(M_n≥λ)≤E[|ξ_n|1_{M_n≥λ}]` for λ>0. Tonelli's layer-cake identity
  and Cauchy–Schwarz give `E M_n²≤2E(|ξ_n|M_n)≤2‖ξ_n‖₂‖M_n‖₂`,
  hence `E M_n²≤4E|ξ_n|²`; justify finite second moments before dividing,
  including the zero-norm case. The middle comparison is an inequality:
  the constant martingale 1 gives layer-cake value 1 and comparison value 2.
  For an integrable supermartingale and a<b, use the predictable strategy
  `α_k∈{0,1}` that buys below a and sells above b. Its gain
  `S_n=Σ_{k<n}α_k(ξ_{k+1}−ξ_k)` has expectation at most zero and satisfies
  `S_n≥(b−a)U_n[a,b]−(ξ_n−a)^−` pathwise. Prove the terminal-index bound
  `(b−a)E U_n[a,b]≤E((ξ_n−a)^−)` and its uniform consequence
  `≤sup_k E|ξ_k|+|a|`; no normalization of Eξ₀ is required.
  Use Mathlib's `upcrossingStrat` and `upcrossingsBefore`, proving the finite
  endpoint-counting comparison and the gain inequality. The native
  `Submartingale.mul_integral_upcrossingsBefore_le_integral_pos_part` has
  a submartingale/positive-part statement; it is not this supermartingale
  negative-part theorem without the stated adapter. Obtain the supermartingale
  gain expectation from the bounded predictable transform of −ξ. For the
  convergence theorem, combine finite rational upcrossings with Fatou's
  bound on `liminf |ξ_n|` to exclude infinite limits and obtain an integrable
  a.s. limit. Uniform L¹ boundedness alone does not give L¹ convergence.
  For `f_n→f` in L¹, choose a subsequence with errors at most `2^{−k}`;
  the triangle inequality bounds the sum of consecutive L¹ differences by
  `Σ_k(2^{−k}+2^{−(k+1)})<∞`. Tonelli gives a.e. absolute summability,
  and convergence in probability identifies its pointwise limit with f.
  For integrable ξ and increasing F_n, prove the conditional family
  `E[ξ|F_n]` uniformly integrable and its a.e./L¹ limit equal to
  `E[ξ|F_∞]`, where `F_∞=σ(⋃_nF_n)`. Equality of this limit to ξ requires
  F_∞-measurability up to null sets. Do not impose UI as an extra hypothesis
  on an already specified integrable conditional family.
- For a fixed deterministic vanishing-mesh partition sequence on [0,T], T>0,
  let D be the union of its left endpoints and `H_t=1_D(t)`. Prove H is
  bounded and predictable, `∫H dB=0` by the isometry, while every left-point
  sum equals `B_T−B₀`. The corresponding H-weighted quadratic sum equals
  the unweighted Brownian quadratic sum and converges in probability to T,
  while `∫H d[B]=0`. Thus bounded predictable integrands alone do not
  justify either displayed left-sum limit. Keep the continuous-integrand
  partition theorem of S4.2 and the regularity hypotheses of S5.3 explicit.
- Prove the S2.3 doubling strategy's signed-tail failure, S0.5's nonpredictable two-outcome
  time, S0.2's lagged-step predictability, S3.2's accumulated-energy localizer and S3.1's
  predictable-rectangle mass identities. For terminal conditional convergence prove the
  supremum-field measurable terminal-value identity of S2.2. For arbitrary initial value
  prove the centered stopped-increment martingale identities of S2.4.
- For the explicit simple-value approximation in the B² integrand example, define
  `φ_k(x)=Σ_(j=0)^(2^(2k)−1)(j/2^k)²1_[j/2^k,(j+1)/2^k)(|x|)`.
  Prove these are finite Borel simple functions with `0≤φ_k(x)↑x²`. For each fixed
  time partition, use `φ_k(B_(t_j))` on `(t_j,t_(j+1)]` to construct predictable
  simple integrands and prove their L²(dt×P) convergence to the B² left-step
  integrand using the fourth Gaussian moment. Then pass the time mesh to zero.
- Prove the cubic integral `∫₀ᵀB_s²dB_s=B_T³/3−∫₀ᵀB_sds` from its elementary
  four-term step expansion: the telescoping cubic term, the negative left Riemann
  sum, the negative centered weighted quadratic-increment sum, and the negative
  one-third cubic-increment sum. Prove each L² limit. For equal mesh Δ=T/n,
  `E|Σ_i∫_{t_i}^{t_{i+1}}(B_{t_i}−B_t)dt|²=T³/(3n²)` and
  `E|Σ_i(ΔB_i)³|²=15T³/n²`; the latter contributes `5T³/(3n²)` after its
  one-third prefactor is squared. Prove the weighted quadratic-increment second
  moment `2Σ_i t_iΔ²`. Also prove `E((B_t²−B_s²)²)=4s(t−s)+3(t−s)²`, so the
  integrated L² error of the step approximation to B² on the same uniform grid
  is T³/n. These are distinct error quantities; for a centered Gaussian of variance v
  the sixth moment is `15v³`. Prove the exact identities
  as well as convergence.
- Level exits/hitting transforms, stationary OU, the supplied 2×2 matrix SDE and its expectations,
  the hyperbolic transform, h(t)=t² translation and the restricted nonlinear Lamperti example
  test S5–S10. GBM drift changes are exported. The precise Gaussian payoff interface is S6.2's
  truncated-exponential identity
  `E_x[exp(αB_t−α²t/2)1_{B_t<a}]=exp(αx)Φ((a−x−αt)/√t)` for t>0 and α∈ℝ;
  identify it by that formula and the CDF `cdf (gaussianReal 0 1)`. FinancialMathematics M0.4
  and MarketImpact consume the shared payoff interface in Exact supplier contracts, including this truncated-exponential identity (using reflection/complements for the upper-tail call event)
  in addition to the full Gaussian expectation, so the discounted call/put derivation has an
  explicit stochastic-calculus interface.
  The source's Black–Scholes and feedback-model application belongs to FinancialMathematics;
   the course's μ=r=0 calculation is not a correction to the source theorem.
- Prove S6.4's harmonic/exit identities, S6.5's Hardy/Brownian maximal comparisons,
  S6.6's reflected-motion/occupation identities and S6.7's Wiener-shift cocycle/mixing laws.
  Diagrams, CAS output,
  historical program-trading claims and simulated volatility percentages are not universal
  theorem statements. The financial consumer records its experiment/data assumptions and
  uses the numerical and probabilistic contracts proved here.

## Downstream consumers

MarkovProcesses uses §§1.2 and 2.2–2.4 (Wiener measure, regularization,
optional sampling and local martingales); its §6.9 identifies §10.2's martingale problem with
its general martingale problem on `D([0,∞);E)`, and its §§7.5 and 10.1 take well-posed diffusion
problems as hypotheses.
FinancialMathematics M0.1 uses the progressive-coefficient linear SDE in §9.4;
M0.4 uses §6.2's full and truncated Gaussian exponential expectations. Its call/put
results retain positive volatility, spot, strike and remaining maturity, while the
zero-volatility asset remains an instance of the generic linear SDE. MarketImpact
uses these financial contracts. OptimalTransport §13C item 12 constructs its own
Brownian reference `R^ε_r` and consumes nothing here; §1.2's comparison of the half-line
Wiener laws with that reference is this roadmap's, not a dependency of OptimalTransport.

Several roadmaps consume the time-`ℝ≥0` statements of the general sections, which therefore
keep them as specializations of GeneralTheoryOfProcesses and SemimartingaleIntegration.
PointProcessLikelihood §3.1 uses the stopping times of §0.4, and PointProcessLikelihood §3.2
the counting-process dictionary, the dual predictable projections and the Doléans-measure
uniqueness of §2.5, whose general form is GeneralTheoryOfProcesses §4.6.
PositiveSelfSimilarMarkovProcesses uses the open-set hitting times and stopping σ-algebras of
§0.4 and the bounded-time sampling of §2.3, and SpectrallyPositiveLevyProcesses the same
sampling. FinancialMathematics uses versions and progressive measurability (§0.2), Doob's
inequality and the martingale property of local martingales of class DL (§2.2), the integrals
of §§3.2–3.4, the decomposition of continuous semimartingales (§§4.1, 4.3) and Itô's formula
with the product rule (§5.1); DysonBrownianMotion and MarketImpact use §§3.2–3.4, the brackets
of §§4.1–4.3 and §5.1.

## Scope and ownership

This roadmap owns stochastic calculus on time `[0,∞)` for Brownian motion, continuous local
martingales and finite-dimensional diffusions: Wiener construction, the Brownian Itô integral,
continuous brackets and the Burkholder–Davis–Gundy inequalities, Itô's formula for continuous
semimartingales on open domains, Stratonovich integrals, stochastic exponentials, Lévy's
characterization, Brownian path theory, changes of measure and SDEs.
[GeneralTheoryOfProcesses](../GeneralTheoryOfProcesses/README.md) owns the general theory of
processes on a general time set: predictable times, section theorems, simple processes and
their elementary integral, martingales, localization, local martingales, classes D and DL,
Doob–Meyer, finite variation, Stieltjes integrals, projections and compensators.
[SemimartingaleIntegration](../SemimartingaleIntegration/README.md) owns the integral against
semimartingales, square-integrable martingales and ⟨M⟩, the brackets [X] and Itô's formula
with jumps. The general sections of Layers 0 and 2–5 state the case `ℝ≥0` of these two
roadmaps where this roadmap needs it, and the general targets that they do not contain: the
progressive modification and the optional-predictable comparison of §0.2, the continuous-time
convergence theorems and the class-DL criterion for local martingales of §2.2, the
continuous-filtration characterization (§2.5), stochastic Fubini and the pathwise product rule
(§3.5), and the raw-filtration adapters of §§2.4 and 4.1. Its jump example is the homogeneous Poisson
counting process, owned here in §0.6: the filtration-relative definition, existence,
path regularization, jump times and waiting times, and (in Layers 2–4) its compensated
martingales, counting-process compensator and brackets. MarkovChainsAndRenewal Layers 4 and 7
own exponential renewal processes and the natural-history connections with Poisson processes,
and nothing is consumed from them; the filtration here is arbitrary. General point processes,
random measures and Poisson processes on general spaces are outside this roadmap.
OrthogonalL2Bases Part D supplies Gaussian tensor bases. StandardDistributions §§8.1, 12.1–12.2 supplies the Bessel/sphere distribution
identities. PDE Lanes C12 and C15 supply deterministic mean-value and subharmonic theory,
OneParameterSemigroups Part A supplies C₀ generators and resolvents, and
DifferentialGeometry §0.3 supplies differentials and pullbacks. The precise declarations
consumed at the pins are recorded in Exact supplier contracts.

Mathlib owns the vocabulary of measures, filtrations, native locality and Brownian laws;
Tau Ceti's implemented submean inequality is used without a second construction. Stochastic
chain rules, finite-measure harmonic boundary adapters and stochastic generator identification
remain here. FinancialMathematics M0.1–M0.4 owns trading, assets and pricing; MarketImpact owns
feedback market models. OptimalTransport §13C item 12 constructs its own finite-horizon
Brownian path law `R^ε_r` on `C([0,1];ℝⁿ)` and owns its scaled reference and
reciprocal-process/entropy theory; §1.2 here proves how the half-line Wiener laws restrict
and scale to that law, and no dependency from OptimalTransport to this roadmap is asserted.
General SPDEs and infinite-dimensional noise are outside this finite-dimensional roadmap.

## Exact supplier contracts

Consume the following native APIs and supplier construction targets. A roadmap contract specifies
work to build; only the entries explicitly identified as native assert an implemented declaration.

- [OperatorTheory/PolarDecomposition](../OperatorTheory/PolarDecomposition/README.md)
  PD-C19–PD-C27 supplies the finite-dimensional Moore–Penrose inverse `A⁺`, the four
  Penrose equations, its uniqueness, adjoint compatibility and the injective, surjective
  and invertible cases; it states no range-projection identity. S10.2 consumes this
  inverse, derives from PD-C19 that `AA⁺` and `A⁺A` are the orthogonal projections onto
  `ran A` and `(ker A)⊥` (self-adjoint idempotents whose ranges are fixed by `AA⁺A = A`
  and `A⁺AA⁺ = A⁺`), and owns its Borel dependence on varying matrices, the regularized
  approximation and the stochastic reconstruction, including rank changes.
- Measure theory already supplies `Measure`, `Measure.map`, `withDensity`, RN and Lebesgue
  decomposition, product measures, kernels/disintegration, completion, Bochner integration,
  Fubini/Tonelli and convergence theorems. `MemLp`, `Lp`, `UniformIntegrable`,
  `TendstoInMeasure`, conditional expectation including `condExpL2`, orthogonal projection,
  tower/order/contraction and independence/tail zero–one are existing foundations.
  `MeasureTheory.tendsto_ae_condExp_iInf` in
  `TauCeti/Probability/Martingale/Convergence.lean` supplies reverse-martingale convergence.
  `TauCeti.Probability.centralMoment_id_two_mul_gaussianReal` in
  `TauCeti/Probability/Distributions/Gaussian/Moments.lean` supplies even Gaussian moments,
  including the sixth moment. Completed/OrthogonalL2Bases Part D already supplies
  `TauCeti.gaussianHermitePiBasis` from
  `TauCeti/Probability/Distributions/Gaussian/Hermite/Pi/Basis.lean`, the generic
  `TauCeti.piHilbertBasis` from `TauCeti/Analysis/InnerProductSpace/L2/Pi.lean`, and the finite-product
  Hilbert-basis construction; consume those APIs rather than rebuilding a Gaussian product
  basis. S6.1 owns only the normalized Brownian-increment-law pullback, finite-grid
  sigma-field L² isometry, and dyadic density adapters.
- Native [`BoundedVariationOn.vectorMeasure`](https://github.com/leanprover-community/mathlib4/blob/6b7abb3c7686292736be2955bd3eb9ebf63b456a/Mathlib/MeasureTheory/VectorMeasure/BoundedVariation.lean)
  supplies a finite-variation vector measure from a globally BV function, with interval,
  singleton and variation formulas. Native [`VectorMeasure.integral`](https://github.com/leanprover-community/mathlib4/blob/6b7abb3c7686292736be2955bd3eb9ebf63b456a/Mathlib/MeasureTheory/VectorMeasure/Integral.lean)
  integrates against vector measures through a continuous bilinear pairing; its domain is L¹
  of the variation measure. The native [BV integration-by-parts API](https://github.com/leanprover-community/mathlib4/blob/6b7abb3c7686292736be2955bd3eb9ebf63b456a/Mathlib/MeasureTheory/VectorMeasure/IntegrationByParts.lean)
  supplies the left-/right-limit formulas. GeneralTheoryOfProcesses §0.3 and §4.1 build the
  Stieltjes measures without `DenselyOrdered` and the pathwise integral, and S0.0 the
  finite-horizon and endpoint adapters. GeneralTheoryOfProcesses §4.3 gives the measurability of
  random Stieltjes measures and SemimartingaleIntegration §5.4 the agreement with stochastic
  integration, which S3.5 uses.
- `Probability/BrownianMotion/{GaussianProjectiveFamily,Basic}.lean` supplies
  `BrownianReal.projectiveFamily`, its projectivity, `IsPreBrownianReal`, `IsBrownianReal`,
  Gaussian laws/covariances, independent increments, signs/scaling/shifts and deterministic
  past–future independence. The inverse-process law theorem is pre-Brownian; S1.4
  constructs its continuous inversion dictionary and infinity limit.
- Countable projective existence is already
  `TauCeti.Measure.exists_isProjectiveLimit_nat` and `exists_isProjectiveLimit_of_countable`.
  Mathlib's `Kernel.trajMeasure` and `TauCeti.Probability.markovChainLaw` give
  Ionescu–Tulcea/Markov-chain construction. Use them. General arbitrary-index extension is
  built only as its own named theorem in S1; it is not required to delay the countable-rational
  Brownian construction.
- Filtration/right-continuous hull, adapted/progressive/predictable definitions, stopping sigma
  algebra, `stoppedProcess`, `stoppedValue`, `hittingAfter`/`hittingBtwn` and localization
  framework already exist. Native `IsStronglyProgressive.stoppedProcess` assumes a strongly
  progressive input and a stopping time, with a pseudometrizable time index and the ambient
  order/topology hypotheses. The native hitting-time stopping theorems assume a countable,
  conditionally complete linearly ordered, well-founded time index, an adapted process and
  a measurable target. Real-time hitting/debut is the additional theory in S0. Native
  predictable-to-strongly-progressive conversion uses its linear-order, bottom, measurable
  open-set and order-closed-topology hypotheses.
- General-index martingale definitions and discrete upcrossings, convergence, maximal
  inequalities and optional sampling exist. Countable-range optional sampling is useful for
  dyadic approximation. Versions requiring countable index or locally finite order do not
  already prove arbitrary real-time sampling. `Integrable.tendsto_ae_condExp` requires
  measurability in the supremum sigma algebra; the unrestricted limit is conditional
  expectation onto that sigma algebra.
- [StandardDistributions](../StandardDistributions/README.md) owns scalar Gaussian/Poisson/
  exponential/CDF and distribution families, the modified Bessel function `Real.besselI`
  with its series, recurrence and positivity API (§8.1), the sphere surface mass (§12.1)
  and the spherical exponential integral as the von Mises–Fisher normalizer (§12.2). Add connecting Gaussian moment/path-integral
  lemmas here, not duplicate law definitions.
- Mathlib's `poissonMeasure` in `Probability/Distributions/Poisson/Basic.lean` supplies the
  Poisson laws on `ℕ`, with `poissonMeasure_conv_poissonMeasure` (convolution adds rates) and
  `IndepFun.hasLaw_add_map_cast_poissonMeasure` (independent real-valued Poisson variables add
  to a Poisson variable). StandardDistributions Layer 1 supplies the Poisson mean and variance
  `r`, and Layer 2 the Poisson-tail identity `P(X>n)=G_{n+1}(r)` with the regularized lower
  incomplete gamma function. S0.6 owns the filtration-relative homogeneous Poisson counting
  process built on these laws, its existence through Tau Ceti's countable projective-limit
  theorem, its regularization, jump times and waiting-time law; S2.1, S2.5, S3.5 and S4.4 own
  its martingales, compensator, pathwise integral and brackets. A Poisson marginal law alone
  does not imply adaptation to an external filtration or independence of future increments.
- [PDE](../PDE/README.md) owns deterministic elliptic/parabolic regularity, Dirichlet,
  maximum principles and heat kernels. [OneParameterSemigroups](../../Completed/OneParameterSemigroups/README.md)
  owns generic C₀ generators/Hille–Yosida/resolvents; S10 supplies stochastic Markov/Feller
  and generator-identification theorems. [DifferentialGeometry](../DifferentialGeometry/README.md)
  supplies the smooth-map differential and coordinate-change interfaces consumed by S5.1 and
  the geometric S10 applications; SC owns the stochastic chain-rule and localization adapters.
  [OptimalTransport §13C](../OptimalTransport/README.md) item 12 constructs its own
  finite-path-space reference `R^ε_r` on `C([0,1];ℝⁿ)` with its transition density and
  generator, and owns disintegration, reciprocal-process and entropy/Schrödinger-bridge
  targets; it consumes nothing from this roadmap. S1.2 proves the comparison of its
  half-line Wiener laws with that reference by restriction and scaling.
  General SPDEs and infinite-dimensional noise are outside this finite-dimensional
  roadmap.

### From GeneralTheoryOfProcesses and SemimartingaleIntegration

[GeneralTheoryOfProcesses](../GeneralTheoryOfProcesses/README.md) and
[SemimartingaleIntegration](../SemimartingaleIntegration/README.md) work on a time set of the
conventions of GeneralTheoryOfProcesses, of which `ℝ≥0` is one. Their statements are used here at
that index, with Mathlib's usual conditions `[F.IsRightContinuous] [F.IsComplete P]`. Neither of
them needs a section of this roadmap.

- GeneralTheoryOfProcesses §0.3 and §4.1 (Stieltjes measures without density, the pathwise
  Stieltjes integral) for §0.0. GeneralTheoryOfProcesses §§1.1–1.10 (the predictable and
  optional σ-algebras, predictable times `IsPredictableTime`, announcing sequences
  `IsAnnouncingSequence` and `HasAnnouncingSequence`, the début and section theorems,
  foretellability, accessible and totally inaccessible times) for §§0.2, 0.4 and 0.5.
  GeneralTheoryOfProcesses §1.12 (simple processes `SimpleProcess` and the elementary integral
  `V ●[B] X`, which replace Tau Ceti's `ElementaryIntegrand`) for §3.2.
  GeneralTheoryOfProcesses §§2.1–2.7 (optional sampling, maximal inequalities, uniform
  integrability, càdlàg modifications, localization, local martingales `IsLocalMartingale`,
  classes D and DL) for §§2.2–2.4. GeneralTheoryOfProcesses §§3.1–3.4 (the Doob–Meyer
  decomposition, Doléans measures of increasing processes) for §§2.5 and 3.1.
  GeneralTheoryOfProcesses §§4.2–4.8 (processes of finite variation, the Stieltjes integral
  process, martingales at predictable times, compensators `IsPredictableCompensator` and their jumps) for
  §§2.5, 3.5, 4.1 and 4.3.
- SemimartingaleIntegration §§1.1–1.2 (martingale transforms, density of simple processes) for
  §§3.2–3.3. SemimartingaleIntegration §§2.1–2.5 (square-integrable martingales, the predictable
  quadratic variation `predQuadVariation`, the isometric integral `stochasticIntegralL2`) for
  §§2.5, 3.1, 3.3 and 4.4. SemimartingaleIntegration §§3.1–3.2 (semimartingales
  `IsSemimartingale`, special semimartingales) for §§3.4, 4.1, 4.3 and 5.3.
  SemimartingaleIntegration Layers 4–5 (the control-process integral and its uniqueness among
  extensions of the elementary integral, the Émery topology, the class `L(X)` and
  `semimartIntegral`, Mémin's theorem) for §§3.3–3.5. SemimartingaleIntegration Layer 8 (the
  brackets `semimartQuadVariation` and `semimartCovariation`, the continuous martingale part,
  the brackets of integrals) for §§3.3, 4.1–4.4 and 5.3. SemimartingaleIntegration Layer 9
  (Itô's formula) for §§5.1–5.2. SemimartingaleIntegration §1.1 (target 8) restates on simple
  processes the Tau Ceti Brownian-integral declarations that use `TauCeti.ElementaryIntegrand`.

### From Tau Ceti: submean inequality

`TauCeti.le_setAverage_ball_of_laplacian_nonneg` in
`TauCeti/Analysis/InnerProductSpace/Harmonic/MeanValue/Basic.lean` takes C² regularity
on a ball, continuity on its closed ball, a nonnegative Laplacian on the ball and a
strictly positive radius. It gives the center-to-ball-average inequality. The real
finite-dimensional inner-product, Borel and Haar-measure hypotheses are retained.
`TauCeti.SubharmonicOn` in `TauCeti/Analysis/InnerProductSpace/Harmonic/Subharmonic.lean`
means continuity and frequent positive small-radius submean inequalities; it does not
mean an extended-real upper-semicontinuous subharmonic function.

### External implementation designs

Shape ports to their source APIs and Mathlib's designs, preserve licenses/authors and record
immutable provenance. Inspect theorem hypotheses and axiom dependency closures before treating
an implementation as a supplier. Read the authors' public coordination threads; record the
port/adaptation boundaries in implementation documentation. Obtain the authors’ agreement
before integrating their code. If coordination is impossible, verify the copying/adaptation
license and discuss the plan on Lean Zulip before integration, as required by the repository
policy. These sources determine shape,
not timing: build the required proofs here and replace compatible portions with imports when
Mathlib supplies them.

- [BrownianMotion](https://github.com/RemyDegenne/brownian-motion) (Apache 2.0) contains
  Kolmogorov–Chentsov, continuous modifications, the Brownian and Wiener construction,
  filtered Brownian adapters, and the general theory of processes and the semimartingale
  integral that GeneralTheoryOfProcesses and SemimartingaleIntegration specify. The provenance
  sections of those two roadmaps list its files at commit
  `3d15729500be9c7306cd6afa050b24e05d0d98f5` and the rules for copying and crediting them;
  retain the file-level credits of its source headers.
- [MathFin](https://github.com/formal-applied-math/formal-mathfin), commit
  `c0180c8d354e479fd9b59c5eb0126c95c2750b42`, has Brownian predictable L² completion,
  genuine Itô CLMs/process constructors, finite-horizon bounded predictable Girsanov and a scalar
  short-time L² Picard fixed point. Port those proofs with exact filtration/representative
  adapters. Its C³ bounded-derivative limit theorem is not the final C²/local/vector formula,
  and its fixed point is not by itself a global pathwise SDE theorem. Source headers
  credit Raphael Coelho and specify Apache 2.0; verify the exact copied-file license.
- [MarkovProcess](https://github.com/scottnarmstrong/MarkovProcess), commit
  `666cda029098a1106914fc9fa7abd1727573284a`, has kernel/trajectory/Feller/restart/Dynkin
  constructions. Its strong Markov theorem uses the raw canonical filtration, and its
  `IsBrownianReal` is a project-specific predicate. Prove adapters to Mathlib's predicate and
  the required filtration, and verify the relevant dependency closure. Do not import challenge placeholders as proof. Headers credit Scott Armstrong
  and specify Apache 2.0; verify the copied-file license and preserve credits.
- The Mathlib Gaussian Cameron–Martin proposal, reviewed at mathlib4 commit
  `7282fd08af0c282368db7e08cd7635f3be769e85`, defines `cameronMartin`, `cmCoe`,
  `cmOfDual`, `cmOfBounded` and `map_add_cameronMartin_eq_withDensity`. Follow its Gaussian
  RKHS/translation shape. Its temporary total-variation lemmas in the singularity branch
  require real proofs or existing replacements. S8 owns the Wiener AC–L² identification and
  deterministic stochastic-integral coordinate, not a competing Gaussian RKHS convention.
- The Mathlib Brownian germ proposal, reviewed at mathlib4 commit
  `be99340ad561c51c674d8705ff559696736e057b`, informs the Brownian germ zero–one design.
  These proposal branches are design references; implement the missing germ and Gaussian
  translation APIs in Tau Ceti using their conventions. For collaboration and design
  discussion, consult the [Brownian project channel](https://leanprover.zulipchat.com/#narrow/channel/509433-Brownian-motion).

## References

- S. N. Ethier and T. G. Kurtz, *Markov Processes: Characterization and Convergence*, Wiley, 1986:
  Corollary 5.3.4, p. 295 (weak SDE laws and the martingale problem), for §10.2.

- Steven P. Lalley, [*Introduction to Brownian Motion*](https://galton.uchicago.edu/~lalley/Courses/383/BrownianMotion.pdf),
  Theorem 1 (existence), Theorem 5, p.13 (strong Markov), equation (32), p.16
  (reflection), and Theorem 7 (quadratic variation along nested partitions).
- Peter Mörters and Yuval Peres, [*Brownian Motion*](https://www.mi.uni-koeln.de/~moerters/book/book.pdf),
  Cambridge University Press (2010), author-page copy: Theorem 1.9 (time inversion),
  Corollary 1.11 (law of large numbers), Theorem 1.14 with Remark 1.18 and
  Exercise 1.7 (Lévy's modulus and its limit form), Theorem 1.27 (fixed-time
  nondifferentiability), Theorem 1.30 (nowhere differentiability), Theorem 1.38
  (Cameron–Martin on `C[0,1]`), Theorems 2.5 and 2.7 (independence from the right-continuous
  hull and Blumenthal's zero–one law), Corollary 2.26 (polarity of points), Theorems 3.18 and
  3.20 (annulus exit, recurrence and transience), Theorem 5.22 (Donsker's invariance principle)
  and Theorem 9.22 (double points).
- Martin Hairer, [*An Introduction to Stochastic PDEs*](https://arxiv.org/abs/0907.4178v2),
  arXiv:0907.4178v2, §4.2, Definition 4.26, Exercise 4.29 and Theorem 4.44 with its proof:
  the Cameron–Martin space of a Gaussian measure on a separable Banach space, its
  identification for Wiener measure, and the Cameron–Martin theorem, for §§8.1–8.2.
- Peter E. Kloeden and Eckhard Platen, *Numerical Solution of Stochastic Differential
  Equations*, Springer (1992), §14.5: finite-order weak Taylor convergence for §9.6.
- Volker Krätschmer and Mikhail Urusov, [*A general Kolmogorov–Chentsov type theorem on general metric spaces with applications to limit theorems for Banach-valued processes*](https://arxiv.org/abs/2107.13837v2),
  arXiv:2107.13837v2, Theorem 1.1 (metric-index continuity under covering and moment bounds).

- Fabrice Baudoin, [*Lecture 24: Burkholder–Davis–Gundy inequalities*](https://fabricebaudoin.blog/2012/09/28/lecture-24-burkholder-davis-gundy-inequalities/),
  for the continuous-martingale p>0 theorem (stated there as an unnumbered theorem) and
  its stochastic-calculus proof; Revuz–Yor, Chapter IV, §4, for the good-λ route.
  S4.3 owns the stopped-L²/good-λ construction and the required maximal estimates.
- Ioannis Karatzas and Steven E. Shreve, *Brownian Motion and Stochastic Calculus*, second
  edition, Springer GTM 113 (1991): Chapters 1–3 process/martingale/Brownian/integration
  (Lemma 2.9.4 time inversion, §3.2 the measure `μ_M`, Proposition 3.2.10 the integral's
  martingale and bracket properties, Theorem 3.3.16 Lévy's characterization),
  §3.4 martingale representation and DDS, §3.5 Girsanov/Novikov (Theorem 3.5.1, §3.5.C
  Brownian motion with drift), Chapter 5 SDEs/flows (Theorem 5.2.5 local Lipschitz
  uniqueness) and
  §5.7 PDE representation, Chapter 6 local time. The theorem hypotheses govern the targets.
- A. H. Dooley, *Pure Mathematics IV — Outline notes on Stochastic Differential
  Equations*, MATH5695, University of New South Wales, School of Mathematics,
  1995–1998; modifications by B. R. F. Jefferies, 2000–2001; copyright Dooley, 1998.
  Elementary probability, Brownian motion, stochastic integration and differential
  equations.
- Rémy Degenne, David Ledvinka, Étienne Marion and Peter Pfaffelhuber,
  [*Formalization of Brownian motion in Lean*](https://arxiv.org/html/2511.20118v2): constructive
  Gaussian/projective and covering-number Chentsov architecture and immutable code references.
- D. L. Burkholder, R. F. Gundy and M. L. Silverstein,
  [*A maximal function characterization of the class H^p*](https://doi.org/10.1090/S0002-9947-1971-0274767-6),
  Transactions AMS 157 (1971), §5, Theorems 1′ and 3′, pp.150–151: §6.5’s disk
  Hardy norm equivalence and Brownian/nontangential maximal distribution comparison.
- Daniel Revuz and Marc Yor, *Continuous Martingales and Brownian Motion*, third edition:
  continuous/local martingale calculus, stochastic exponentials, local time and Bessel examples.
- Stefanos Theodorakopoulos, [*New proofs to measurable, predictable and optional section theorems*](https://arxiv.org/html/2310.13086v2), arXiv:2310.13086v2 (2024), §§2–4: Souslin closure/strict-capacity approximation (Theorems 2.3–2.5), compact-fiber measurable sections (Lemma 3.5/Theorem 3.7), predictable paving and sections (Lemma 4.2/Theorem 4.4), and optional approximation/sections (Lemma 4.8/Theorem 4.9), for the section theorems used in §§0.2 and 0.5, which GeneralTheoryOfProcesses §§1.6–1.8 state.
- Philip Protter, *Stochastic Integration and Differential Equations*, second edition:
  Chapter I, §3 (the Poisson process) and §4 (Lévy processes), Chapter II, §§6–7 (quadratic
  variation, integration by parts and Itô's formula with jumps), Chapter III (compensators and
  Doob–Meyer), Chapter IV, §6 (stochastic Fubini) and Chapter V (existence and uniqueness,
  including locally Lipschitz coefficients up to an explosion time; §5, Fisk–Stratonovich
  integrals).
- Ludwig Arnold, *Random Dynamical Systems*, Springer Monographs in Mathematics (1998),
  Appendix A: the Wiener shift on two-sided Brownian paths as an ergodic metric dynamical
  system, for §6.7.
- Rafail Khasminskii, *Stochastic Stability of Differential Equations*, second edition,
  Springer (2012), Theorem 3.5: nonexplosion under a coercive C² Lyapunov function with
  `LV≤CV`, for §9.2.
- Seungsoo Lee, [*Finite Time Explosion of Stochastic Differential Equations: A survey into
  Khasminskii's Lyapunov Method and its Consistency with the Osgood Criterion*](https://arxiv.org/abs/2407.04834v1),
  arXiv:2407.04834v1 (2024), Theorem 2.2: the restatement of Khasminskii's Theorem 3.5 with
  its proof by Dynkin's formula, for §9.2.
- Hiroshi Kunita, *Stochastic Flows and Stochastic Differential Equations*: finite-dimensional
  differentiable solution flows and their exact smoothness/nonexplosion hypotheses.
- Denis Talay and Luciano Tubaro,
  [*Expansion of the global error for numerical schemes solving stochastic differential equations*](https://www-sop.inria.fr/members/Denis.Talay/fichiers-pdf/version-publiee-talay-tubaro-90.pdf):
  weak Euler expansion and derivative/moment proof architecture for S9.6. Its smooth
  coefficient hypothesis is not a claim that arbitrary measurable payoff has weak order 1.
- Source authors' immutable external code and public design discussions listed above are
  implementation references; their undeveloped predicates/holes are not mathematical axioms.

## Implementation provenance

The native PDE interfaces are pinned to Tau Ceti commit
`a91d3aafa8cd3e6bc33dfde0d7677ed0f1625039`:

- `TauCeti/Analysis/PDE/GreenFunction/Ball.lean` supplies the area-normalized ball kernel.
- `TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean` supplies the density integral and its harmonicity.
- `TauCeti/Analysis/InnerProductSpace/Laplacian/ParametricIntegral.lean` supplies differentiation
  and harmonicity under an integral with its weight, topology and differentiability hypotheses.
- `TauCeti/Analysis/InnerProductSpace/Harmonic/Subharmonic.lean` supplies continuous
  sub-mean-value functions, finite maxima and comparison; it is not an upper-semicontinuous
  extended-valued subharmonic theory.

The half-line time normalization is the explicit comap formula in Conventions; S3.1 proves
its finite-horizon restriction and predictable-trim identities.

The general sections of Layers 0 and 2–5 are implemented through GeneralTheoryOfProcesses and
SemimartingaleIntegration. Their sections *Implementation provenance: brownian-motion* list,
for each of their sections, the files of brownian-motion at commit
`3d15729500be9c7306cd6afa050b24e05d0d98f5`, which of them may be copied, and the attribution to
use.
