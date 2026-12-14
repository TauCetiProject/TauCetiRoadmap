# Zero-free regions and primes in short windows

This roadmap states the analytic number theory that the shorter route [ShortProof] to the Riemann hypothesis for
Dirichlet L-functions uses, in the forms in which it uses it. It is a background roadmap of the family `ShortGRH`. Its
results are classical in kind; several are stated for every Dirichlet character, primitive or not, with an explicit
uniformity in the modulus, and several are weaker than the published theorems and have shorter proofs.

The argument of the family has this shape. A one-sided upper bound for a weighted prime sum over a residue class gives a
half-plane free of zeros of Dirichlet L-functions; the bound comes from comparing an upper and a lower bound for the
covolume of a lattice of theta lifts (OneSidedPrimeSumBoundsAndAdmissibleData §§0.2, 6.1, 6.2). The results stated
here enter that argument, as [ShortProof] proves it, at four places.

- The criterion that turns the one-sided bound into a zero-free half-plane needs an auxiliary prime `d ≡ 7 (mod 8)` in
  a residue class such that no quadratic twist `ξ·(·/d)` of a character `ξ` of the modulus has a zero in a given box to
  the right of `1/2` (3.5). The choice of `d` rests on a weak zero-density count for these twists, proved with the theta
  series of a character (3.1, 3.2), zero detection by a smoothed mollifier (3.3) and a mean value over real characters
  for which the Pólya–Vinogradov inequality suffices (3.4). The criterion also uses Landau's theorem in one-sided form,
  which is taken from PositivityOfDirichletSeriesWithKernels §6.4 (b).
- The one-sided bound at a point `x` is completed by the prime number theorem for the remainder at a second, much larger
  cut-off, with every power of the logarithm saved. [ShortProof] proves it by a Tauberian theorem with a rate (2.1),
  fed by a zero-free region with a bound for the logarithmic derivative (1.4), which rests on a growth bound near
  `Re s = 1` (1.3); OneSidedPrimeSumBoundsAndAdmissibleData §6.2 derives it from the prime number theorem in
  arithmetic progressions with an error term at two fixed moduli (ZerosOfLFunctions §8.7).
- The construction of the data needs primes `≡ 1` modulo the powers `m^k` of a fixed modulus `m`, with logarithm in a
  prescribed window, uniformly in `k`. [ShortProof] takes them from 2.2, and so does
  OneSidedPrimeSumBoundsAndAdmissibleData §3.7.
- The passage from the half-plane to the critical line, and the trivial zeros of imprimitive characters, use the
  reflection of the zeros for every character (1.2).

The published theorems are the reference. Several statements here are weaker or cruder forms of them, in the shape in
which [ShortProof] proves them directly: the zero-free region of 1.4 is a weaker form of the classical zero-free
region and of the classical bound for the logarithmic derivative, the primes of 2.2 are a consequence of the
Siegel–Walfisz theorem, the prime number theorem that 2.1 gives at fixed moduli is a consequence of the prime number
theorem in arithmetic progressions with an error term, and the growth bound of 1.3, the reflection of 1.2 and the
transformation of 3.2 (a) are weaker forms of the convexity bound, the functional equation and the theta
transformation formula. Layer 4 states, for each of them, the published theorem that implies it, in the range and
with the constants that its sections give, with the general roadmap that states that theorem (ZerosOfLFunctions,
AnalyticNumberTheoryPartI, AnalyticNumberTheoryPartIII, ExplicitZetaBounds), and it says plainly what the
zero-density estimate of AnalyticNumberTheoryPartI §1.7 gives for the choice of `d` in 3.5: the choice for `β > 4/5`
only. The statements of Layers 1–3 are the forms that the route uses. One of them, 2.2 (b), is derived from the
expansion of the logarithmic derivative near the line one (RieszSumsOverPrimesAndExceptionalZeros §0.30b) and the
classical zero-free region (ZerosOfLFunctions §6.4), and the proof of 2.2 (c) uses it; the proofs of the others do not
pass through the published theorems.

Layer 1 treats the L-functions of all characters: the functions with the pole removed and the quadratic twists (1.1),
reflection (1.2), growth near `Re s = 1` (1.3) and the zero-free region (1.4). Layer 2 passes from zero-free regions
to primes: the Tauberian theorem (2.1) and primes in windows (2.2). Layer 3 gives the zero-density count for quadratic
twists and the choice of `d` (3.1–3.5). Layer 4 compares these statements with the standard theorems: the classical
zero-free region and bounds for the logarithmic derivative (4.1), the prime number theorem in arithmetic progressions
and the Siegel–Walfisz theorem (4.2), zero-density estimates (4.3), and the convexity bound, the functional equation
and the theta transformation (4.4).

## Conventions and notation

**Labels.** Every section that states something carries, under its heading, `*Origin:*` (one of `published:`,
`adapted from`, `particular to this proof:`, `this roadmap's own formulation:`, `definitions and conventions`) and
`*Method of the formal proof:*`, how [ShortProof] proves it. The last line of a section names where [ShortProof] proves
it, as `[ShortProof], path (declarations)`, with the path relative to its directory `src/`. The sections of Layer 4,
which [ShortProof] does not prove, carry `*Proof route:*` in place of the method line, a route for a contributor
resting on the sections it names, and no [ShortProof] line. Where a statement of Layers 1–3 is derived here from a
theorem of another roadmap (2.2 (b)), its `*Origin:*` names that theorem, and a `*Proof route:*` paragraph after the
method line gives the derivation from it; that derivation is the proof this roadmap asks for, and the method line
records how [ShortProof] proves the statement.

**Standard terms.** A paragraph beginning **In standard terms.**, after the statement of a section that other roadmaps
use, names the standard theorem of which the section, or what the route draws from it, is a case or a consequence, the
general roadmap section that owns that theorem, and the section of Layer 4 that makes the implication precise; where
the roadmap names no such theorem, or one that gives the section in part of its range only, the paragraph says so.

**Statements of the formal proof.** The hypotheses, ranges and constants of a target are those of [ShortProof]; where a
section states more, its last sentence says which case [ShortProof] proves. Numerals such as `10¹⁰`, `25`, `9δ` are those
of [ShortProof]; where a later section needs less, the section says so.

**Quantifiers.** "For all large `x`" means: there is `x₀` such that the property holds for every real `x ≥ x₀`. The
statement says on what `x₀` may depend.

**Characters.** A Dirichlet character `χ` modulo `q ≥ 1` takes complex values, with `χ(n) = 0` when `gcd(n, q) > 1`;
it may be imprimitive. `χ₀` is the principal character modulo `q`, and `χ̄` the conjugate character (Mathlib's `χ⁻¹`).
The parity of `χ` is the `j ∈ {0, 1}` with `χ(−1) = (−1)^j`. `L(s, χ)` is the L-function continued to `ℂ` (Mathlib
`DirichletCharacter.LFunction`): entire if `χ` is not principal, meromorphic with a single simple pole at `s = 1` if it
is. `Γ_ℝ(s) = π^{−s/2}Γ(s/2)`; the gamma factor of `χ` is `Γ_ℝ(s + j)`. The Gauss sum of `χ` is
`τ(χ) = Σ_{b mod q} χ(b)e^{2πib/q}`.

**Letters.** The letters `q`, `d`, `m` are general here. OneSidedPrimeSumBoundsAndAdmissibleData §0.2 applies 3.5 with
the modulus `q₀` of its parameters; and its §3.7 applies 2.2 with `m = q₀d`, as [ShortProof] does. [ShortProof]
applies 2.1 with 1.4 (c) for the characters modulo `q` and their twists by `(·/d)`, where `q` is `q₀` or `1` and `d`
is the prime of those parameters, for the prime number theorem that that roadmap's §6.2 uses.

### Table of symbols

| Symbol | Meaning | Defined |
|---|---|---|
| `q, χ, χ₀, χ̄, j` | a modulus; a Dirichlet character modulo `q`, primitive or not; the principal character; the conjugate character; the parity | Conventions |
| `L(s, χ), Γ_ℝ` | the continued L-function; `π^{−s/2}Γ(s/2)` | Conventions |
| `τ(χ)` | the Gauss sum `Σ_{b mod q} χ(b)e^{2πib/q}` | Conventions |
| `Λ, μ, φ` | the von Mangoldt, Möbius and Euler functions | standard |
| `E_χ` | `L(s, χ)` (Mathlib `DirichletCharacter.LFunction`), or the entire continuation of `(s − 1)L(s, χ)` when `χ` is principal (Mathlib `DirichletCharacter.LFunctionTrivChar₁`) | 1.1 |
| `f_χ` | `E_χ(s)`, or `E_χ(s)/s` when `χ` is principal; holomorphic on `Re s > 0` | 1.1 |
| `δ_χ` | `1` if `χ` is principal, `0` otherwise | 1.1 |
| `ξ·(·/d)` | for a character `ξ` modulo `q` and an odd prime `d`, the product of `ξ` and the Legendre character modulo `d` at level `qd`, `n ↦ ξ(n)(n/d)` | 1.1 |
| `l` | a logarithmic scale: the regions are `Re s ≥ 1 − l^{−a}` with `s` of modulus at most `e^l`, and the moduli are at most `e^l` | 1.3, 1.4 |
| `(a/b), n°` | the Jacobi symbol (Legendre symbol when `b` is prime); the odd part of an integer `n ≥ 1` | 3.1 |
| `w_j, θ_c, Γ_j` | the weight `x^j e^{−πx²}`; the theta series of a sequence `c`; `Γ_ℝ(s + j)/2`, the Mellin transform of `w_j` | 3.1 |
| `cμ, J_j(c, T)` | the sequence `n ↦ c(n)μ(n)`; the theta tail integral of `c` at `T` | 3.1 |
| `c₀, β₁` | the constant of the classical zero-free region of ZerosOfLFunctions §6.4; the exceptional zero of a real character, if it has one | 4.1 |
| `ν(β, H; X)` | the number of primes `d ≤ X` of the class of 3.5 that are bad for `(β, H)` | 4.3 |
| `ord_s, ε(χ)` | the order of vanishing at `s`; the root number `τ(χ)/(i^j√q)` of a primitive `χ` | 4.4 |

## Layer 1: L-functions of all Dirichlet characters

The later sections apply their bounds to all characters of a modulus at once, and to moduli that grow with the scale;
most of these characters are imprimitive. So the functions are taken with the pole of the principal character removed,
and every statement of this layer holds for imprimitive characters, with its uniformity in the modulus stated.

### 1.1 L-functions with the pole removed, and quadratic twists

*Origin:* definitions and conventions.

*Method of the formal proof:* the definitions split on whether `χ` is principal; for `χ₀` they take Mathlib's entire
continuation of `(s − 1)L(s, χ₀)`. (a) and (b) come from Mathlib: the non-vanishing on `Re s ≥ 1`, the value of the
continuation at `1`, and the Dirichlet series of `−L′/L`, to which the logarithmic derivative of `s − 1` contributes the
term `δ_χ/(s − 1)`. (c) is the local factorisation of an analytic function at a point where it has finite order, which
holds everywhere for `E_χ` because `E_χ` is entire and `E_χ(1) ≠ 0`. (d) evaluates the twist at an integer chosen by the
Chinese remainder theorem to be `1` modulo `q` and a quadratic non-residue modulo `d`; the value there is `−1`.

Let `χ` be a Dirichlet character modulo `q ≥ 1`.

- `E_χ = L(·, χ)`, Mathlib's `DirichletCharacter.LFunction`, if `χ` is not principal. If `χ = χ₀`, `E_χ` is Mathlib's
  `DirichletCharacter.LFunctionTrivChar₁ q`, the entire function equal to `(s − 1)L(s, χ₀)` for `s ≠ 1`.
- `f_χ(s) = E_χ(s)` if `χ` is not principal, and `f_χ(s) = E_χ(s)/s` if it is. So `f_χ` is holomorphic on `Re s > 0`,
  and `f_χ(s) = L(s, χ₀)(s − 1)/s` for `s ≠ 1`.
- For a Dirichlet character `ξ` modulo `q` and an odd prime `d`, `ξ·(·/d)` is the product, among the Dirichlet
  characters modulo `qd`, of `ξ` and the Legendre character modulo `d` (Mathlib `quadraticChar (ZMod d)`, with complex
  values through `MulChar.ringHomComp`), each changed to level `qd` (Mathlib `DirichletCharacter.changeLevel`). Its
  value at every integer `n` is `(ξ·(·/d))(n) = ξ(n)·(n/d)`, where `(n/d)` is the Legendre symbol (`legendreSym`).

These have the following properties.

- (a) `E_χ` is entire and has no zero in `Re s ≥ 1`.
- (b) For `Re s > 1`, `Σ_{n≥1} χ(n)Λ(n)n^{−s} = δ_χ/(s − 1) − E_χ′(s)/E_χ(s)`, where `δ_χ = 1` if `χ` is principal and
  `δ_χ = 0` otherwise.
- (c) For every `s ∈ ℂ`, `(z − s)·E_χ′(z)/E_χ(z)` tends to the order of vanishing of `E_χ` at `s` as `z → s`, `z ≠ s`;
  so `E_χ′/E_χ` has at most simple poles, with these residues.
- (d) If the odd prime `d` does not divide `q`, then `ξ·(·/d)` is not principal for any character `ξ` modulo `q`, and
  `E_{ξ·(·/d)}(s) = L(s, ξ·(·/d))`.

*Needs:* Mathlib `DirichletCharacter.LFunction`, `DirichletCharacter.LFunctionTrivChar₁`,
`DirichletCharacter.LFunction_ne_zero_of_one_le_re`, `DirichletCharacter.changeLevel`, `quadraticChar`,
`MulChar.ringHomComp`, `legendreSym`.

[ShortProof], `Lib/General/NumberTheory/ImaginaryQuadraticField` (`New.entireL`, `New.quadTwist`);
`Lib/Analytic/PrimeNumberTheorem/LFunctionGrowth` (`New.regularL`, `New.differentiableAt_regularL`);
`Lib/Analytic/EntireLFunction` (`New.quadTwist_apply`, `New.quadTwist_ne_one`, `New.analyticAt_entireL`,
`New.entireL_ne_zero`, `New.LSeriesHasSum_mul_vonMangoldt`, `New.tendsto_sub_mul_logDeriv_entireL_analyticOrderNatAt`)

### 1.2 Reflection of the zeros for every character

*Origin:* adapted from Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), Corollaries 10.3 and 10.8, the
symmetry of the zeros that the functional equation gives: here for every Dirichlet character, primitive or not, at
every point off the line `Re s = 0`, for zeros without their multiplicities, and with the poles of the gamma factor as
the alternative.

*Method of the formal proof:* a reduction to the primitive character `ψ` inducing `χ`, for which Mathlib has the
functional equation of the completed L-function; `ψ̄` is primitive of the same conductor. Inducing does not change the
parity, so `χ` and `ψ` share the gamma factor, and off the line `Re s = 0` none of the deleted Euler factors at the
primes dividing `q` vanishes, since each would need `|p^s| = 1`. So a zero of `L(·, χ)` at `s` is one of `L(·, ψ)`;
away from the poles of `Γ_ℝ(s + j)` it is a zero of the completed function of `ψ`, the functional equation moves it to
a zero at `1 − s` of the completed function of `ψ̄`, and this is a zero of `L(·, ψ̄)` and then of `L(·, χ̄)`.

Let `χ` be a Dirichlet character modulo `q ≥ 1`, primitive or not, of parity `j`, and let `s ∈ ℂ` with `Re s ≠ 0` and
`s ≠ 1`. If `L(s, χ) = 0`, then `s + j ∈ {0, −2, −4, …}` (a pole of the gamma factor `Γ_ℝ(s + j)`) or `L(1 − s, χ̄) = 0`.

**In standard terms.** The statement is the form without multiplicities of the reflection that the functional equation
of the primitive character `ψ` inducing `χ` gives (Mathlib
`DirichletCharacter.IsPrimitive.completedLFunction_one_sub`), read for `χ` through the deleted Euler factors: for
every `χ`, primitive or not, `ord_s L(·, χ) = ord_{1−s} L(·, χ̄)` when `0 < Re s < 1` (for primitive `χ` this is the
clause *Reflection* of RiemannHypothesisStatementsAndConsequences §9.4), and when `Re s < 0` the zeros of `L(·, χ)`
are the poles of `Γ_ℝ(s + j)`, each simple (4.4 (a)).

RiemannHypothesisStatementsAndConsequences §9.4 has the part with `0 < Re s < 1`: its clause *Reflection* is the
statement for primitive `χ`, with multiplicities, and its clause *Strip forms* records that an imprimitive character
has the zeros of its primitive character in the open strip, from which the statement for every `χ` there follows as in
the method above. It has nothing for `Re s < 0`, and that part is the one used at the negative integers
(IdelicReciprocityCountsAndCyclotomicClassGroups §10.2); so the statement stays a target here.

*Needs:* Mathlib `DirichletCharacter.primitiveCharacter`, `DirichletCharacter.LFunction_changeLevel`,
`DirichletCharacter.IsPrimitive.completedLFunction_one_sub`, `DirichletCharacter.LFunction_eq_completed_div_gammaFactor`.

[ShortProof], `Lib/Analytic/ZeroSymmetry` (`New.gammaFactor_eq_zero_or_LFunction_one_sub_eq_zero`,
`New.prod_euler_factor_ne_zero`)

### 1.3 Growth near the line `Re s = 1`

*Origin:* adapted from Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), Lemma 10.15, which bounds
`L(s, χ)` by a multiple of `log(q|s|)` near the line `Re s = 1`, away from the pole: here for every character, primitive
or not, with the pole removed by the factor `(s − 1)/s`, with the square of the logarithmic scale `l` in place of its
first power, uniformly for moduli `q ≤ e^l`.

*Method of the formal proof:* (a) is partial summation against the partial sums of `χ`, which stay within `2q` of `t`
times the mean value of `χ` over the residue classes (a mean that is `0` unless `χ` is principal); the integral formula
it gives for `f_χ` on `Re s > 1` extends to `Re s > 0` by analytic continuation and bounds `|f_χ|` linearly in `q|s|`
on `Re s ≥ 1/2`. (b) interpolates by the three-lines theorem, on a vertical strip of width `1/3` with `s` at distance
`2/l` from its right edge (so that this edge lies in `Re z ≥ 1 + 1/l`), between (a) on the left edge, of size
`e^{O(l)}`, and the comparison of the Dirichlet series with `ζ(Re z) ≤ 1 + l` on the right edge; the left edge has
weight `O(1/l)` at `s`, which reduces `e^{O(l)}` to a constant, and a linear factor in the denominator keeps the
function bounded on the strip. (c) follows from (b) by Cauchy's estimate on circles of radius `1/(2l)`.

Let `χ` be a Dirichlet character modulo `q ≥ 1`, primitive or not.

- (a) `|f_χ(s)| ≤ 1 + 4q|s|` for every `s` with `Re s ≥ 1/2`.
- (b) If `l ≥ 10¹⁰` and `q ≤ e^l`, then `|f_χ(s)| ≤ l²` for every `s` with `Re s ≥ 1 − 1/l` and `|s| ≤ 3e^l`.
- (c) If `l ≥ 10¹⁰` and `q ≤ e^l`, then `|f_χ′(s)| ≤ 2l³` for every `s` with `Re s ≥ 1 − 1/(2l)` and `|s| ≤ 2e^l`.

Any fixed powers of `l` in place of `l²` and `2l³` serve 1.4, provided they hold uniformly for all characters of
modulus at most `e^l`. For `χ ≠ χ₀` the pinned Tau Ceti has
`DirichletCharacter.norm_LFunction_le_level_mul_norm_div_re`, `|L(s, χ)| ≤ q|s|/Re s` for `Re s > 0`, which gives (a)
for these characters. On Tau Ceti's main branch, later than the revision pinned here:
`DirichletCharacter.norm_LFunction_le`, `|L(s, χ)| ≤ q(|s − 1|^{−1} + 1 + |s|/Re s)` for `Re s > 0` and every `χ`
(`s ≠ 1` if `χ` is principal); for the principal character, multiplication by `(s − 1)/s` turns it into a bound of the
shape of (a) on `Re s ≥ 1/2`, with other constants. ExplicitZetaBounds §3.2 (Rademacher's convexity bound) gives a
bound of the order of `l` in the range of (b) for primitive characters; for imprimitive characters it needs in addition
a bound for the deleted Euler factors `∏_{p∣q}(1 + p^{−σ})` by a fixed power of `l`, for `q ≤ e^l` and `σ ≥ 1 − 1/l`.

*Needs:* 1.1; Mathlib `Complex.HadamardThreeLines.norm_le_interp_of_mem_verticalClosedStrip'` (the three-lines
theorem), `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (Cauchy's estimate).

[ShortProof], `Lib/Analytic/PrimeNumberTheorem/LFunctionGrowth` (`New.norm_regularL_le_linear`,
`New.norm_regularL_le_sq`, `New.norm_deriv_regularL_le`)

### 1.4 A zero-free region with a bound for the logarithmic derivative

*Origin:* adapted from Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), chapter 11, the classical
zero-free region of Dirichlet L-functions: here the crude region `Re s ≥ 1 − l^{−25}`, `|s| ≤ e^l`, that the inequality
`|L(σ, χ₀)³L(σ + it, χ)⁴L(σ + 2it, χ²)| ≥ 1` for `σ > 1` gives directly, with a bound for `E_χ′/E_χ` on it, for every
character, uniformly in the modulus once real characters are bounded below near `1`, and for one character at a time
otherwise.

*Method of the formal proof:* a lower bound for `|f_χ|` just to the right of `Re s = 1`, transported to the left by the
derivative bound, without a Hadamard product and without an exceptional zero. On `Re s ≥ 1 + η`, `0 < η ≤ 1`, the
inequality above, with `|L(Re s, χ₀)| ≤ 2/η`, with `|L(s, χ)| ≤ 2l|f_χ(s)|` and with 1.3 (b) applied to `χ²`, gives
`η³ ≤ 256l⁷|f_χ(s)|⁴` unless `χ²` is principal and `s` is within `1/l` of `1`, where the hypothesis of (b) gives
`|f_χ(s)| ≥ 1/l` instead. Taking `η = l^{−25}` gives `|f_χ| ≥ 12l^{−22}` on `Re s ≥ 1 + l^{−25}`; 1.3 (c) changes `f_χ`
by at most `4l^{−22}` over a horizontal step of `2l^{−25}`, so `|f_χ| ≥ 8l^{−22}` on the whole region, and 1.3 (c)
divided by this bounds `f_χ′/f_χ`; the factor `s` that separates `f_χ` from `E_χ` for `χ₀` adds at most `2`. For one
fixed `χ`, (a) is `f_χ(1) ≠ 0` and continuity, and (c) is (b) at every `l` large enough for `q ≤ e^l` and for the
radius `1/l` in (a).

Let `χ` be a Dirichlet character modulo `q ≥ 1`, primitive or not.

- (a) `f_χ(1) ≠ 0`. Hence there is `r₀ > 0` such that `|f_χ(z)| ≥ r` for every `r` with `0 < r < r₀` and every `z` with
  `|z − 1| ≤ r`.
- (b) Uniform form. Let `l ≥ 10¹⁰` and `q ≤ e^l`; if `χ²` is principal, suppose also that `|f_χ(z)| ≥ 1/l` for every
  `z` with `|z − 1| ≤ 1/l`. Then for every `s` with `Re s ≥ 1 − l^{−25}` and `|s| ≤ e^l`: `E_χ(s) ≠ 0` and
  `|E_χ′(s)/E_χ(s)| ≤ 2l^{25}`.
- (c) For all large `l`, depending on `χ`, the conclusion of (b) holds.

**In standard terms.** (c) is a consequence of the classical bound for the logarithmic derivative of one L-function,
AnalyticNumberTheoryPartIII §10.3, read on Dirichlet L-functions through AnalyticNumberTheoryPartI §0.30: for a fixed
`χ` it gives `c > 0` and `C` such that `E_χ` has no zero on `Re s ≥ 1 − c/log(|Im s| + 3)` and
`|E_χ′/E_χ(s)| ≤ C log(|Im s| + 3)` there, a region that contains that of (c) once `l` is large (4.1 (d)). (b), for
`l` beyond an absolute bound, and (c) are also consequences of the classical zero-free region for every Dirichlet
character, ZerosOfLFunctions §6.4, together with the bound
`|E_χ′/E_χ(s)| ≤ C₁ log²(q(|Im s| + 3)) + 1/|s − β₁|` in a slightly narrower region that the local expansion of `L′/L`
(AnalyticNumberTheoryPartI §0.30, its paragraph §0.30a) gives there, `β₁` being the exceptional zero of a real `χ`
(4.1 (a)): for `q ≤ e^l` the region of (b) lies inside the classical one once `l` exceeds an absolute bound, and the
hypothesis of (b) on real characters excludes an exceptional zero in `[1 − 1/l, 1)` (4.1 (b)). Without that hypothesis
the conclusion of (b) holds for every character modulo `q ≤ e^l`, for all `l` beyond a bound depending on `c₂`, under
the supposition that every real zero `β ∈ (0, 1)` of the L-function of a real primitive nonprincipal character of
conductor `q′` satisfies `(1 − β)·log q′ ≥ c₂`, for one `c₂ > 0`; this supposition, the exclusion of Landau–Siegel
zeros, is not contained in the classical zero-free region, which allows the exceptional zero (4.1 (c)).

Any fixed exponent in place of `25` serves 2.1 and 2.2. The route proves (c) from (a) and the uniform form (b). In
[ShortProof], (c) feeds 2.1 for the prime number theorem with an error term at fixed moduli, whose standard form is
4.2 (a), and the uniform form (b), for all characters of modulus at most `e^l` at once, gives 2.2 (b), which 2.2 also
derives without 1.3 and 1.4.

*Needs:* 1.1, 1.3; Mathlib `DirichletCharacter.norm_LSeries_product_ge_one`.

[ShortProof], `Lib/Analytic/PrimeNumberTheorem/ZeroFreeRegion` (`New.eventually_le_norm_regularL`,
`New.norm_logDeriv_entireL_le`, `New.eventually_norm_logDeriv_entireL_le`; steps `New.pow_three_le_mul_norm_regularL_pow`,
`New.div_pow_le_norm_regularL`, `New.norm_logDeriv_regularL_le`)

## Layer 2: from zero-free regions to primes

Both sections read primes off the holomorphy of a transform slightly to the left of `Re s = 1` through one Taylor
coefficient or one Cauchy estimate, without a contour integral over a long vertical segment. 2.1 is abstract; 2.2
applies the same idea to the Dirichlet series of `Λ` on the class of `1` modulo `m^k`, where restricting to powers of
one modulus keeps the real characters those of a fixed modulus.

### 2.1 A Tauberian theorem with a rate

*Origin:* adapted from Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), Section 6.2, which derives the
prime number theorem with an error term from a zero-free region by a contour integral: here an abstract Tauberian
theorem for a function that is Lipschitz on `[0, ∞)`, whose Laplace transform continues with polylogarithmic growth to
the regions `Re s ≥ 1 − l^{−A}`, `|s| ≤ e^l`, with decay faster than every power as its conclusion and one Taylor
coefficient in place of the contour integral. No L-function occurs.

*Method of the formal proof:* for large `u` the proof takes `k = ⌊u^{2B+4}⌋` and `H = (k + 1)/u`, so that `H > 1` and
`H ≤ 2u^{2B+4}`, and writes `|R(u)| ≤ |c| + |c − R(u)|` with `c = (−H)^k H g^{(k)}(1 + H)/k!`, where
`g(s) = (F(s) − F(1))/(s − 1)`; both terms are `O(u^{−B−1})`. By the hypothesis on the transform, `c` is an average of
`R` over `(0, ∞)` against the Gamma distribution with density proportional to `v^k e^{−Hv}`, of mean `u` and variance
`u²/(k + 1)`, so the Lipschitz condition gives `|c − R(u)| = O(L·u^{−B−1})`. For `|c|`, let `l = (2B + 5)log u` and
`η = l^{−A}`. On the closed disc `|s − 1 − H| ≤ H + η` one has `Re s ≥ 1 − η` and, for large `u`, `|s| ≤ e^l`, so `F`
is holomorphic there with `|F| ≤ l^A`; where `|s − 1 − H| = H + η`, also `|s − 1| ≥ η`, so `|g(s)| ≤ 2l^A/η`. Cauchy's
estimate for `g^{(k)}` on that circle then gives `|c| ≤ 4l^{2A}H(1 + η/H)^{−k−1}`, and
`(1 + η/H)^{−k−1} ≤ e^{−u/(2l^A)} ≤ e^{−√u/2}` for large `u`, so this bound is `O(u^{−B−1})` too.

Let `R : ℝ → ℝ` be measurable, and let `L` be real with `|R(v) − R(u)| ≤ L(v − u)` whenever `0 ≤ u ≤ v ≤ u + 1`. Let
`F : ℂ → ℂ` satisfy

`(F(s) − F(1))/(s − 1) = ∫_0^∞ R(v)e^{(1−s)v} dv`   for every `s` with `Re s > 2`

(the integral converges absolutely, as `|R(v)| ≤ |R(0)| + Lv` for `v ≥ 0`). Suppose that for some natural number `A`
and all large `l`, `F` is complex differentiable at every `s` with `Re s ≥ 1 − l^{−A}` and `|s| ≤ e^l`, and
`|F(s)| ≤ l^A` there. Then for every natural number `B`, `|R(u)| ≤ u^{−B}` for all large `u`.

**In standard terms.** The theorem is an abstract Tauberian statement, in which no L-function occurs, and it is not
stated here as a case of a published theorem: the Tauberian theorem of AnalyticNumberTheoryPartIII §12.1 and the
library's theorems of Newman and of Wiener–Ikehara give limits without a rate, and the transfer theorem in Ingham's
form, AnalyticNumberTheoryPartIII §10.2, bounds the summatory function of a Dirichlet series with coefficients
`O(log n)`, where 2.1 bounds a Lipschitz function through its Laplace transform (4.2 (c)). What [ShortProof] draws
from it with 1.4 (c), the prime number theorem `|R_q(y)| ≤ (log y)^{−B}` for every `B` and all large `y`, for the
remainders `R_q` of OneSidedPrimeSumBoundsAndAdmissibleData §0.1 with `d` an odd prime not dividing `q`, is a
consequence of the prime number theorem in arithmetic progressions with an error term at the fixed moduli `q` and
`qd`, ZerosOfLFunctions §8.7 at `K = ℚ` (4.2 (a)); that roadmap's §6.2 derives it from that section.

The library's Tauberian theorems of Newman and of Wiener–Ikehara (`TauCeti.LSeries.newmanLaplace_tendsto_integral`,
`TauCeti.LSeries.wienerIkehara_of_eventually_nonneg`) give limits without a rate and do not serve here. 2.1 is the
formal proof's route to the prime number theorem with an error term at fixed moduli, of which 4.2 (a) is the
standard form: with 1.4 (c) it gives the prime number theorem for the remainders `R_q` of
OneSidedPrimeSumBoundsAndAdmissibleData §0.1, which ZerosOfLFunctions §8.7 gives by orthogonality and partial
summation (4.2 (a)).

*Needs:* Mathlib `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le` (Cauchy's estimates for iterated
derivatives), `hasDerivAt_integral_of_dominated_loc_of_deriv_le` (differentiation under the integral sign),
`Real.integral_rpow_mul_exp_neg_mul_Ioi` with `Real.Gamma_nat_eq_factorial` (`∫_0^∞ v^k e^{−Hv} dv = k!/H^{k+1}`).

[ShortProof], `Lib/Analytic/PrimeNumberTheorem/Tauberian` (`New.eventually_abs_le_inv_pow_of_transform`; steps
`New.norm_taylorCoeff_transform_sub_le_of_lipschitz`, `New.norm_taylorCoeff_dslope_le_inv_pow`)

### 2.2 Primes `≡ 1` modulo powers of a fixed modulus in logarithmic windows

*Origin:* adapted from the theory of primes in arithmetic progressions to moduli at most a power of the logarithm, the
range of the Siegel–Walfisz theorem (Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), Corollary 11.19):
here one prime `p ≡ 1 (mod m^k)`, for the powers of one fixed `m` divisible by `4`, with `log p` in a window
`[U, U + W]`, uniformly for `m^k ≤ W^A` and `W ≤ U ≤ W^A`; there is no count, and no exceptional zero has to be
controlled. Statement (b) is derived here from the expansion of the logarithmic derivative near the line one,
RieszSumsOverPrimesAndExceptionalZeros §0.30b, and the classical zero-free region, ZerosOfLFunctions §6.4.

*Method of the formal proof:* (a): for `4 ∣ m`, every unit `u` modulo `m^k` with `u ≡ 1 (mod m²)` is `(1 + 2c)²` for a
root `c` of `c² + c = (u − 1)/4`; the right side is divisible by `m`, hence nilpotent modulo `m^k`, and Newton's method
from `c = 0` finds the root. So a character whose square is principal is trivial on these units. (b): such a character
`χ` comes from a character `χ₁` modulo `m²` with `f_χ = f_{χ₁}`, as `m^k` and `m²` have the same prime factors; 1.4 (a)
for the finitely many characters modulo `m²` supplies the hypothesis of 1.4 (b) near `1`, and 1.4 (b) at `l = (A + 1)log
X` gives (b). (c): put `X = √W` and `n = m^k`. By orthogonality and 1.1 (b), the Dirichlet series of `Λ` on the class of
`1` modulo `n` at `1 + z` is expressed through the `E_χ′/E_χ(1 + z)` of the characters modulo `n`, and (b), with `2A`
for `A`, controls it on the disc `|z| ≤ 1/X`. If no prime `p ≡ 1 (mod n)` had `log p` in the window, `z` times the part
of that series beyond `e^U`, divided by a Gaussian factor in `z`, would be at most `3U` on the circle `|z| = 1/X`, since
the terms in the window would come only from prime powers that are not primes, whose series converges absolutely at
`3/4` (`ψ − θ = O(√x)`); at `z = 0` it equals `e^{X/4−2}/φ(n)`, larger than `3U` once `X` is large, as `n, U ≤ X^{2A}`.
The maximum principle excludes this.

*Proof route:* (a) and (c) as in the method line, the root `c` of (a) by Mathlib
`Polynomial.existsUnique_nilpotent_sub_and_aeval_eq_zero`; (b) from the expansion of the logarithmic derivative near
the line one and the classical zero-free region, without 1.3 and 1.4. Let `X ≥ 2`, `k ≥ 2` with `n = m^k ≤ X^A`, `χ`
modulo `n`, `ℒ = log 2n ≤ log 2 + A log X`, and `|s − 1| ≤ 1/X`. RieszSumsOverPrimesAndExceptionalZeros §0.30b at
`t = 0`, for the entire function `E_χ` (the function `F` of that section), gives an absolute `C` such that the zeros
`w` of `E_χ` with `|w − 2| ≤ 3` have `Re w < 1` and number at most `Cℒ` with multiplicity. The left side of its
statement (b) at each index `r ≥ 0` is, up to the sign `(−1)^{r+1}`, the `r`-th Taylor coefficient at `2` of
`g = E_χ′/E_χ − Σ_{|w−2|≤3} m_w/(· − w)`, which is holomorphic on the open disc of radius `3` about `2` once its
removable singularities are filled; so those coefficients are at most `Cℒ2^{−r}`, and as `|s − 2| ≤ 1 + 1/X ≤ 3/2`,
`|g(s)| ≤ 4Cℒ`. By ZerosOfLFunctions §6.4 at the modulus `n` (`dirichletLFunction_zeroFreeRegion`, with its constant
`c₀`), every such `w` other than the exceptional zero `β₁` of a real `χ` has `Re w < 1 − c₀/log 6n`, as `|Im w| ≤ 3`;
once `c₀/log 6n ≥ 2/X`, which holds for all large `X` depending on `A`, `|s − w| ≥ c₀/(2 log 6n)`. If `χ` is real, it
is induced from one of the finitely many characters `χ₁` modulo `m²` (statement (a)), and `L(·, χ) = L(·, χ₁)`
because every prime dividing `m^k` divides `m²`, so that the Euler factors of Mathlib
`DirichletCharacter.LFunction_changeLevel` are `1`; each `E_{χ₁}` is entire and nonzero at `1` (1.1 (a)), so some
`η = η(m) > 0` leaves no zero of any `L(·, χ₁)` in `[1 − η, 1)`. Hence `β₁ < 1 − η`, a simple zero, and
`|s − β₁| ≥ η/2` once `X ≥ 2/η`. So `s` is not a zero of `E_χ`, and
`|E_χ′(s)/E_χ(s)| ≤ 4Cℒ + Cℒ·2 log(6n)/c₀ + 2/η`, which is at most `X` for all large `X`, depending on `m` and `A`.

Let `m ≥ 1` with `4 ∣ m`.

- (a) For every `k ≥ 2`, every Dirichlet character `χ` modulo `m^k` with `χ²` principal is induced from a character
  modulo `m²`.
- (b) Let `A` be a natural number. For all large `X` (depending on `m` and `A`): for every `k ≥ 2` with `m^k ≤ X^A`,
  every Dirichlet character `χ` modulo `m^k` and every `s` with `|s − 1| ≤ 1/X`, one has `E_χ(s) ≠ 0` and
  `|E_χ′(s)/E_χ(s)| ≤ X`.
- (c) Let `A` be a natural number. For all large real `W` (depending on `m` and `A`): for every integer `k ≥ 2` with
  `m^k ≤ W^A` and every real `U` with `W ≤ U ≤ W^A`, there is a prime `p ≡ 1 (mod m^k)` with `U ≤ log p ≤ U + W`.

**In standard terms.** (a) is the case of the modulus `m^k` of the classification of real primitive characters,
AnalyticNumberTheoryPartI §0.34a (4.2 (d)). (c) is the case `n = m^k` of a consequence of the Siegel–Walfisz theorem,
AnalyticNumberTheoryPartI §0.32: for every natural number `A` and all large `W`, depending on `A` only, every integer
`1 ≤ n ≤ W^A` and every real `U` with `W ≤ U ≤ W^A`, some prime `p ≡ 1 (mod n)` has `U ≤ log p ≤ U + W` (4.2 (b)). The
hypothesis `4 ∣ m`, the restriction to the powers of one modulus and the dependence of the threshold on `m` belong to
the route through (a) and (b).

The library's prime number theorem in progressions
(`NumberField.Chebotarev.primeCount_primesCongruent_isEquivalent_logIntegral`) is for one fixed modulus, and the count
in a ray class of ZerosOfLFunctions §8.7 has constants and a threshold that depend on the modulus; neither gives the
uniformity in `k`. AnalyticNumberTheoryPartI §0.32 (the Siegel–Walfisz theorem, in an effective form resting
on the exclusion of Landau–Siegel zeros) also implies (c), since `m^k ≤ W^A ≤ U^A ≤ (log p)^A` for the primes `p`
concerned; so does RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) (Linnik's theorem with its lower bound
`π(x; a, q) ≥ c′x/(q^{7/4} log x)` for `x ≥ q^L`, with `c′` and `L` absolute, where `π(x; a, q)` counts the primes
`p ≤ x` with `p ≡ a (mod q)`; it is applied with `q = m^k`, `a = 1` at `x = e^{U+W}` and compared with the trivial bound
`π(e^U; 1, m^k) ≤ e^U`). Statement (iii) of that section keeps the factor of a possible exceptional pair, which it
bounds through the effective gap of AnalyticNumberTheoryPartI §0.12, and its route does not use that exclusion.

*Needs:* 1.1; RieszSumsOverPrimesAndExceptionalZeros §0.30b (Taylor coefficients of the logarithmic derivative);
ZerosOfLFunctions §6.4 (The region for Hecke L-functions); Mathlib
`Polynomial.existsUnique_nilpotent_sub_and_aeval_eq_zero`, `DirichletCharacter.LFunction_changeLevel`,
`ArithmeticFunction.vonMangoldt.residueClass`, `Chebyshev.isBigO_psi_sub_theta_sqrt`.

[ShortProof], `Lib/Analytic/Primes` (`New.factorsThrough_sq_of_sq_eq_one`,
`New.eventually_norm_logDeriv_entireL_le_near_one`, `New.exists_prime_modEq_one_log_mem`; steps
`New.exists_regularL_eq_of_sq_eq_one`, `New.hasSum_residueClass_one`, `New.norm_sub_mul_sum_term_le`)

## Layer 3: quadratic twists without zeros in a box

The layer works with a modulus `q` and a class `a` modulo `q` all of whose primes `d` satisfy `d ≡ 7 (mod 8)` and
`gcd(d, q) = 1`. For these `d`, quadratic reciprocity rewrites the coefficient `ξ(n)(n/d)` of a twist as `ξ(n)(−d/n°)`,
so that `d` enters through the numerator of a Jacobi symbol and can be averaged over. 3.3 shows that a zero of a twist
in a box to the right of `1/2` makes a tail integral of theta series large; 3.4 shows that these integrals are small on
average over all numerators `v ≤ T²`; 3.5 combines the two into a count of the bad `d`. At scale `u ≥ 1/T` the weight
`w_j(nu)` limits the theta series to `n` of order at most `T`, so the character sums that occur are short enough for the
Pólya–Vinogradov inequality, and no large sieve for real characters is used.

### 3.1 Theta series and the tail integral

*Origin:* definitions and conventions.

*Method of the formal proof:* the definitions below, with the sums over `n ≥ 1`.

- For `j ∈ {0, 1}` and real `x`, `w_j(x) = x^j e^{−πx²}`.
- For `c : ℕ → ℂ` with `|c(n)| ≤ 1` for all `n`, the theta series of `c` of parity `j` is
  `θ_c(u) = u^{1/2} Σ_{n≥1} c(n)w_j(nu)` for `u > 0`; the series converges absolutely, and
  `|θ_c(u)| ≤ 3u^{−1/2}e^{−u}`. For a Dirichlet character `χ`, `θ_χ` is the theta series of `n ↦ χ(n)`, of the parity
  of `χ` unless another parity is named.
- `Γ_j(s) = Γ_ℝ(s + j)/2` (Mathlib `Complex.Gammaℝ`), half the gamma factor of a character of parity `j`. On
  `Re s > 0` it is the Mellin transform `∫_0^∞ w_j(x)x^{s−1} dx` of `w_j` (3.2 (e)).
- `cμ` is the sequence `n ↦ c(n)μ(n)`; for `T > 0`, `J_j(c, T) = ∫_{1/T}^∞ (|θ_c(u)| + |θ_{cμ}(u)|) du/u`, both theta
  series of parity `j`.
- For an integer `n ≥ 1`, `n°` is its odd part, `n` divided by the largest power of `2` dividing it; `(a/b)` is the
  Jacobi symbol, for an integer `a` and an odd `b ≥ 1`.

*Needs:* Mathlib `jacobiSym`, `ArithmeticFunction.moebius`, `Complex.Gammaℝ`.

[ShortProof], `Lib/Analytic/DirichletTheta` (`New.gaussianMonomial`, `New.gaussianTheta`, `New.thetaSeries`,
`New.gaussianMellin`, `New.summable_and_norm_gaussianTheta_le`, `New.norm_thetaSeries_le`);
`Lib/Analytic/QuadraticTwist` (`New.thetaTailIntegral`)

### 3.2 The theta series of a character: transformation in absolute value and Mellin transform

*Origin:* adapted from Davenport, *Multiplicative Number Theory*, and Montgomery and Vaughan, *Multiplicative Number
Theory I* (2007), chapter 10, on the theta series of a Dirichlet character (Poisson summation, the transformation
formula and the representation of `L(s, χ)` as a Mellin transform): here the transformation formula in absolute value
only, so that only `|τ(χ)| = √q` and no root number enters; the Mellin representation on all of `Re s > 0` with
absolute convergence, for imprimitive characters too; and the folding identity it gives.

*Method of the formal proof:* everything rests on one consequence of Poisson summation. Mathlib's functional equations
for the even and odd theta kernels of a residue class, applied class by class modulo `q` and combined with the weights
`χ(b)`, compare `Σ_{n≥1}χ(n)w_j(nt)` with the sum at `1/(qt)` whose coefficients are the finite Fourier transform
`χ̂(n) = q^{−1}Σ_{b mod q} χ(b)e^{2πibn/q}`; in absolute value, `t·|Σ_{n≥1}χ(n)w_j(nt)| = |Σ_{n≥1}χ̂(n)w_j(n/(qt))|` for
`χ ≠ χ₀` of parity `j` and `t > 0`. For primitive `χ`, `χ̂` is `τ(χ)/q` times `χ̄`, and `|τ(χ)| = √q` turns the identity
into (a). For any `χ ≠ χ₀`, the bound `|χ̂| ≤ 1` turns it, for `t ≤ 1`, into `|Σ_{n≥1}χ(n)w_j(nt)| ≤ 3e·q·e^{−t}`,
which the bound of 3.1 gives for `t ≥ 1`; this makes the integral in (b) absolutely convergent and holomorphic on
`Re s > 0`, and (b) then follows from (d) by analytic continuation. (d) is integration term by term on `Re s > 1`; (c)
splits the integral at `q^{−1/2}`, the fixed point of `u ↦ 1/(qu)`, and maps one half onto the other with (a); (e) is a
change of variable in the Mellin integral of `w_j`.

Let `j ∈ {0, 1}`.

- (a) Let `χ ≠ χ₀` be a primitive Dirichlet character modulo `q` of parity `j`. Then `|θ_χ(1/(qt))| = |θ_χ(t)|` for
  every `t > 0`.
- (b) Let `χ ≠ χ₀` be a Dirichlet character modulo `q ≥ 1` of parity `j`, primitive or not. For every `s` with
  `Re s > 0`, the integral `∫_0^∞ θ_χ(u)u^{s−1/2} du/u` converges absolutely and equals `Γ_j(s)L(s, χ)`.
- (c) For `χ` as in (a), `∫_0^∞ |θ_χ(u)| du/u = 2∫_{q^{−1/2}}^∞ |θ_χ(u)| du/u`.
- (d) For every `c : ℕ → ℂ` with `|c(n)| ≤ 1` and every `s` with `Re s > 1`, the theta series of `c` of parity `j`
  satisfies `∫_0^∞ θ_c(u)u^{s−1/2} du/u = Γ_j(s)Σ_{n≥1}c(n)n^{−s}`. In particular, for every Dirichlet character `χ`,
  the theta series of `χμ` of parity `j` has the transform `Γ_j(s)/L(s, χ)` on `Re s > 1`.
- (e) For `Re s > 0`, `Γ_j(s) = ∫_0^∞ w_j(x)x^{s−1} dx`, the Mellin transform of `w_j`; `Γ_j` is holomorphic and
  without zeros on `Re s > 0`, and bounded on `1/2 ≤ Re s ≤ 2`.

HalfIntegralWeightModularForms §4.1 has the Fricke identity, with the Gauss sum, for primitive even characters, and
LFunctions §§5.5, 6.13 the Mellin representation on `Re s > 1`; they do not give (a) for odd characters or (b) on
`0 < Re s ≤ 1`; 4.4 (c) states the transformation, with the root number, for both parities.

*Needs:* 3.1; Mathlib `HurwitzZeta.evenKernel_functional_equation`, `HurwitzZeta.oddKernel_functional_equation`,
`hasSum_mellin_pi_mul_sq`, `mellin`, `DirichletCharacter.norm_gaussSum_stdAddChar`.

[ShortProof], `Lib/Analytic/DirichletTheta` (`New.norm_thetaSeries_inv`, `New.hasMellin_thetaSeries_char`,
`New.integral_norm_thetaSeries_div`, `New.mellin_thetaSeries`, `New.mellin_thetaSeries_moebius`, `New.gaussianMellin_eq`,
`New.gaussianMellin_differentiableOn_and_bdd`, `New.exists_pos_le_norm_gaussianMellin`; steps
`New.gaussianTheta_poisson_summation`, `New.norm_gaussianTheta_char_le`)

### 3.3 A zero in a box makes the theta tail large

*Origin:* particular to this proof: zero detection by a mollifier built from theta series; a zero of `L(s, χ)` with
`Re s ≥ 1/2 + 9δ` in a box of fixed height forces the tail integral `J_j(χ, T)` above `T^{2δ}`, for every primitive
`χ` of conductor at most `T²`.

*Method of the formal proof:* the three-lines theorem applied to a mollified product. The mollifier `𝓜` is the integral
of 3.2 (d) for `Γ_j(s)/L(s, χ)` with the range `u ≤ 1/T` left out, `𝓜(s) = ∫_{1/T}^∞ θ_{χμ}(u)u^{s−1/2} du/u`; it is
holomorphic on `Re s > 0` and bounded on `1/2 ≤ Re s ≤ 2`. The function `Γ_j·L(·, χ)·𝓜 − Γ_j²` takes the value
`−Γ_j(s)²` at a zero `s` of `L(·, χ)`. On the line `Re z = 2` it is `O(1/T)`, by 3.2 (d) and the bound of 3.1 on the
omitted range. On the line `Re z = 1/2`, where `|u^{z−1/2}| = 1`, both `|𝓜|` and, by 3.2 (b), (c) and `q^{−1/2} ≥ 1/T`,
`|Γ_j L(·, χ)|/2` are at most `J_j(χ, T)`, so the function is `O(T^{4δ})` when `J_j(χ, T) ≤ T^{2δ}`. As
`Re s ≥ 1/2 + 9δ` gives the line `Re z = 2` a weight of at least `6δ` at `s`, the three-lines theorem on
`1/2 ≤ Re z ≤ 2` then yields (a). (b) follows from (a), since `|Γ_j|` is bounded below by a positive constant on the
compact box `1/2 ≤ Re s ≤ 1`, `|Im s| ≤ H` (3.2 (e)), and `L(·, χ)` has no zero with `Re s > 1`.

Let `j ∈ {0, 1}`. In (a) and (b), `χ ≠ χ₀` runs over the primitive Dirichlet characters of parity `j` modulo `q ≥ 1`,
and `J_j(χ, T)` is the tail integral of `n ↦ χ(n)`.

- (a) There is `C`, depending only on `j`, with the following property. Let `δ > 0`, `T > 0`, `q ≤ T²`, and
  `J_j(χ, T) ≤ T^{2δ}`. Then every `s` with `L(s, χ) = 0` and `1/2 + 9δ ≤ Re s ≤ 1` satisfies
  `|Γ_j(s)|² ≤ C T^{−2δ}`.
- (b) Let `δ > 0` and let `H` be real. For all large `T` (depending on `j`, `δ` and `H`): for every `q ≤ T²` and every
  `χ` modulo `q` as above, if `L(s, χ) = 0` for some `s` with `Re s ≥ 1/2 + 9δ` and `|Im s| ≤ H`, then
  `J_j(χ, T) > T^{2δ}`.

*Needs:* 3.1, 3.2; Mathlib `Complex.HadamardThreeLines.norm_le_interp_of_mem_verticalClosedStrip'` (the three-lines
theorem).

[ShortProof], `Lib/Analytic/QuadraticTwist` (`New.three_lines_bound_of_LFunction_eq_zero`,
`New.eventually_rpow_lt_thetaTailIntegral`; `New.mollifier`, `New.norm_mul_mollifier_sub_le`,
`New.norm_gaussianMellin_mul_LFunction_le`)

### 3.4 A mean square of theta series twisted by Jacobi symbols

*Origin:* adapted from the theory of mean values of real character sums, of Jutila, *On mean values of Dirichlet
polynomials with real characters* (1975), and Heath-Brown, *A mean value estimate for real character sums* (1995): here
a mean square, over the numerators `1 ≤ v ≤ T²`, of theta series whose coefficients are twisted by the Jacobi symbols
`(−v/n°)`, at every scale `u ≥ 1/T`, with the off-diagonal terms bounded by the Pólya–Vinogradov inequality.

*Method of the formal proof:* (a) multiplying out `|θ_{α_v}(u)|²` and summing over `v` first leaves, for each pair
`(n, n′)`, `α(n)·conj α(n′)` times the weight `u·w_j(nu)w_j(n′u)` times the character sum `Σ_{1≤v≤T²}(−v/(nn′)°)`, by
multiplicativity of the Jacobi symbol in its denominator. When `(nn′)°` is a perfect square, so that `nn′` is a square
or twice one, the character sum is at most `T²` and the weights of all such pairs add up to `O(u^{−2δ})`. Otherwise
`(nn′)°` is odd and not a square, `v ↦ (v/(nn′)°)` is a nonprincipal character modulo `(nn′)°`, and
ExplicitCharacterSumsAndSieves §3.2 bounds the character sum by `2√(nn′)(1 + log nn′)`; the decay of `w_j` together with
`u ≥ 1/T` again gives a total of `O(T²u^{−2δ})`. (b) applies (a) to `α` and to `αμ`, the Cauchy–Schwarz inequality over
`v`, and integration over `u > 1/T`.

Let `j ∈ {0, 1}` and `δ > 0`. There is `C`, depending only on `j` and `δ`, with the following property. Let `T > 0`,
and let `α : ℕ → ℂ` with `|α(n)| ≤ 1` for every `n`. For each integer `v ≥ 1` let `α_v(n) = α(n)·(−v/n°)` for `n ≥ 1`,
and take all theta series of parity `j`.

- (a) `Σ_{1≤v≤T²} |θ_{α_v}(u)|² ≤ C T² u^{−2δ}` for every `u ≥ 1/T`.
- (b) `Σ_{1≤v≤T²} J_j(α_v, T) ≤ C T^{2+δ}`.

Heath-Brown's quadratic large sieve, AnalyticNumberTheoryPartII §5.29, bounds mean squares of sums of real characters
in every range, over the primitive real characters of conductor at most `Q`, with a factor `(QN)^ε`; at `Q = T²` this
factor grows with `T`, so it does not give (a) at `u = 1/log T`, where the right side of (a) is `C T²(log T)^{2δ}`.

*Needs:* 3.1; ExplicitCharacterSumsAndSieves §3.2 (Pólya–Vinogradov for every nonprincipal character); Mathlib
`jacobiSym`.

[ShortProof], `Lib/Analytic/QuadraticTwist` (`New.sum_sq_thetaSeries_jacobiSym_le`, `New.sum_thetaTailIntegral_le`;
steps `New.dirichletCharacter_jacobiSym_ne_one`, `New.norm_sum_jacobiSym_le`,
`New.exists_summable_mul_norm_sum_jacobiSym_le`); `Lib/Analytic/PolyaVinogradov` (`New.polya_vinogradov`)

### 3.5 Zero density for quadratic twists over the primes of a class, and the choice of `d`

*Origin:* adapted from the zero-density estimates for quadratic twists obtained from mean values over real characters,
of Jutila, *On mean values of Dirichlet polynomials with real characters* (1975), and Heath-Brown, *A mean value
estimate for real character sums* (1995): here, through a mean square of theta series twisted by Jacobi symbols and
bounded with the Pólya–Vinogradov inequality (3.4), a weak density count for the quadratic twists `ξ·(·/d)` of the
characters `ξ` of one modulus, over the primes `d ≡ 7 (mod 8)` of one class, in the box `Re s ≥ 1/2 + 9δ`, `|Im s| ≤ H`,
and from it the choice of one prime `d` whose twists have no zero in `Re s ≥ β`, `|Im s| ≤ H`, for a given `β > 1/2`.

*Method of the formal proof:* (a) combines 3.3 (b) and 3.4 (b) for one primitive `ψ` at a time. As `d ≡ 7 (mod 8)`,
`2` is a square modulo `d` and `d ≡ 3 (mod 4)`; so for `n ≥ 1` the powers of `2` drop out of `(n/d)`, and the
reciprocity law for Jacobi symbols turns `(n°/d)` into `(−d/n°)`. Hence, if `ψ` is primitive modulo `q′` and `d ∤ q′`,
the coefficients of `ψ·(·/d)` are the `α_d(n)` of 3.4 with `α = ψ`. This twist is primitive of conductor `q′d`
(ClassicalArithmeticCompletion §§1.5–1.6), and its parity is opposite to that of `ψ` because `(−1/d) = −1`, so one
parity `j` serves every `d`. By 3.3 (b) every `d` with `q′d ≤ T²` whose twist vanishes in the box contributes more than
`T^{2δ}` to the sum of 3.4 (b), which is `O(T^{2+δ})`; with `T² = qX` this leaves `O(X^{1−δ/2})` such `d ≤ X`. For a
character `ξ` modulo `q` induced by the primitive `ψ` modulo `q′ ∣ q`, the twist `ξ·(·/d)` is induced by `ψ·(·/d)`,
and Mathlib's `DirichletCharacter.LFunction_changeLevel` writes `L(s, ξ·(·/d))` as `L(s, ψ·(·/d))` times deleted
Euler factors, which have no zero on `Re s > 0`; there are finitely many `ξ`. (b): it suffices to treat
`1/2 < β < 1`, and then `β = 1/2 + 9δ` with `δ > 0`. By (a) and partial summation, the series `Σ (log d)/d` over the
`d` bad for `(β, H)` converges, whereas `Σ (log p)/p` over all primes `p ≡ a (mod q)` diverges for invertible `a`
(Mathlib's `ArithmeticFunction.vonMangoldt.not_summable_residueClass_prime_div`); hence not every prime `d ≡ a (mod q)`
is bad for `(β, H)`.

Let `q ≥ 1`, and let `a` be a class modulo `q` such that every prime `d ≡ a (mod q)` satisfies `d ≡ 7 (mod 8)` and
`gcd(d, q) = 1` (for instance `8 ∣ q` and `a ≡ 7 (mod 8)` prime to `q`). For real `β` and `H`, call a prime
`d ≡ a (mod q)` *bad for `(β, H)`* if for some Dirichlet character `ξ` modulo `q` the function `L(s, ξ·(·/d))` has a
zero `s` with `Re s ≥ β` and `|Im s| ≤ H`. The "zero density" of the heading, and the zero-density count of Layer 3,
is the count (a) of the bad primes `d`, each counted once; in the literature a zero-density estimate counts the zeros
themselves, with multiplicity, and such a count for the twists bounds this one (4.3).

- (a) For every `δ > 0` and real `H`, the number of primes `d ≤ X` that are bad for `(1/2 + 9δ, H)` is `O(X^{1−δ/2})`
  as `X → ∞`, the constant depending on `q`, `a`, `δ` and `H`.
- (b) If moreover `a` is invertible modulo `q`, then for every `β > 1/2` and real `H` there is a prime `d ≡ a (mod q)`
  that is not bad for `(β, H)`: no `L(s, ξ·(·/d))`, `ξ` modulo `q`, vanishes at a point with `Re s ≥ β` and
  `|Im s| ≤ H`. These twists are not principal (1.1 (d)), so `E_{ξ·(·/d)} = L(·, ξ·(·/d))`.

**In standard terms.** A zero-density estimate for the twists `ψ·(·/d)` of the primitive characters `ψ` inducing the
characters modulo `q`, with a saving `X^{−η}`, `η > 0`, at `β`, gives (b) at `β` (4.3 (a)). The zero-density estimate
of AnalyticNumberTheoryPartI §1.7 gives one for `β > 4/5`, and so implies (b) for `β > 4/5` and (a) for `δ > 3/89`
(4.3 (b)). For `1/2 < β ≤ 4/5`, which contains the values near `1/2` that OneSidedPrimeSumBoundsAndAdmissibleData §0.2
uses, that estimate gives no bound better than the trivial one, and 3.3–3.5 are the route (4.3 (c)).

The zero-density estimates named in 4.3 do not give (b) for `β` near `1/2`, which is the range
OneSidedPrimeSumBoundsAndAdmissibleData §0.2 uses
(every `β > 1/2`). AnalyticNumberTheoryPartI §1.7 bounds the number of zeros with `Re ρ ≥ σ`, `|Im ρ| ≤ T` of all
primitive characters of conductor at most `Q` by `C_ε(Q^{5+ε}T^{3+ε})^{1−σ}`, for `1/2 ≤ σ ≤ 1`. Applied to the primitive
characters `ψ·(·/d)` of the method above, of conductor at most `qX`, it bounds the number of bad primes `d ≤ X` by
`O(X^{(5+ε)(1−β)})`; this is `O(X^{1−η})` for some `η > 0`, as the argument for (b) needs, exactly when `β > 4/5`. So
this count gives (b) for `β > 4/5` only (4.3). QuadraticTwistSelectionOverPrimes §2.7c selects primes whose twists
have a
zero-free box `Re s > 1 − δ₀` with `δ₀ < 1/12`, under hypotheses on the scales `Y`, `U`, `F`; it does not give (b) for
`β ≤ 11/12` either.

*Needs:* 1.1, 3.3, 3.4; ClassicalArithmeticCompletion §§1.5–1.6 (primitive Legendre characters, coprime products);
Mathlib `jacobiSym.quadratic_reciprocity`, `DirichletCharacter.LFunction_changeLevel`,
`ArithmeticFunction.vonMangoldt.not_summable_residueClass_prime_div`.

[ShortProof], `Lib/Analytic/QuadraticTwist` (`New.zero_density_quadTwist`, `New.exists_entireL_quadTwist_ne_zero`;
steps `New.legendreSym_eq_jacobiSym_ordCompl`, `New.isPrimitive_quadTwist`, `New.exists_card_zero_quadTwist_le`,
`New.IsBadPrime`)

## Layer 4: Comparison with the standard theory

Several statements of Layers 1–3 are weaker or cruder forms of published theorems, in the shape in which [ShortProof]
proves them without those theorems. The published theorems are the reference, and this layer states, for each such
statement, the published theorem that implies it, in the range and with the constants that the section gives, and the
general roadmap section that states that theorem, where there is one: the classical zero-free region, with its
possible exceptional zero, and the classical bounds for the logarithmic derivative for 1.4 (4.1), the prime number
theorem in arithmetic progressions with an error term for what 2.1 gives at fixed moduli and the Siegel–Walfisz
theorem for 2.2 (c) (4.2), and the convexity bound, the functional equation and the theta transformation formula for
1.3, 1.2 and 3.2 (a) (4.4). For the count of quadratic twists of 3.5 it states what the zero-density estimate of
AnalyticNumberTheoryPartI §1.7 gives, and the range that it does not reach (4.3). [ShortProof] proves none of the
sections of this layer; their routes rest on the sections they name.

### 4.1 The classical zero-free region and the region of 1.4

*Origin:* this roadmap's own formulation: the implication from the classical zero-free region of Dirichlet L-functions
(Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), Theorem 11.3), with the bound for the logarithmic
derivative that the local expansion of `L′/L` gives inside it, to 1.4; and the implication from the classical bound
for the logarithmic derivative of one L-function, AnalyticNumberTheoryPartIII §10.3, to 1.4 (c).

*Proof route:* (a) Let `ψ` modulo `q′ ∣ q` be the primitive character inducing `χ`. Off `Re s = 0`,
`L(s, χ) = L(s, ψ)·∏_{p∣q, p∤q′}(1 − ψ(p)p^{−s})` (Mathlib `DirichletCharacter.LFunction_changeLevel`), and on
`Re s ≥ 1/2` the logarithmic derivative `ψ(p)p^{−s}log p/(1 − ψ(p)p^{−s})` of a deleted factor has absolute value at
most `log p/(√p − 1) ≤ 3.5 log p`, so the deleted factors change `E_χ′/E_χ` by at most `3.5 log q`; they have no zero
on `Re s > 0`, so the zeros of `L(·, χ)` there are those of `L(·, ψ)`. Put `ℒ = log(q(|Im s| + 3))`. If `ψ` is
trivial, `E_χ(s) = (s − 1)ζ(s)` times the deleted factors, and AnalyticNumberTheoryPartI §0.33, in its paragraph
§0.33a, bounds `ζ′/ζ(s) + 1/(s − 1)` by a constant times `log(|Im s| + 2)`, with no zero of `ζ`, to the right of a
curve `Re s = 1 − w/log(|Im s| + 2)` with `w > 0` absolute; take `c₁ ≤ w`. Otherwise `ψ` is nonprincipal and `q′ ≥ 3`.
For `Re s > 2` the Dirichlet series gives `|L′/L(s, ψ)| ≤ −ζ′/ζ(2)`. For `1/2 ≤ Re s ≤ 2`, AnalyticNumberTheoryPartI
§0.30, in its paragraph §0.30a, writes `L′/L(s, ψ)` as the sum of `m_ρ/(s − ρ)` over the nontrivial zeros `ρ` with
`|Im ρ − Im s| ≤ 1`, with multiplicities, plus `O(log(q′(|s| + 2))) = O(ℒ)`, at every `s` that is not a zero, with an
absolute constant; and there are `O(ℒ)` such zeros (ZerosOfLFunctions §4.4, the window being covered by three discs of
radius `1` centred on `Re s = 1/2`). These zeros are zeros of `L(·, χ)`, so by ZerosOfLFunctions §6.4 at the modulus
`q` every one of them other than `β₁` has `Re ρ < 1 − c₀/log(q(|Im ρ| + 3))`, and
`log(q(|Im ρ| + 3)) ≤ log(q(|Im s| + 3)) + log(4/3) ≤ 1.27·ℒ`, as `ℒ ≥ log 3`. With `c₁ ≤ c₀/3`, every `s` with
`Re s ≥ 1 − c₁/ℒ` has `Re s − Re ρ ≥ c₀/(3ℒ)`, so each such term is at most `3ℒ/c₀` and their sum is `O(ℒ²)`; the term
of `β₁`, simple by ZerosOfLFunctions §6.4, is `1/(s − β₁)`. The same inequality shows that the region contains no zero
of `E_χ` other than `β₁`. (b) For `q ≤ e^l` and `|s| ≤ e^l`, `q(|Im s| + 3) ≤ e^{2l+2}`, so the region of 1.4 (b) lies
in that of (a) once `l^{−25} ≤ c₁/(2l + 2)`. A nonreal `χ` has no exceptional zero. If `χ` is real and `L(·, χ)` has
no zero in `[1 − 1/l, 1)`, an exceptional zero has `β₁ < 1 − 1/l`, so `|s − β₁| ≥ 1/l − l^{−25} ≥ 1/(2l)` on the
region of 1.4 (b), and (a) gives `|E_χ′/E_χ(s)| ≤ C₁(2l + 2)² + 2l`, which is at most `2l^{25}` for large `l`. Under
the hypothesis of 1.4 (b), `|f_χ| ≥ 1/l` on `|z − 1| ≤ 1/l`, and `f_χ` is `L(·, χ)` for nonprincipal `χ`, while for
principal `χ` the function `L(·, χ)` has no zero in `(0, 1)` (`ζ` has no real zero there, ZerosOfLFunctions §6.2, and
the deleted factors have none at real points); so the hypothesis excludes a zero in `[1 − 1/l, 1)`. For 1.4 (c), the
exceptional zero of one fixed `χ`, if there is one, satisfies `β₁ < 1 − 1/l` for all large `l`. (c) A principal
character has no exceptional zero, so `β₁` is a real zero in `(0, 1)` of `L(·, ψ)`, `ψ` real, primitive and
nonprincipal of conductor `q′` with `3 ≤ q′ ≤ q ≤ e^l`, and the supposition gives `1 − β₁ ≥ c₂/log q′ ≥ c₂/l`; then
`β₁ < 1 − l^{−25}` and `|s − β₁| ≥ c₂/l − l^{−25} ≥ c₂/(2l)` on the region of 1.4 (b) for large `l`, so that region
contains no zero of `E_χ`, and (a) gives the bound `C₁(2l + 2)² + 2l/c₂`, which is at most `2l^{25}` for large
`l`. (d) Fix `χ` modulo `q`, and let `ψ` be the ray class character of `ℚ` of modulus `(q)∞` that
AnalyticNumberTheoryPartI §0.30 attaches to `χ`: its L-function is `L(·, χ)`, and `ψ` is trivial exactly when `χ` is
principal. AnalyticNumberTheoryPartIII §10.3 gives `c > 0`, `C`, and `G` holomorphic on a neighbourhood of
`R_c = {s : Re s ≥ 1 − c/log(|Im s| + 3)}`, such that `L(s, χ) ≠ 0` and `−L′/L(s, χ) = G(s) + δ_χ/(s − 1)` on
`R_c ∖ {1}`, and `|G| ≤ C log(|Im s| + 3)` on `R_c`. The factor `s − 1` of `E_χ` for principal `χ` adds `1/(s − 1)` to
the logarithmic derivative, so `E_χ′/E_χ = −G` on `R_c ∖ {1}`; as `E_χ(1) ≠ 0` (1.1 (a)), `E_χ` has no zero on `R_c`,
and `E_χ′/E_χ = −G` there by continuity. For `|s| ≤ e^l` and `l ≥ 1`, `log(|Im s| + 3) ≤ l + 2`, so the region of
1.4 (b) lies in `R_c` once `l^{−25} ≤ c/(l + 2)`, and `|E_χ′/E_χ(s)| ≤ C(l + 2) ≤ 2l^{25}` on it once `l` is large.

Let `c₀ > 0` be a constant for which the Dirichlet form of ZerosOfLFunctions §6.4
(`dirichletLFunction_zeroFreeRegion`) gives: for every Dirichlet character `χ` modulo `q ≥ 1`, primitive or not,
`L(·, χ)` has no zero in the region `Re s ≥ 1 − c₀/log(q(|Im s| + 3))`, except, when `χ` is real (`χ²` principal), at
most one zero, real and simple, written `β₁` (the exceptional zero of `χ`).

(a) *The logarithmic derivative in the classical region.* There are absolute constants `0 < c₁ ≤ c₀/3` and `C₁` such
that, for every Dirichlet character `χ` modulo `q ≥ 1` and every `s ≠ β₁` with `Re s ≥ 1 − c₁/log(q(|Im s| + 3))`:
`E_χ(s) ≠ 0`, and `|E_χ′(s)/E_χ(s)| ≤ C₁ log²(q(|Im s| + 3)) + 1/|s − β₁|`, the last term being present only when `χ`
has an exceptional zero.

(b) *1.4 from the classical region.* There is an absolute `l₁` such that for every `l ≥ l₁`, every Dirichlet character
`χ` modulo `q ≤ e^l` for which, when `χ` is real, `L(·, χ)` has no zero in `[1 − 1/l, 1)`, and every `s` with
`Re s ≥ 1 − l^{−25}` and `|s| ≤ e^l`: `E_χ(s) ≠ 0` and `|E_χ′(s)/E_χ(s)| ≤ 2l^{25}`. The hypothesis of 1.4 (b) on real
characters implies the one here; so (a) implies 1.4 (b) for `l ≥ max(l₁, 10¹⁰)`, and 1.4 (c) for every `χ`. The use
of 1.4 (b) in the method of 2.2 is at large `l`, where this threshold does not matter.

(c) *Without the hypothesis on real characters.* ZerosOfLFunctions §6.4 places no lower bound on `1 − β₁`, and the
conclusion of 1.4 (b) fails for a real `χ` whose exceptional zero satisfies `β₁ ≥ 1 − l^{−25}`. A lower bound for
`1 − β₁` removes the hypothesis: let `c₂ > 0`, and suppose that every real zero `β ∈ (0, 1)` of `L(·, ψ)`, for every
real primitive nonprincipal Dirichlet character `ψ` of conductor `q′ ≥ 3`, satisfies `(1 − β)·log q′ ≥ c₂`. Then there
is `l₂`, depending only on `c₂`, such that for every `l ≥ l₂` the conclusion of 1.4 (b) holds for every Dirichlet
character modulo `q ≤ e^l`, with no hypothesis on real characters. The supposition is the uniform exclusion of
Landau–Siegel zeros, which AnalyticNumberTheoryPartI §0.34 (Uniform exclusion of Landau–Siegel zeros) states; the
classical zero-free region does not contain it, and no section of Layers 1–3 uses it.

(d) *1.4 (c) from the bound for one character.* For every Dirichlet character `χ` modulo `q ≥ 1`, the classical
bound for the logarithmic derivative, AnalyticNumberTheoryPartIII §10.3, read on `L(·, χ)` through
AnalyticNumberTheoryPartI §0.30, implies the conclusion of 1.4 (c): for all large `l`, depending on `χ`,
`E_χ(s) ≠ 0` and `|E_χ′(s)/E_χ(s)| ≤ 2l^{25}` for every `s` with `Re s ≥ 1 − l^{−25}` and `|s| ≤ e^l`. For one fixed
`χ` the width of that section depends on `χ` and leaves out an exceptional zero, so this implication needs neither
statement (a) nor a hypothesis on real characters.

1.4 records a region of width `l^{−25}` and the bound `2l^{25}`, where (a) gives, for `q ≤ e^l` and `|s| ≤ e^l`, a
region of width of order `1/l` and a bound of order `l²` away from an exceptional zero; it does not locate an
exceptional zero.

*Needs:* 1.1, 1.4; ZerosOfLFunctions §6.4, §6.2, §4.4; AnalyticNumberTheoryPartI §0.30, §0.30a, §0.33, §0.33a;
AnalyticNumberTheoryPartIII §10.3 (The classical logarithmic-derivative bound); Mathlib
`DirichletCharacter.LFunction_changeLevel`.

### 4.2 The prime number theorem in progressions, the remainders `R_q`, primes in windows and real characters

*Origin:* this roadmap's own formulation: consequences of the prime number theorem in arithmetic progressions with an
error term, at fixed moduli, of the Siegel–Walfisz theorem (Montgomery and Vaughan, *Multiplicative Number Theory I*
(2007), Corollary 11.19) and of the classification of real primitive characters, for what [ShortProof] obtains
instead from 2.1 with 1.4 (c), from 2.2 (a), (b), and by Newton's method in 2.2 (a).

*Proof route:* (a) The classes `a_b` exist and are prime to `qd` by the Chinese remainder theorem, as `d ∤ q` and
`d ∤ b`. Through AnalyticNumberTheoryPartI §0.30, the ray class group of `ℚ` of modulus `(r)∞` is `(ℤ/r)ˣ`, an ideal
`(n)` with `n ≥ 1` prime to `r` going to the class of `n`, and the weight of `(n)` in the sum *rayClassPsi* of
ZerosOfLFunctions §8.7 is `Λ(n)`; so at `K = ℚ`, for a class `a` prime to `r`, that sum is `ψ(t; a, r)`, and
`#Cl_{(r)∞} = φ(r)`. At a fixed modulus §8.7 gives `ψ(t; a, r) = t/φ(r) + O(t exp(−c√log t))` for some `c > 0`, its
exceptional terms being `O(t^β)` with `β < 1` and absorbed by the error. Applied at `r = q` and at `r = qd`, with
`Σ_{1≤b<d} (b/d) = 0`, this gives `|𝓔_q(t)| ≤ C′·t exp(−c√log t)`, hence `|𝓔_q(t)| ≤ C·t(log t)^{−A}` for every `A`
and all large `t`, and for every `t ≥ 2` once `C` is enlarged, `𝓔_q` being bounded on bounded intervals. For `A > 1`
and `y > 1`, `∫_y^∞ t(log t)^{−A}·t^{−2} dt = (log y)^{1−A}/(A − 1)`. With `λ_q`, `G_q`, `c_q` and `R_q` as in
OneSidedPrimeSumBoundsAndAdmissibleData §0.1, writing `1/n − 1/y = ∫_n^y t^{−2} dt` in the definition of `R_q` gives
`R_q(y) = ∫₁^y 𝓔_q(t)t^{−2} dt − c_q` for `y ≥ 1`. By orthogonality modulo `q`, `d` being odd and prime to
`q`, `G_q(s) = Σ λ_q(n)n^{−s} − s/(φ(q)(s − 1))` on `Re s > 1`, and partial summation turns this into
`G_q(s) = s∫₁^∞ 𝓔_q(t)t^{−s−1} dt`; as `s → 1⁺` through real values this tends, by dominated convergence and the bound
with `A > 1`, to `∫₁^∞ 𝓔_q(t)t^{−2} dt`, so the meromorphic function `G_q` has no pole at `1` and
`c_q = Re G_q(1) = G_q(1)` is that integral. Hence `R_q(y) = −∫_y^∞ 𝓔_q(t)t^{−2} dt`, and with `A = B + 2`,
`|R_q(y)| ≤ C(log y)^{−B−1}/(B + 1) ≤ (log y)^{−B}` for `y ≥ 2` with `log y ≥ C/(B + 1)`. (b) Let `1 ≤ n ≤ W^A`
and `W ≤ U ≤ W^A`. At `x = e^U` and at `x = e^{U+W}`, `n ≤ (log x)^A`, so the supposition, with range exponent `A`
and error exponent `A + 2`, gives
`π(e^{U+W}; 1, n) − π(e^U; 1, n) = (Li(e^{U+W}) − Li(e^U))/φ(n) + O(e^{U+W}U^{−A−2})`. For `W ≥ 1` the main term is at
least `e^{U+W}/(2(U + W)n) ≥ e^{U+W}/(4U^{A+1})`, which exceeds the error once `U` is large; so some prime
`p ≡ 1 (mod n)` has `U < log p ≤ U + W`. (d) Let `k ≥ 2` and let `χ` modulo `m^k` have `χ²` principal. If `χ` is
principal, it is induced from the principal character modulo `m²`. Otherwise let `ψ` be the primitive character
inducing `χ` (Mathlib `DirichletCharacter.primitiveCharacter`, `DirichletCharacter.primitiveCharacter_isPrimitive`,
`DirichletCharacter.changeLevel_primitiveCharacter`), of conductor `f ∣ m^k` (`DirichletCharacter.conductor_dvd_level`).
Changing the level is an injective homomorphism of the groups of characters
(`DirichletCharacter.changeLevel_eq_one_iff`), so `ψ²` is trivial because `χ²` is, and its values on units are `±1`;
and `ψ` is not trivial because `χ` is not. So `ψ` is a primitive nonprincipal real character, and by
AnalyticNumberTheoryPartI §0.34a, `f = |D|` for a fundamental discriminant `D` (Mathlib `Int.IsFundamentalDiscr`); by
`Int.isFundamentalDiscr_iff_squarefree`, `f` is an odd squarefree number, or `4` or `8` times one. Every prime factor
of `f` divides `m^k`, hence `m`; so the odd part of `f`, which is squarefree, divides `m`, and the power of `2` in `f`
divides `8`, which divides `m²` because `4 ∣ m`. Hence `f ∣ m²`, and `χ`, which factors through its conductor
(`DirichletCharacter.factorsThrough_conductor`), factors through `m²`, a divisor of `m^k`
(`DirichletCharacter.FactorsThrough.mono`): it is induced from a character modulo `m²`.

(a) *The twisted prime sum behind the remainders `R_q`.* Let `q ≥ 1` and let `d` be an odd prime not dividing `q`.
For `1 ≤ b < d` let `a_b` be the class modulo `qd` with `a_b ≡ 1 (mod q)` and `a_b ≡ b (mod d)`. For real `t ≥ 1` let
`ψ(t; a, r) = Σ_{n≤t, n≡a (mod r)} Λ(n)` and `𝓔_q(t) = ψ(t; 1, q) − Σ_{1≤b<d} (b/d)·ψ(t; a_b, qd) − t/φ(q)`. The
prime number theorem in arithmetic progressions with an error term, ZerosOfLFunctions §8.7 at `K = ℚ`, at the fixed
moduli `q` and `qd`, implies: for every `A > 0` there is `C`, depending on `A`, `q` and `d`, with
`|𝓔_q(t)| ≤ C·t(log t)^{−A}` for every `t ≥ 2`; hence, for `A > 1`, `∫_y^∞ |𝓔_q(t)|t^{−2} dt ≤ C(log y)^{1−A}/(A − 1)`
for every `y ≥ 2`. For the sequence `λ_q` of
OneSidedPrimeSumBoundsAndAdmissibleData §0.1, `𝓔_q(t) = Σ_{n≤t} λ_q(n) − t/φ(q)`; partial summation, with the
constant `c_q` fixed by the Dirichlet series of `λ_q`, turns this bound into the prime number theorem
`|R_q(y)| ≤ (log y)^{−B}`, for every `B > 0` and all large `y`, for the remainders `R_q = R_q^{(d)}` of that section,
which [ShortProof] draws from 2.1 and 1.4 (c), at `q = q₀` and `q = 1`, and which that roadmap's §6.2 derives from
ZerosOfLFunctions §8.7 by the same orthogonality and partial summation.

(b) *Primes in windows.* Suppose the Siegel–Walfisz theorem in its classical form (Montgomery and Vaughan,
Corollary 11.19): for all `A, B > 0` there are `C` and `x₀` with `|π(x; a, n) − Li(x)/φ(n)| ≤ C·x(log x)^{−B}` for
every `x ≥ x₀`, every `n ≤ (log x)^A` and every `a` prime to `n`, `π(x; a, n)` counting the primes `p ≤ x` with
`p ≡ a (mod n)` and `Li(x) = ∫_2^x dt/log t`. Then for every natural number `A` and all large real `W`, depending on
`A` only, for every integer `n` with `1 ≤ n ≤ W^A` and every real `U` with `W ≤ U ≤ W^A`, there is a prime
`p ≡ 1 (mod n)` with `U ≤ log p ≤ U + W`. With `n = m^k` this is 2.2 (c), for every `m ≥ 1` and with a threshold
that does not depend on `m`. The supposition is the statement of the signature `siegel_walfisz_primeCount` of
AnalyticNumberTheoryPartI §0.32, which obtains it, with effective constants, from its §0.34; no section of Layers 1–3
uses it.

(c) *The Tauberian theorem.* 2.1 is an abstract statement, in which no L-function occurs, and this layer names no
published theorem of which it is a case: the Tauberian theorem of AnalyticNumberTheoryPartIII §12.1 and the library's
theorems of Newman and of Wiener–Ikehara cited in 2.1 give limits without a rate. The transfer theorem in Ingham's
form, AnalyticNumberTheoryPartIII §10.2, passes by a contour integral from a zero-free region with a polylogarithmic
bound to an error term for the summatory function of a Dirichlet series with coefficients `O(log n)`, where 2.1 bounds
a Lipschitz function through one Taylor coefficient of its Laplace transform; neither theorem is a case of the other.
The estimates with error terms of ZerosOfLFunctions §8.7 are derived there from the explicit formula with a zero-free
region, not from a Tauberian theorem. The comparison is made for what 2.1 gives with 1.4 (c) for the remainders, which
is (a).

(d) *Real characters modulo `m^k`.* The classification of real primitive characters, AnalyticNumberTheoryPartI
§0.34a, implies 2.2 (a): for every `m ≥ 1` with `4 ∣ m` and every `k ≥ 2`, every Dirichlet character modulo `m^k`
whose square is principal is induced from a character modulo `m²`. The implication uses only the shape of the
conductor of a real primitive character, an odd squarefree number or `4` or `8` times one.

2.2 (c) gives one prime in each window and no count, where (b) comes from an asymptotic count; and the prime number
theorem for `R_q` records no rate beyond every power of `log y`. Statement (a) uses the prime number theorem in
arithmetic progressions at the two fixed moduli `q` and `qd` only, with the error term of ZerosOfLFunctions §8.7, and
needs no uniformity in the modulus. Statement (b) takes the Siegel–Walfisz theorem in its classical form as its
supposition; the published proofs do not make its constants and thresholds effective, so statement (b) gives no
effective threshold. AnalyticNumberTheoryPartI §0.32 states that theorem with effective constants and thresholds,
which it obtains from the exclusion of Landau–Siegel zeros (AnalyticNumberTheoryPartI §0.34); statement (b) does not
depend on that section.

*Needs:* 2.1, 2.2; ZerosOfLFunctions §8.7 (Effective counting in a ray class);
AnalyticNumberTheoryPartI §0.30, §0.34a; Mathlib `legendreSym`, `DirichletCharacter.primitiveCharacter`,
`DirichletCharacter.primitiveCharacter_isPrimitive`, `DirichletCharacter.changeLevel_primitiveCharacter`,
`DirichletCharacter.conductor_dvd_level`,
`DirichletCharacter.changeLevel_eq_one_iff`, `DirichletCharacter.factorsThrough_conductor`,
`DirichletCharacter.FactorsThrough.mono`, `Int.IsFundamentalDiscr`, `Int.isFundamentalDiscr_iff_squarefree`.

### 4.3 Zero-density estimates and the count for quadratic twists

*Origin:* this roadmap's own formulation: the count of 3.5 compared with the zero-density estimate of
AnalyticNumberTheoryPartI §1.7 for Dirichlet L-functions, which implies it for `β > 4/5` and for `δ > 3/89` only.

*Proof route:* (a) is the argument for 3.5 (b): by partial summation a bound `O(X^{1−η})` for the number of bad primes
up to `X` makes `Σ (log d)/d` over the bad primes converge, while `Σ (log p)/p` over all primes `p ≡ a (mod q)`
diverges (Mathlib `ArithmeticFunction.vonMangoldt.not_summable_residueClass_prime_div`). (b) Let `d` be bad for
`(β, H)`, through a character `ξ` modulo `q` and a zero `s` of `L(·, ξ·(·/d))` with `Re s ≥ β` and `|Im s| ≤ H`; then
`Re s < 1` (Mathlib `DirichletCharacter.LFunction_ne_zero_of_one_le_re`). Let `ψ` modulo `q′ ∣ q` be the primitive
character inducing `ξ`. Then `ψ·(·/d)` is primitive of conductor `q′d ≤ qX` (ClassicalArithmeticCompletion §§1.5–1.6)
and induces `ξ·(·/d)`, and `s` is a zero of `L(·, ψ·(·/d))`, the deleted Euler factors having no zero on `Re s > 0`.
For a fixed `ψ` distinct `d` give distinct characters, so `ν(β, H; X)` is at most `φ(q)` times
`Σ_{r≤qX} Σ_{χ primitive mod r} N(β, H′, χ)`, where `H′ = max(H, 2)` and `N(σ, H′, χ)` is the number of zeros `ρ` of
`L(·, χ)` with `σ ≤ Re ρ < 1` and `|Im ρ| ≤ H′`, counted with multiplicity, which AnalyticNumberTheoryPartI §1.7
bounds by `C_ε((qX)^{5+ε}H′^{3+ε})^{1−β}`. For `β > 4/5` choose `ε` with `(5 + ε)(1 − β) < 1` and apply (a). At
`β = 1/2 + 9δ`, the inequality `(5 + ε)(1/2 − 9δ) ≤ 1 − δ/2` reads `δ ≥ (3 + ε)/(89 + 18ε)`, which holds for some
`ε > 0` exactly when `δ > 3/89`. (c) For `β ≤ 4/5` the exponent `(5 + ε)(1 − β)` is at least `(5 + ε)/5 > 1`, and for
`δ ≤ 3/89` the inequality `(5 + ε)(1/2 − 9δ) ≤ 1 − δ/2`, that is `δ ≥ (3 + ε)/(89 + 18ε)`, fails for every `ε > 0`; of
the three other statements named in (c), the first two do not reach that range, by their own hypotheses, and the third
states no zero-density estimate.

Let `q` and `a` be as in 3.5, so that every prime `d ≡ a (mod q)` satisfies `d ≡ 7 (mod 8)` and `gcd(d, q) = 1`. For
real `β`, `H` and `X ≥ 1` let `ν(β, H; X)` be the number of primes `d ≤ X` with `d ≡ a (mod q)` that are bad for
`(β, H)` (3.5).

(a) *From a density bound to the choice of `d`.* If `a` is invertible modulo `q` and `ν(β, H; X) = O(X^{1−η})` as
`X → ∞`, for some `η > 0`, then some prime `d ≡ a (mod q)` is not bad for `(β, H)`.

(b) *What AnalyticNumberTheoryPartI §1.7 gives.* For `1/2 ≤ β ≤ 1`, real `H` and `ε > 0`,
`ν(β, H; X) = O(X^{(5+ε)(1−β)})`, the constant depending on `q`, `ε` and `H`. Hence 3.5 (b) holds for every `β > 4/5`,
and 3.5 (a) for every `δ > 3/89`.

(c) *Where the density estimates stop.* For `1/2 < β ≤ 4/5` the bound of (b) has exponent greater than `1` for every
`ε > 0`, so it is weaker than the trivial bound `ν(β, H; X) ≤ X` and (a) does not apply to it; and for `0 < δ ≤ 3/89`
its exponent at `β = 1/2 + 9δ` is greater than `1 − δ/2` for every `ε > 0`, so it does not give 3.5 (a). Three further
statements are close to this count, and none reaches that range: the log-free density of ExplicitZetaBounds §8.4
counts zeros with `σ ≥ 39/40` only; QuadraticTwistSelectionOverPrimes §2.7c selects primes whose twists have zero-free
boxes `Re s > 1 − δ₀` with `δ₀ < 1/12` only; and AnalyticNumberTheoryPartII §5.29, the quadratic large sieve, is a
mean value of sums of real characters with a fourth moment of their L-functions, and states no zero-density estimate.
A bound `O(X^{1−η})`, with `η > 0` depending on `β`, at every `β > 1/2`, for the number of zeros with `Re s ≥ β` and
`|Im s| ≤ H` of the twists `ψ·(·/d)` with `d ≤ X`, would give 3.5 (b) for every `β > 1/2` through (a); 3.3–3.5 are the
route to 3.5 (b) in that range.

3.5 (a) counts the bad primes `d`, each once, where a zero-density estimate counts the zeros of the twists with
multiplicity and so bounds `ν`.

*Needs:* 3.5; AnalyticNumberTheoryPartI §1.7 (Selberg zero-density input); ClassicalArithmeticCompletion §1.5 (The
Legendre character modulo an odd prime is primitive), §1.6 (The product of primitive characters of coprime levels is
primitive); Mathlib `ArithmeticFunction.vonMangoldt.not_summable_residueClass_prime_div`,
`DirichletCharacter.LFunction_ne_zero_of_one_le_re`, `DirichletCharacter.LFunction_changeLevel`.

### 4.4 Convexity, the functional equation and the theta transformation

*Origin:* this roadmap's own formulation: 1.3 (b), (c) with other powers of `l`, 1.2 and 3.2 (a) as consequences of
the convexity bound, of the functional equation of primitive Dirichlet L-functions (Montgomery and Vaughan,
*Multiplicative Number Theory I* (2007), Corollaries 10.3 and 10.8) and of the transformation formula of the theta
series of a primitive character (Davenport, *Multiplicative Number Theory*, 2nd edition (1980), chapter 9; Montgomery
and Vaughan, §10.1), read for imprimitive characters through the deleted Euler factors.

*Proof route:* (a) Let `ψ` modulo `q′` be the primitive character inducing `χ`; then `ψ̄` induces `χ̄`, and the
deleted Euler factors of both vanish only on `Re s = 0` (Mathlib `DirichletCharacter.LFunction_changeLevel`). For
`0 < Re s < 1` this gives `ord_s L(·, χ) = ord_s L(·, ψ)` and `ord_{1−s} L(·, χ̄) = ord_{1−s} L(·, ψ̄)`, and the
clause *Reflection* of RiemannHypothesisStatementsAndConsequences §9.4 gives `ord_s L(·, ψ) = ord_{1−s} L(·, ψ̄)`. For
`Re s < 0`, Mathlib `DirichletCharacter.IsPrimitive.completedLFunction_one_sub` makes the completed function of `ψ` at
`s` a nonzero multiple of that of `ψ̄` at `1 − s`, which is `Γ_ℝ(1 − s + j)L(1 − s, ψ̄) ≠ 0` as `Re(1 − s) > 1`; by
`DirichletCharacter.LFunction_eq_completed_div_gammaFactor`, `L(·, ψ)` is that completed function divided by
`Γ_ℝ(s + j)`, which has no zero and a simple pole exactly at `s + j ∈ {0, −2, −4, …}`. (b) For nonprincipal `ψ` (so
`q′ ≥ 3`), ExplicitZetaBounds §3.2 with `η = 1/l` gives `|L(s, ψ)| ≤ (q′|1 + s|/(2π))^{(1+η−σ)/2}ζ(1 + η)` for
`1 − 1/l ≤ σ ≤ 1 + 1/l`, `σ = Re s`; there the exponent is at most `1/l`, `q′|1 + s|/(2π) ≤ e^{2l}` for `q′ ≤ e^l` and
`|s| ≤ 3e^l`, and `ζ(1 + 1/l) ≤ 1 + l`, so `|L(s, ψ)| ≤ e²(1 + l)`; for `σ > 1 + 1/l` the Dirichlet series gives
`|L(s, ψ)| ≤ 1 + l`. For trivial `ψ` the form of that section for `ζ`, with the factor `(s − 1)/s` of `f_χ`, gives
`|(s − 1)ζ(s)/s| ≤ 9e²(1 + l)` on the same range, as `3|1 + s|/|s| ≤ 9` for `|s| ≥ 1/2`. The deleted factors are at
most `∏_{p∣q}(1 + p^{−σ}) ≤ exp(e·Σ_{p∣q} 1/p)`, since `p^{1−σ} ≤ e` for `p ≤ q ≤ e^l` and `σ ≥ 1 − 1/l`, and
`Σ_{p∣q} 1/p ≤ (1/log 2)Σ_{p∣q} (log p)/p ≤ (log log q + C)/log 2 ≤ (log l + C)/log 2` for `q ≥ 2`, with `C` absolute
(AnalyticNumberTheoryPartI §3.17); so they are at most a fixed power of `l`. Cauchy's estimate on circles of radius
`1/(2l)` gives the bound for `f_χ′`, as in 1.3 (c). (c) For primitive `χ`, `Σ_{b mod q} χ̄(b)e^{2πibn/q} = χ(n)τ(χ̄)`
for every integer `n`. As `χ(−1) = (−1)^j`, `n ↦ χ(n)w_j(nu)` is even, so `Σ_{n≥1} χ(n)w_j(nu)` is half the sum over
`n ∈ ℤ`. Substituting the expansion of `χ(n)` and applying Poisson summation to each function `y ↦ w_j(yu)e^{2πiby/q}`
(Mathlib's functional equations of the even and odd theta kernels of a residue class, as in 3.2), the Fourier
transform of `y ↦ y^j e^{−πy²/a}` being `ξ ↦ (−i)^j a^{j+1/2}ξ^j e^{−πaξ²}`, and collecting the terms by `N = qm − b`,
gives `θ_χ(1/(qt)) = i^j√q τ(χ̄)^{−1}θ_χ̄(t)`, the sign `χ̄(−1) = (−1)^j` of the substitution `N ↦ −N` turning
`(−i)^j` into `i^j`; and `i^j√q/τ(χ̄) = τ(χ)/(i^j√q)` because `τ(χ)τ(χ̄) = χ(−1)q`.

(a) *The functional equation and 1.2.* Let `χ` be a Dirichlet character modulo `q ≥ 1`, primitive or not, of parity
`j`, and `ord_s` the order of vanishing at `s`. For `0 < Re s < 1`, `ord_s L(·, χ) = ord_{1−s} L(·, χ̄)`. For
`Re s < 0`, `ord_s L(·, χ) = 1` if `s + j ∈ {0, −2, −4, …}` and `0` otherwise. With `L(s, χ) ≠ 0` on `Re s ≥ 1`
(`s ≠ 1`), this gives 1.2, with multiplicities.

(b) *The convexity bound and 1.3.* There are absolute constants `κ ≥ 2` and `l₃` such that for every `l ≥ l₃` and every
Dirichlet character `χ` modulo `q ≤ e^l`, primitive or not: `|f_χ(s)| ≤ l^κ` for every `s` with `Re s ≥ 1 − 1/l` and
`|s| ≤ 3e^l`, and `|f_χ′(s)| ≤ 2l^{κ+1}` for every `s` with `Re s ≥ 1 − 1/(2l)` and `|s| ≤ 2e^l`. This is 1.3 (b), (c)
with `l^κ` and `2l^{κ+1}` in place of `l²` and `2l³`, which serve 1.4 (1.3). For primitive nonprincipal `χ` the
convexity bound alone gives order `l`; the power `κ` comes from the deleted Euler factors.

(c) *The theta transformation and 3.2 (a).* Let `χ ≠ χ₀` be a primitive Dirichlet character modulo `q` of parity `j`,
with root number `ε(χ) = τ(χ)/(i^j√q)`, and take the theta series of 3.1 of parity `j`. For every `t > 0`,
`θ_χ(1/(qt)) = ε(χ)·θ_χ̄(t)`. As `|ε(χ)| = 1` and `θ_χ̄(t)` is the complex conjugate of `θ_χ(t)`, 3.2 (a) is the
absolute value of this identity: it does not record the root number. For even `χ` the identity is the Fricke identity
of HalfIntegralWeightModularForms §4.1, with the parameter `t` of that section equal to `1` and `z` on the imaginary
axis. For both parities, the kernel law of LFunctions §6.8 (`heckeMellinTotal_inv`) over `ℚ`, for the presentation
at its conductor of the Hecke character of `χ`, is this identity with its constant `W`, of absolute value `1` by §6.11,
in place of `ε(χ)`: there the total kernel at `u = qt²` is `q^{−j/2}t^{−j−1/2}θ_χ(t)`. LFunctions writes that kernel as
a Dirichlet theta series only in Checks for single characters, so the identity is stated here.

1.2 does not record multiplicities, 1.3 replaces the bound of order `l` for primitive characters by a power of `l`,
and 3.2 (a) does not record the root number.

*Needs:* 1.1, 1.2, 1.3, 3.1, 3.2; ExplicitZetaBounds §3.2 (Rademacher's convexity bound); AnalyticNumberTheoryPartI
§3.17 (Logarithmic weight of prime divisors); RiemannHypothesisStatementsAndConsequences §9.4 (Dirichlet characters),
clause *Reflection*; HalfIntegralWeightModularForms §4.1 (The unary theta series and their modularity); Mathlib
`DirichletCharacter.LFunction_changeLevel`, `DirichletCharacter.IsPrimitive.completedLFunction_one_sub`,
`DirichletCharacter.LFunction_eq_completed_div_gammaFactor`, `HurwitzZeta.evenKernel_functional_equation`,
`HurwitzZeta.oddKernel_functional_equation`, `DirichletCharacter.norm_gaussSum_stdAddChar`.

## Downstream consumers

These sections cite this roadmap:

- OneSidedPrimeSumBoundsAndAdmissibleData §0.2 (the one-sided criterion for a zero-free half-plane): 3.5 (b), for the
  prime `d` of a class whose twists have no zero in the box below a given zero.
- OneSidedPrimeSumBoundsAndAdmissibleData §3.7 (admissible data exist at every large integer): 2.2 (c) with
  `m = q₀d`, for the primes `p₀`, `p₁` and the prime level `N` of the data, `≡ 1` modulo a power of `q₀d`, with
  logarithm in a prescribed window.
- IdelicReciprocityCountsAndCyclotomicClassGroups §10.2 (b) (the trivial zeros, for Voronoi-type congruences): 1.2 at
  the negative integers, for the trivial zeros of imprimitive characters.

[ShortProof] uses four more results of this roadmap in proofs of sections that cite existing roadmap sections, Mathlib
or the library for them: 2.1 with 1.4 (c) in OneSidedPrimeSumBoundsAndAdmissibleData §6.2, for the prime number
theorem `|R_q(y)| ≤ (log y)^{−B}` at `q = q₀` and `q = 1`, which that section derives from ZerosOfLFunctions §8.7;
1.1 (b)–(d) in OneSidedPrimeSumBoundsAndAdmissibleData §0.2, for the transform of the remainder
of the prime sum and its residues; 1.2 in the open strip in OneSidedPrimeSumBoundsAndAdmissibleData §6.4 (b), the strip
form on the critical line; and 1.1 (d), for the twist by `(·/d)` of the character modulo `1`, in
ThetaFunctionsAndUnitsOfCMLattices §5.4.

## What the library already provides

- Non-vanishing of `L(s, χ)` on `Re s ≥ 1` for every character: Mathlib `DirichletCharacter.LFunction_ne_zero_of_one_le_re`.
- The inequality `|L(σ, χ₀)³L(σ + it, χ)⁴L(σ + 2it, χ²)| ≥ 1` for `σ > 1`: Mathlib
  `DirichletCharacter.norm_LSeries_product_ge_one` and its L-function form `DirichletCharacter.norm_LFunction_product_ge_one`.
- The functional equation of a primitive character: Mathlib `DirichletCharacter.IsPrimitive.completedLFunction_one_sub`.
- For primitive `χ` and `Re s ≤ 0`, the zeros of `L(s, χ)` are the poles of the gamma factor (`s = 0` at modulus `1`
  excepted): Mathlib `DirichletCharacter.LFunction_eq_zero_iff_of_re_nonpos`.
- `L(s, χ)` of an induced character as the primitive one times the deleted Euler factors: Mathlib
  `DirichletCharacter.LFunction_changeLevel`.
- `|τ(χ)| = √q` for a primitive character modulo `q`: Mathlib `DirichletCharacter.norm_gaussSum_stdAddChar`; Tau Ceti
  `DirichletCharacter.IsPrimitive.norm_gaussSum`.
- A bound for `L(s, χ)` linear in the modulus and the height on `Re s > 0`, for `χ ≠ χ₀`: Tau Ceti
  `DirichletCharacter.norm_LFunction_le_level_mul_norm_div_re`.
- Landau's theorem for Dirichlet series with nonnegative coefficients: Tau Ceti `TauCeti.LSeries.landau`.
- The theta kernels of one residue class and their inversion formulas, and the Mellin transform of a sum of Gaussians:
  Mathlib `HurwitzZeta.evenKernel_functional_equation`, `HurwitzZeta.oddKernel_functional_equation`,
  `hasSum_mellin_pi_mul_sq`.
- The divergence of `Σ_{p≡a (mod q)} (log p)/p` for an invertible class `a`: Mathlib
  `ArithmeticFunction.vonMangoldt.not_summable_residueClass_prime_div`.

On Tau Ceti's main branch, later than the revision pinned here:

- The non-vanishing of the deleted Euler factors on `Re s > 0`:
  `DirichletCharacter.prod_one_sub_mul_prime_cpow_ne_zero`.
- The Pólya–Vinogradov inequality `√q(1 + log q)` for primitive `χ ≠ χ₀` on every interval:
  `DirichletCharacter.norm_sum_range_add_le`.
- The bound `|L(s, χ)| ≤ q(|s − 1|^{−1} + 1 + |s|/Re s)` on `Re s > 0`, for every `χ` (`s ≠ 1` if `χ` is principal):
  `DirichletCharacter.norm_LFunction_le`.

## Results taken from other roadmaps

- The Pólya–Vinogradov inequality for every nonprincipal character, in particular
  `|Σ_{1≤v≤X} χ(v)| ≤ 2√q(1 + log q)` for `χ ≠ χ₀` modulo `q`: ExplicitCharacterSumsAndSieves §3.2 (used in 3.4). The
  bound in this form also follows from the reduction to the primitive character, ExplicitCharacterSumsAndSieves §0.6,
  with the bound `√q*(1 + log q*)` for a primitive character of conductor `q*` and `2^{ω(r)} ≤ 2√r`, where `r` is the
  product of the primes that divide `q` but not `q*`, and `ω(r)` is the number of distinct primes dividing `r`. That
  bound for primitive characters is on Tau Ceti's main branch, later than the revision pinned here
  (`DirichletCharacter.norm_sum_range_add_le`).
- Landau's theorem in one-sided form: a measurable `g` with `g(u) ≤ e^{βu}` for large `u`, whose transform
  `∫_0^∞ g(u)e^{−su} du` continues meromorphically with positive leading coefficients at its real poles right of `β`,
  has no pole in `Re s > β`: PositivityOfDirichletSeriesWithKernels §6.4 (b). Used by OneSidedPrimeSumBoundsAndAdmissibleData
  §0.2 (the one-sided criterion), with `g(u) = R_q(e^u)e^u` for the remainder `R_q` of that roadmap, simple poles and
  residues of nonnegative real part at the real points.
- The classification of real primitive characters: a real primitive nonprincipal Dirichlet character of conductor `f`
  is the Kronecker character of a fundamental discriminant `D` with `|D| = f`: AnalyticNumberTheoryPartI §0.34a (used
  in 4.2 (d)).
- The expansion of the logarithmic derivative near the line one, uniform in the modulus, for every Dirichlet
  character: at most `C log(q(|t| + 2))` zeros in the disc of radius `3` about `2 + it`, and the `r`-th Taylor coefficient
  of `E_χ′/E_χ` minus their contribution bounded by `C log(q(|t| + 2))2^{−r}`: RieszSumsOverPrimesAndExceptionalZeros
  §0.30b (used in 2.2 (b)).
- The primitivity of `ψ·(·/d)` for primitive `ψ` modulo `q′` and an odd prime `d ∤ q′`: ClassicalArithmeticCompletion
  §§1.5–1.6 (used in 3.5 and 4.3).
- The classical zero-free region for every Dirichlet character, with at most one exceptional zero, the region for `ζ`,
  and the local count of zeros: ZerosOfLFunctions §6.4, §6.2, §4.4 (used in 4.1; §6.4 also in 2.2 (b)).
- The identification of Dirichlet characters with ray class characters of `ℚ`, the local expansion of `L′/L` for
  primitive characters and the bound for `ζ′/ζ + 1/(s − 1)` to the right of the classical curve:
  AnalyticNumberTheoryPartI §0.30 (paragraph §0.30a), §0.33 (paragraph §0.33a) (used in 4.1; §0.30 also in 4.2).
- The classical bound for the logarithmic derivative of one Hecke L-function, with constants depending on the
  character: AnalyticNumberTheoryPartIII §10.3 (used in 4.1).
- The prime number theorem with an error term in a ray class, at `K = ℚ` and a fixed modulus: ZerosOfLFunctions §8.7
  (used in 4.2 (a)).
- The zero-density estimate for the primitive characters of bounded conductor: AnalyticNumberTheoryPartI §1.7 (used in
  4.3).
- Rademacher's convexity bound for primitive Dirichlet L-functions and for `ζ`: ExplicitZetaBounds §3.2 (used in 4.4).
- `Σ_{p∣N} (log p)/p ≤ log log N + C` for `N ≥ 2`: AnalyticNumberTheoryPartI §3.17 (used in 4.4).
- The reflection of the zeros of a primitive L-function in the open strip, with multiplicities:
  RiemannHypothesisStatementsAndConsequences §9.4, clause *Reflection* (used in 4.4).
- The Fricke identity of the theta series of a primitive even character: HalfIntegralWeightModularForms §4.1 (used in
  4.4).

## References

- `[ShortProof]`: the folder `grh` of <https://github.com/lsernau/grh-lean> at commit
  `72fead102f663d5c7a407964a13dc0cf9d977207`; this roadmap covers `src/Lib/Analytic` (whose files `Landau` and
  `PolyaVinogradov` prove results that it takes from other roadmaps) and the definitions `New.entireL` and
  `New.quadTwist` in `src/Lib/General/NumberTheory/ImaginaryQuadraticField`.
- H. Davenport, *Multiplicative Number Theory*, 2nd edition, revised by H. L. Montgomery, Graduate Texts in
  Mathematics 74, Springer (1980).
- D. R. Heath-Brown, *A mean value estimate for real character sums*, Acta Arith. 72 (1995).
- M. Jutila, *On mean values of Dirichlet polynomials with real characters*, Acta Arith. 27 (1975).
- H. L. Montgomery, R. C. Vaughan, *Multiplicative Number Theory I. Classical Theory* (2007).
