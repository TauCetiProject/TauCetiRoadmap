# Roadmap: Hoffstein–Lockhart for holomorphic forms of level one

**Summary.** Let f be a nonzero holomorphic Hecke cusp form of even weight k ≥ 12
for SL₂(ℤ). Write a(1) for its first Fourier coefficient and N(f) for its
Petersson norm. Prove, with an absolute implied constant,

    |a(1)| √(Γ(k)/(4π)ᵏ) ≪ N(f) √log(3k).

The key identity expresses the square of the left side
in terms of N(f)² and the finite adjoint value at one. A second result
excludes zeros of the adjoint function throughout a complex disc about one
of radius c/log(3k), for an absolute c > 0.

**GL2AutomorphicRepresentationsAndTransfer** relates the classical form to
its unitary representation. **AutomorphicGaloisRepresentations** supplies
Ramanujan at the finite places. **ModularityAndLanglandsExtensions** supplies
the lower bound at one and the symmetric power lifts.
**AutomorphicLFunctionsAndLocalFactors** supplies analytic continuation,
functional equations and strip bounds for the lifts.

Layer 1 fixes the Hecke and L-function normalizations. Layer 2 evaluates the
Rankin–Selberg residue. Layer 3 proves the zero-free disc. Layer 4 combines
the residue with the lower bound at one. The first-coefficient estimate
uses Layers 1 and 2 independently of Layer 3.

## Conventions

Use [`CuspForm`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/ModularForms/Basic.html#CuspForm)
and the coefficients of
[`qExpansion`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/ModularForms/QExpansion.html#UpperHalfPlane.qExpansion)
at period one. For z = x + iy put

    f(z) = ∑_{n≥1} a(n) exp(2πinz),
    N(f)² = ∫_𝓕 |f(z)|² yᵏ dx dy/y².

Here 𝓕 is the standard full-level fundamental domain, of area π/3.
Use the real part of `CuspForm.peterssonInnerFd f f`. All L-functions
use unitary normalization with centre 1/2. Values at one omit the
archimedean factors. Write L = log(3k).

## Layer 1: from Hecke eigenforms to the adjoint function

### 1.1 The prime equations

Use `TauCeti.heckeTCuspLevelOne` and
`TauCeti.qExpansion_coeff_heckeTCuspLevelOne`. The coefficient of index m
of Tₙ f is

    ∑_{d ∣ gcd(m,n)} d^(k−1) a(mn/d²).

For n = p prime, supply `NeZero p` from primality. Use the formula and
uniqueness of the q-expansion to identify Tₚ f = Aₚ f with

    Aₚ a(m) = a(mp) + 𝟙_{p ∣ m} p^(k−1) a(m/p)    (m ≥ 0).

The last term is zero unless p divides m. For f ≠ 0 the prime equations
make the line ℂf stable under every Tₚ. Choose a newform g indexing a
nonzero coordinate of f in `TauCeti.levelOneNewformBasis`. By
`TauCeti.levelOneNewformBasis_mem_of_forall_prime` the corresponding
basis vector b(g) lies in ℂf. It has the same Fourier coefficients as g.
Writing b(g) = c f and comparing first coefficients gives 1 = c a(1).
Thus a(1) ≠ 0 and f/a(1) = b(g). Apply
`TauCeti.heckeTCuspLevelOne_levelOneNewformBasis` to obtain
Tₙ f = (a(n)/a(1)) f for every n ≥ 1.

Define

    λ(n) = a(n) n^(-(k−1)/2) / a(1)    (n ≥ 1).

Use positive real powers, coerced to ℂ. Prove invariance under nonzero
scalar multiplication. Apply the two coefficient identities listed under
“From Tau Ceti” to `g.toEigenformAwayFromLevel` with `g.isNorm`. Every
positive index is coprime to 1 and the character is trivial. Dividing the
coefficient of index n by n^((k−1)/2) gives multiplicativity
on coprime arguments and λ(p^(j+2)) = λ(p)λ(p^(j+1)) − λ(p^j).
Comparing the coefficient of index m in the two expressions for Tₙ f
and dividing by a(1)(mn)^((k−1)/2) gives

    λ(m)λ(n) = ∑_{d ∣ gcd(m,n)} λ(mn/d²)    (m,n ≥ 1).

*Needs:* Tau Ceti level-one Hecke operators, newform basis and coefficient identities. Mathlib modular forms and q-expansions.

**Check.** The cases m = 1 and m = p give Aₚ = a(p)/a(1) and
λ(p²) = λ(p)² − 1.

### 1.2 Unitary local parameters

Identify the representation π of f/a(1) over ℚ. It has trivial central
character, lowest weight k and conductor one. Match its unramified
Satake roots αₚ, αₚ⁻¹ with λ(p) = αₚ + αₚ⁻¹. In passing from the
algebraic representation of weight parameter w = k − 2 to π use the
twist |det|^(w/2). In the convention of AutomorphicFormsOnReductiveGroups
§§5.2 and 7.2–7.3 the infinity type Dₖ(2−k) of the cohomological
twist becomes Dₖ(0). Check regular algebraicity for the former using
the two distinct weights 0 and k−1. Apply finite-place Ramanujan
in the unitary normalization. Both roots have modulus one.

Deduce reality of λ(n) and |λ(n)| ≤ d(n), the number of positive
divisors. Use the following identity, valid also for coincident roots.

    λ(pʲ) = ∑_{r=0}^j αₚ^(j−2r).

To rule out CM, suppose π is isomorphic to π twisted by χ. Comparing
central characters gives χ² = 1. At every finite place the parameter
of π is unramified, so χ is trivial on inertia and hence on the local
units. It is trivial on the positive reals by connectedness. Triviality
on the rational number −1 now fixes its sign at infinity, and triviality
on each rational prime p gives χₚ(p) = 1. Thus χ is trivial.

*Needs:* §1.1. GL2AutomorphicRepresentationsAndTransfer §R16.6.1. AutomorphicFormsOnReductiveGroups §5.2. AutomorphicFormsOnReductiveGroups §§7.2–7.3. AutomorphicGaloisRepresentations §4.2.

### 1.3 The finite adjoint function

Identify the degree-three standard function of Sym²π with the adjoint
function A₁, using the trivial central character. Use the symmetric
power conventions of ModularityAndLanglandsExtensions §§1.12 and 1.15.
For the cuspidal lift Sym²π the Euler factor at p in Re s > 1 is

    ∏_{r=−1}^1 (1 − αₚ^(2r) p^(−s))⁻¹.

Prove absolute and locally uniform convergence of the product and of
its logarithm series, nonvanishing there and conjugation symmetry.
Identify the continuation at one with the finite value used in
ModularityAndLanglandsExtensions §4.41 by matching all factors in
the half-plane of convergence and using uniqueness of continuation.

For the continuation, pair Sym²π with the trivial character of GL₁ in
AutomorphicLFunctionsAndLocalFactors §AL.3.9.4. Tensoring with this
character leaves every local parameter unchanged. The ranks differ,
so the contragredient norm-twist pole case is impossible. Identify the
finite function by multiplying the entire completion by the reciprocal
of its gamma factor Γℝ(s+1) Γℂ(s+k−1), where

    Γℝ(s) = π^(−s/2) Γ(s/2),    Γℂ(s) = 2(2π)^(−s) Γ(s).

The two opposite weights of the symmetric square at infinity give
Γℂ(s+k−1), and the middle line carries the sign character.
For the all-place symmetric power convention see Newton–Thorne, pp. 1–2,
Theorem A with n = 3. For the classical normalization see
Holowinsky–Soundararajan, §2, (2.1)–(2.2).

*Needs:* §1.2. ModularityAndLanglandsExtensions §1.12. ModularityAndLanglandsExtensions §1.15. AutomorphicLFunctionsAndLocalFactors §AL.3.9. Mathlib complex gamma function and identity theorem.

**Check.** The trace at p is λ(p)² − 1.

## Layer 2: the exact Rankin–Selberg identity

### 2.1 Specialize the strip residue to level one

Use `TauCeti.EisensteinSeries.tendsto_sub_one_mul_realAnalyticEisenstein`
at N = 1 for the residue 3/π. For the unfolded integral specialize
`CuspForm.tendsto_sub_one_mul_setIntegral_norm_sq_mul_im` at N = 1
with trivial character. Transport f to the mapped Γ₁(1) space, prove
membership in `TauCeti.cuspFormCharSpace` for that character and
identify the index after adjoining the centre with one. Reduce
`CuspForm.peterssonInnerCosets` to `CuspForm.peterssonInnerFd` by the
single coset. Thus for s real and tending to 1 from above,

    I(s) = ∫_{0≤x<1, y>0} |f(x+iy)|² y^(k+s) dx dy/y²,
    (s−1) I(s) → (3/π) N(f)².

This step applies to any level-one cusp form. No Hecke hypothesis is needed.

*Needs:* Tau Ceti real analytic Eisenstein series, Petersson pairings and Rankin–Selberg strip residue. Mathlib congruence subgroups.

### 2.2 Mellin evaluation and Euler factors

For real s > 1 apply Parseval on each horizontal line using
`UpperHalfPlane.hasSum_norm_sq_qExpansion_coeff_mul_exp` at period one.
Use nonnegativity to exchange the remaining
sum and integral. Integrating exp(−4πny) y^(k+s−2) gives

    I(s) = Γ(k+s−1) |a(1)|² (4π)^(−(k+s−1)) ∑_{n≥1} λ(n)² n^(−s),
    ∑_{n≥1} λ(n)² n^(−s) = ζ(s) A₁(s) / ζ(2s).

For the second identity use the recurrence of §1.1 to prove

    (1−X)(1−αₚ²X)(1−αₚ⁻²X) ∑_{j≥0} λ(pʲ)² Xʲ = 1+X.

Justify the product by the divisor bound and the convergent local
majorants ∑ (j+1)² p^(−js) = 1 + Oₛ(p^(−s)). Multiply by s−1 and use
§2.1, the residue one of ζ and ζ(2) = π²/6. Deduce

    |a(1)|² Γ(k) (4π)^(−k) A₁(1) = (π/2) N(f)².

Prove positivity of A₁(1) and covariance of the formula under scaling f.

*Needs:* §§1.1–1.3. §2.1. Mathlib Fourier series, integration of nonnegative sums, gamma integrals and Riemann zeta.

**Check.** The constant is (3/π) ζ(2) = π/2 for the specified area.

## Layer 3: a uniform zero-free disc

### 3.1 Uniform bounds for the two lifts

For j = 2 construct the degree-five function A₂ of Sym⁴π by the same
all-place identification as in §1.3, with −2 ≤ r ≤ 2 in its local
product. Use Newton–Thorne, Theorem A with n = 5, for the cuspidal
lift. For both j = 1, 2 the twist returning the algebraic symmetric
power to unitary normalization is |det|^(jw). Pair with the trivial
GL₁ character as in §1.3. Match the real Weil parameters in pairs of
opposite weights, with sign to the power j on the middle line. Obtain
the archimedean factor

    Γℝ(s + (j mod 2)) ∏_{ℓ=1}^j Γℂ(s + ℓ(k−1)).

Specialize AutomorphicLFunctionsAndLocalFactors §§AL.3.9.2–AL.3.9.4
to obtain entire self-dual completions of conductor one, with root
numbers of modulus one and bounded on every fixed vertical strip for
each f. Check the conductor and duality at each place.

Prove |Aⱼ(s)| ≤ (3k)^B for |s−2| ≤ 3/2 with one absolute B.
Use the Euler product for Re s ≥ 2 and the functional equation at
Re s = −1. For the ratio of each pair of complex gamma factors
the shift is three, so gamma recurrence gives a polynomial bound in
k + |Im s| + 3. For the real gamma factor put z = (s + (j mod 2))/2.
Conjugating the numerator preserves its modulus. Up to a fixed power
of π the resulting quotient is

    Γ(z+3/2) / Γ(z) = z(z+1) B(z+3/2, 1/2) / Γ(1/2),

where B(·,·) denotes the beta integral. Its absolute value is
O((1+|Im s|)²) by Re(z+3/2) ≥ 1. Interpret reciprocal gamma at
poles by continuity.

On −1 ≤ Re s ≤ 2, boundedness of each completion gives at most
exponential growth in |Im s| for the finite function, with constants
allowed to depend on f. Indeed on a fixed strip in z choose an integer
n > max(0, sup Re z) and use, for |Im z| ≥ 1,

    1/Γ(z) = Γ(1+n−z) sin(π(z−n)) / (π ∏_{r=1}^n (z−r)).

Bound the gamma integral by the integral of its modulus. The central
part follows by continuity of reciprocal gamma. Divide Aⱼ(s) by
(k+3+s)^M with M fixed large enough for absolute bounds on both
boundary lines. Apply `PhragmenLindelof.vertical_strip` to the quotient.
The growth hypothesis holds with c = 1/2 < π/3 since a single
exponential is dominated by exp(C exp(c |Im s|)). Restore the polynomial
factor on the disc.

*Needs:* §1.3. ModularityAndLanglandsExtensions §1.15. AutomorphicLFunctionsAndLocalFactors §AL.3.9. Mathlib gamma recurrence, reflection, beta integral and Phragmén–Lindelöf theorem.

### 3.2 Specialize the local logarithmic derivative

Let H be analytic on a neighbourhood of the closed disc |s−2| ≤ 3/2,
with |H(2)| ≥ 1 and boundary modulus at most (3k)^B. Apply
`AnalyticOnNhd.sum_divisor_le_log_div_log` with radii 5/4 and 3/2
and `TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le` with radii
1, 5/4 and 3/2. The boundary ratio can be taken to be (3k)^B.
There are O_B(L) zeros in |ρ−2| ≤ 5/4, counted with multiplicity.
For |s−2| ≤ 1 and H(s) ≠ 0 obtain

    H′(s)/H(s) = ∑_{|ρ−2|≤5/4} ord_ρ(H)/(s−ρ) + O_B(L).

Make explicit the passage from the divisor sum to zeros of a holomorphic
function. Show that if H is zero free in Re s > 1 and σ is real with
1 < σ ≤ 2, every term in the sum has nonnegative real part.

*Needs:* Tau Ceti Jensen and local logarithmic derivative estimates. Mathlib analytic orders and divisors.

**Check.** A zero of order three contributes 3/(s−ρ).

### 3.3 Excluding zeros near one

Use the argument of Goldfeld–Hoffstein–Lieman, pp. 178–180, comparing
zero and pole multiplicities. Their lemma counts real zeros. For a complex disc
use the real parts in §3.2 as follows. Put

    D = ζ² A₁³ A₂,    H(s) = ((s−1)ζ(s))² A₁(s)³ A₂(s),

using the analytic extension of (s−1)ζ(s) with value 1 at s = 1.
For real σ > 1 the logarithm of D(σ) is the absolutely convergent
sum over primes p and m ≥ 1 of

    (2 + αₚ^(2m) + αₚ^(−2m))² p^(−mσ) / m.

Each term is real, nonnegative and decreasing in σ in the weak sense.
Thus H(2) ≥ 1 and D′(σ)/D(σ) ≤ 0. By §3.1 and boundedness of the
regularized zeta factor, H satisfies §3.2 for an absolute exponent.
It has no zeros in Re s > 1.

At σ = 1 + a/L with 0 < a < 1/10, the sum of the real parts in §3.2
is at most 2L/a + C L, for an absolute C independent of a. If A₁
vanishes at ρ with |ρ−1| ≤ a/(10L), then |ρ−2| < 5/4 and the
multiplicity in H is at least three. This one term contributes at least

    3 (σ−Re ρ) / |σ−ρ|² ≥ (270/121) L/a.

Choose a once with 2 + Ca < 270/121. This proves that A₁ has no zeros
in the closed disc |s−1| ≤ a/(10L).

*Needs:* §§3.1–3.2. Mathlib Riemann zeta residue and removable singularities.

**Check.** The local coefficient vanishes for αₚ^(2m) = −1. Replacing
the cube by a square loses the strict inequality against the double pole.

## Layer 4: the first Fourier coefficient

### 4.1 Uniform estimates

Apply the lower bound in ModularityAndLanglandsExtensions §4.41,
“The two analytic mass estimates”, with F = ℚ, T = k and ν = 1.
The single weight satisfies the growth condition. Normalize the
lowest-weight vector to have unit mass, which does not change π.
Section 1.2 gives the finite-place Ramanujan hypothesis and §1.3
identifies L₁ there with A₁(1). Thus A₁(1) ≫ 1/log k ≥ 1/L.
For the lower bound see Marshall, §9, (77) in arXiv v2, p. 49.

Substitute in §2.2 and take square roots. Prove the homogeneous bound
and its consequence for the alternative coefficient scale

    |a(1)| √(Γ(k)/(4π)ᵏ) ≪ N(f) √L,
    ρ_f(n) = a(n) n^(−(k−1)/2) √(Γ(k−1)/(4π)^(k−1))    (n ≥ 1),
    |ρ_f(1)|² ≪ N(f)² L/(k−1).

The first line is [`hoffstein_lockhart_level_one_log`](Suggested.lean).
One absolute constant works for all k ≥ 12 and all scalings of f.
The zero form satisfies the inequality trivially, and a nonzero
level-one cusp form has even weight.

For N(f) = 1 and any ε > 0, the first bound gives
|a(1)| √(Γ(k)/(4π)ᵏ) ≪_ε k^ε since √log(3k) ≪_ε k^ε.

*Needs:* §§1.1–1.3. §2.2. ModularityAndLanglandsExtensions §4.41. Mathlib real powers, logarithms and factorials.

**Check.** The ratio of the squared scale for ρ_f(1) to the squared
scale in the first line is 4π/(k−1).

## Scope and ownership

This roadmap concerns holomorphic forms over ℚ at level one. It owns
the conversion to the classical Petersson normalization, the exact
residue identity, the coefficient estimates and the complex zero-free
disc. ModularityAndLanglandsExtensions §4.41 owns the lower bound at
one. The disc in §3.3 controls a neighbourhood of one and is independent
of that bound. AutomorphicLFunctionsAndLocalFactors §AL.3.16 covers
the Maass formula.

## Exact supplier contracts

### From Tau Ceti

* [Level-one Hecke operators](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/ModularForms/LevelOne/Hecke.lean)
  supply `TauCeti.heckeTCuspLevelOne` and
  `TauCeti.qExpansion_coeff_heckeTCuspLevelOne` for §1.1.
* [The level-one eigenbasis](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/ModularForms/LevelOne/Eigenbasis.lean)
  supplies `TauCeti.levelOneNewformBasis`,
  `TauCeti.levelOneNewformBasis_mem_of_forall_prime` and
  `TauCeti.heckeTCuspLevelOne_levelOneNewformBasis` for §1.1.
  Use `TauCeti.coe_levelOneNewformBasis_apply` to read the same Fourier
  coefficients on both spaces. The level and character identifications
  and Hecke comparison are `TauCeti.cuspFormGamma1OneEquiv`,
  `TauCeti.cuspFormCharSpace_one_level_one` and
  `TauCeti.heckeTCuspLevelOne_cuspFormGamma1OneEquiv`.
  [The new subspace](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/ModularForms/Newforms/Basic.lean)
  is the whole space by `TauCeti.cuspFormsNew_one`.
* [Newforms](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/ModularForms/Newforms/Newform.lean)
  supplies `HeckeRing.GL2.Newform` and `HeckeRing.GL2.Newform.qExpansion_coeff_one`.
  [The coefficient identities](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/ModularForms/Newforms/Coefficient.lean)
  for §1.1 are `HeckeRing.GL2.EigenformAwayFromLevel.qExpansion_coeff_mul`
  and `HeckeRing.GL2.EigenformAwayFromLevel.qExpansion_coeff_prime_pow_add_two`.
  [The level-one weight restriction](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/ModularForms/LevelOne/Newform.lean)
  in §4.1 follows from `TauCeti.subsingleton_cuspForm_levelOne`.
* [Real analytic Eisenstein series](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/ModularForms/EisensteinSeries/RealAnalytic.lean)
  supplies `TauCeti.EisensteinSeries.realAnalyticEisenstein` and
  `TauCeti.EisensteinSeries.tendsto_sub_one_mul_realAnalyticEisenstein`.
  [Rankin–Selberg](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/ModularForms/Petersson/RankinSelberg.lean)
  supplies `CuspForm.tendsto_sub_one_mul_setIntegral_norm_sq_mul_im`,
  including unfolding and passage to the residue in §2.1.
* [Jensen's formula](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Complex/JensenFormula.lean)
  supplies `AnalyticOnNhd.sum_divisor_le_log_div_log`.
  [Local logarithmic derivatives](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Complex/LocalLogDeriv.lean)
  supply `TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le` for §3.2,
  using the Borel–Carathéodory estimate
  `Complex.norm_deriv_le_of_forall_mem_ball_re_le`.

### From Mathlib

Use the level-one space, q-expansion API and congruence subgroups in
§§1.1 and 2.1. Use Fourier Parseval, Tonelli, the gamma integral and
the zeta residue in §2.2. For §3.1 use `Complex.Gamma_add_one`,
`Complex.Gamma_mul_Gamma_one_sub`, `Complex.Gamma_mul_Gamma_eq_betaIntegral`
and [`PhragmenLindelof.vertical_strip`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Complex/PhragmenLindelof.html#PhragmenLindelof.vertical_strip).

### From GL2AutomorphicRepresentationsAndTransfer

[§R16.6.1](../GL2AutomorphicRepresentationsAndTransfer/README.md) supplies
the primitive correspondence, including conductor, central character,
discrete series and normalized finite Whittaker coefficients.

### From AutomorphicFormsOnReductiveGroups

[§§5.2 and 7.2–7.3](../AutomorphicFormsOnReductiveGroups/README.md)
identify the cohomological twist of the holomorphic discrete series
and the unitary adelization used in the primitive correspondence.

### From AutomorphicGaloisRepresentations

[§4.2](../AutomorphicGaloisRepresentations/README.md) gives Ramanujan–Petersson
at the unramified places of the Hilbert eigenform over ℚ.

### From ModularityAndLanglandsExtensions

[§§1.12 and 1.15](../ModularityAndLanglandsExtensions/README.md) give
the all-place convention and the degree-three and degree-five cuspidal
lifts of a non-CM regular algebraic form. [§4.41](../ModularityAndLanglandsExtensions/README.md)
supplies the inverse-logarithmic lower bound in the full-level family
with trivial central character, finite Ramanujan and uniformly growing weights.

### From AutomorphicLFunctionsAndLocalFactors

[§AL.3.9](../AutomorphicLFunctionsAndLocalFactors/README.md), specifically
§§AL.3.9.2–AL.3.9.4, supplies the continuation, functional equation
and boundedness on finite vertical strips for the completed Rankin–Selberg
functions of unequal ranks. Here the second representation is trivial on GL₁.

## References

* J. Hoffstein and P. Lockhart, [Coefficients of Maass forms and the Siegel zero](https://doi.org/10.2307/2118543),
  Annals of Mathematics 140 (1994), 161–176. Corollary 0.3 concerns Maass
  forms. See the [remark on p. 164](https://www.math.columbia.edu/~goldfeld/CoeffMaassForms.pdf#page=5)
  for the holomorphic weight aspect.
* D. Goldfeld, J. Hoffstein and D. Lieman, [An effective zero-free region](https://doi.org/10.2307/2118544),
  appendix to the preceding paper, 177–181. See the [remark and lemma on
  pp. 178–179](https://www.math.columbia.edu/~goldfeld/EffectiveZeroFreeRegion.pdf#page=3)
  and the [multiplicity argument on pp. 179–180](https://www.math.columbia.edu/~goldfeld/EffectiveZeroFreeRegion.pdf#page=4).
* J. Newton and J. A. Thorne, [Symmetric power functoriality for holomorphic modular forms](https://www.numdam.org/item/10.1007/s10240-021-00127-3.pdf#page=2),
  Publications Mathématiques de l’IHÉS 134 (2021), 1–116, Theorem A.
* R. Holowinsky and K. Soundararajan, [Mass equidistribution for Hecke eigenforms](https://arxiv.org/pdf/0809.1636v1#page=6),
  Annals of Mathematics 172 (2010), §2, p. 1523, (2.1)–(2.2).
  The same equations are on pp. 6–7 of arXiv v1.
* S. Marshall, [Mass equidistribution for automorphic forms of cohomological type on GL₂](https://arxiv.org/pdf/1006.3305v2#page=49),
  §9, equation (77) in arXiv v2.
