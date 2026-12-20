# Roadmap: function field arithmetic — algebraic curves, Part II

**Summary.** A function field in one variable over a finite field `𝔽_q` is the field of rational
functions on a curve over `𝔽_q`. Its arithmetic runs parallel to that of number fields. This roadmap
is the second part of [AlgebraicCurves](../AlgebraicCurves/README.md). Its global statements concern
a function field `F` whose exact constant field is a finite field `k = 𝔽_q`: every element of `F`
algebraic over `k` lies in `k`. Layers 1, 3 and 4 work in broader settings, stated there.

The first main theorem is the rationality of the zeta function. Let `g` be the genus of `F` and `h`
the number of divisor classes of degree zero. The coefficient of `T^n` in the zeta function `Z(T)`
counts the effective divisors of degree `n`. Then `L(T) = (1−T)(1−qT)Z(T)` is a polynomial with
integer coefficients of degree exactly `2g`, with constant term `1` and leading coefficient `q^g`.
It satisfies `L(T) = q^g T^(2g) L(1/(qT))` and `L(1) = h`. For `y² = x³+x+1` over `𝔽_5`,
`L = 1+3T+5T²` and `h = 9`. The curve's point counts over `𝔽_q`, …, `𝔽_{q^g}` determine `L`. The
Riemann hypothesis for `L` is imported from DeligneWeightsAndPurity and SchemeAndStackFoundations,
not proved here.

The second is local class field theory in characteristic `p`. Let `K` be a nonarchimedean local
field, such as the completion of `F` at a place. Every open subgroup `H` of finite index in `Kˣ` is
the group of norms from a unique finite abelian extension `L` of `K` in a fixed separable closure,
and `[L : K]` is the index of `H`. The local Artin map of `K` is injective. In characteristic zero
both facts are already in the library; the new case is characteristic `p`. There openness cannot
be dropped: `𝔽_p((T))ˣ` has subgroups of index `p` that are not open, and none is a norm group.

The third is Harder's finiteness theorem, with integral coefficients. Let `G` be a connected
reductive group over `F`, `U` a compact open subgroup of its adelic points `G(𝔸)`, and `R` a
commutative ring in which `p` is invertible. A cusp form of level `U` is an `R`-valued function on
`G(F)∖G(𝔸)/U` whose constant terms along proper rational parabolic subgroups vanish, and which is
invariant under a fixed discrete central subgroup `Ξ` with `Z(F)∖Z(𝔸)/((Z(𝔸)∩U)Ξ)` finite. All cusp
forms of level `U` are supported in one compact subset of `G(F)∖G(𝔸)/Z(𝔸)`. Hence, for Noetherian
`R`, they form a finitely generated `R`-module. On complex cusp forms, the Hecke eigenvalues at the
places where `U` is hyperspecial are algebraic numbers.

The fourth is the formula of Feng, Yun and Zhang for the nonsingular Fourier coefficients of unitary
Siegel–Eisenstein series. Here `p` is odd, `X′` is a finite étale double cover of the curve `X` of
`F`, possibly split or constant, and the group is the unitary group of a split skew-Hermitian space
of dimension `2n` over the function algebra of `X′`. For the normalized spherical section induced
from an everywhere-unramified character `χ`, a vector bundle `𝓔` of rank `n` on `X′` and an
injective Hermitian map `a`, the coefficient attached to `(𝓔, a)` is
`χ(det 𝓔)·q^(−deg(𝓔)(s−n/2)−n²deg(ω_X)/2)·L_n(s)⁻¹·Den(q^(−2s),(𝓔,a))`. The third factor inverts an
Euler product built from the quadratic character of the cover, and the last is a finite product of
local Hermitian density polynomials. A version with ramified places is proved too.

AlgebraicCurves provides places, divisors and Riemann–Roch. ClassFieldTheory provides the local
Artin map, and local existence for finite extensions of `ℚ_p` and for index prime to `p`.
AutomorphicLFunctionsAndLocalFactors provides the adeles of `F` with their self-dual measures, and
the rank-one dictionary between ray classes and Lang covers that Layer 4 extends to finite abelian
groups. GlobalShtukasAndFunctionFieldLanglands uses the zeta function, Layer 5's Chebotarev estimate
and Harder's theorem.

Layer 0 fixes the conventions and proves that `F` has a divisor of degree one. Layers 1–3,
independent of each other, treat Riemann–Roch spaces through reduced bases, divisor lattices in the
adeles, and Artin–Schreier–Witt theory. Layer 4 builds local class field theory in characteristic
`p`, then classifies finite abelian covers by homomorphisms from ray class groups. Layer 5 treats
the zeta function and counts places of each degree with prescribed Frobenius, up to an explicit
error. Layers 6 and 7 treat automorphic functions and Eisenstein series.

## How to read the build

Layer 0 fixes the setting and conventions and transports F. K. Schmidt's theorem to divisors.
Layers 1–3 are independent of each other: Layer 1 is the polynomial-lattice description of
`L(D)`, with CM types relative to the place at infinity of `k(x)` in §1.3, Layer 2 the volumes
and Fourier transforms of divisor lattices, Layer 3 Artin–Schreier–Witt theory. Layer 4 needs
Layer 3 for the Schmid–Witt symbol and Layer 0 for the valuation degree and the degree-one
divisors used in §4.5; its local-coordinate comparison
uses the residue conductor and the local self-dual volume of AutomorphicLFunctionsAndLocalFactors
§§AL.0.3.1 and AL.0.6.1.
Its geometric branch (§§4.6–4.10) uses the supplied rigidified Picard spaces and
finite-field Lang covers, curve Riemann–Roch and compatible finite Artin reciprocity. It does not
depend on Layer 5's Chebotarev estimate or on the higher-rank automorphic results. Section 4.11,
Hecke characters, uses ArithmeticGaloisDuality §R02.3.2, the ray quotients of §4.5 and the local
norm characters of ClassFieldTheory §7.2.
Layer 5 needs Layer 0 and AlgebraicCurves Layers 3–5; §5.7a also needs §4.11. Layer 6
needs Layer 2 (divisor-lattice volumes, for the integrality of unipotent volumes) and Layer 0.
Layer 7 needs Layers 0, 5 and 6, and §4.11 for the quadratic character; it uses Layer 5 only
through §§5.1–5.5, to continue the good Euler product of §7.6, and takes its additive measures
from §§AL.0.3.1 and AL.0.6.1. The worked examples after Layer 7 use Layers 0, 1, 2, 3 and 5.

## Conventions

For the global arithmetic, `k = 𝔽_q` is a finite field of characteristic `p`, `F` is a field with
`[Algebra k F]`, `hF : TauCeti.IsFunctionField k F` is passed explicitly, and
`IsIntegrallyClosedIn k F` holds (the constants are exact, as in Rosen, Chapter 5, p. 46).
The broader settings of Layers 1,
3 and 4 are stated there. Equivalently (AlgebraicCurves
Layer 12) `F = k(X)` for a smooth projective geometrically connected curve `X/k`; `g` is
`TauCeti.genus k F`, and `h = TauCeti.Divisor.classNumber hF = #Cl⁰(F)`.

- **Places and degrees.** A place `v` is a `TauCeti.Place k F`; `π_v` is a uniformizer,
  `ord_v(π_v) = 1`, `κ(v)` is the residue field, `d_v = deg v = [κ(v) : k]` and
  `q_v = q^(d_v)`. The divisor degree is `TauCeti.Divisor.degree D = Σ_v D_v d_v`. For `x ≠ 0`, the normalized
  absolute value is `|x|_v = q^(−d_v ord_v x)`, and `|0|_v = 0`. Minima of additive
  valuations use extended value `∞` at zero; they do not use the native total additive
  order's junk value at zero.
- **Two degrees of an idele.** The valuation degree of an idele `a` is
  `deg a = Σ_v d_v ord_v(a_v)`; this is the valuation degree of ArithmeticGaloisDuality §R02.3.2. Yu's degree is its
  negative, `deg_Yu a = −deg a`, so that `|a| = q^(deg_Yu a)`. For `GL_n` the determinant degree
  of `a·1_n` is `n · deg a`. Every statement below says which degree it uses; Layer 6.7 uses Yu's.
- **Frobenius.** The arithmetic Frobenius `φ_v` acts on an algebraic closure of `κ(v)` by
  `x ↦ x^(q_v)`; the geometric
  Frobenius is `Fr_v = φ_v⁻¹`. Local reciprocity is normalized as in ClassFieldTheory Layer 7: a
  uniformizer acts on unramified extensions by `φ_v`. Euler factors, étale cohomology and the
  Satake parameter use `Fr_v`. Yoshida's local class field theory (Layer 4) uses the geometric
  normalization and is translated by one inversion.
- **Zeta variable.** `T = q^(−s)` for `F/𝔽_q`; a place of degree `d` contributes through `T^d`.
- **Witt vectors.** `W(F)` and `W_n(F)` are Mathlib's `WittVector p F` and
  `TruncatedWittVector p n F`, with the Witt ring structure; `Frob` is `WittVector.frobenius`, and
  `℘ = Frob − id`.
- **Coefficients.** In Layers 6–7, `R` is a commutative ring in which `p` is invertible; complex
  statements specialize `R = ℂ`.
- **Universes and total definitions.** Fields may lie in independent universes; finite groups,
  divisors and coefficient modules use their native carriers. The counting definitions use
  `Nat.card` on every input; their arithmetic interpretation requires the finite exact-constant
  hypotheses of Layer 5. In particular `pointCount 0 = 0`, since `Nat.divisors 0` is empty.
  Fractions in `T` are identities of rational functions, and formal Euler factors are inverted
  only when their constant coefficient is a unit. A finite field has `q ≥ 2`, so `q−1 ≠ 0`.

## Layer 0: finite constant fields, degrees and normalisations

This layer compares the degree and reciprocity conventions and transports degree-one divisors
and the finite-field Picard comparison into the `TauCeti.Divisor` vocabulary. No rational point
of the curve is assumed.

### 0.1 Degrees, idele degrees and Frobenius conventions

Prove degree_conventions, comparing the supplied degrees and reciprocity maps:

1. Under the valuation-divisor map of AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 *Curve
   additive analysis*, the valuation degree `deg a` of ArithmeticGaloisDuality §R02.3.2 equals `TauCeti.Divisor.degree` of the
   divisor `Σ_v ord_v(a_v)[v]`. Yu's degree is `deg_Yu a = −deg a`, and `|a| = q^(deg_Yu a)`.
2. **Constant-field reciprocity.** For the global reciprocity map `Art` of ArithmeticGaloisDuality
   *The class formation of a global function field*, and `r ≥ 1`, the image of an idele class `a`
   in `Gal(𝔽_{q^r}F/F) ≅ ℤ/r` is `φ^(deg a)`, where `φ` is arithmetic `q`-Frobenius;
   equivalently `φ^(−deg_Yu a)`. In the geometric normalization the exponent changes sign.

*Proof sketch.* (1) compares the two coordinate sums place by place. For (2), `Art` is compatible with local
reciprocity, a constant extension is unramified at every place, and at a place of degree `d_v` it has
`gcd(r,d_v)` completion factors, each unramified of degree `r/gcd(r,d_v)`. Local arithmetic
Frobenius restricts to `φ^(d_v)` on `𝔽_{q^r}`; multiplicativity in `a` and triviality on
`Fˣ` give the formula. (Yu, §2.2.1, p. 8, for his degree and its sign; Yu, §2.3.4, p. 12, for
the norm `|g| = q^(deg det g)`; ArithmeticGaloisDuality §R02.3.2 for the global map.)

*Needs:* Tau Ceti `Divisor.degree`, `Divisor.degree_principal`, `Place.ordAddMonoidHom`;
ArithmeticGaloisDuality §R02.3.2; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 *Curve
additive analysis*; AlgebraicCurves Layer 0.

**Checks.**

- The idele equal to `π_v` at `v` and `1` elsewhere has `deg a = d_v` and `deg_Yu = −d_v`;
  a degree that forgot the residue degree would give `±1`.
- At `x=0`, the absolute value is `0`. Substituting the native total additive order
  `ord_v(0)=0` into the nonzero formula would give `q^0=1`.
- A principal idele has both degrees zero.
- For the cyclic constant extension of degree `r` and a place of degree `d`, the uniformizer
  idele acts by `φ^d`; replacing arithmetic by geometric Frobenius inverts this element without
  changing any divisor degree, so the two conventions are distinguished only by the reciprocity
  map, never by a degree.
- For `r=d_v=2`, there are two completion factors of degree one and `φ²=1`. For
  `r=3,d_v=2`, there is one factor of degree three and `φ²` has order three. In each
  case the sum of the local degrees is `r`, so using local degree `r` in the first case fails.

### 0.2 Divisors of degree one

Prove `exists_divisor_degree_eq_one`: if `k` is finite, `hF : IsFunctionField k F` and
`IsIntegrallyClosedIn k F`, then some `D : TauCeti.Divisor k F` has `Divisor.degree D = 1`.
Equivalently the greatest common divisor of the degrees of all places is `1`, and
`Divisor.degree : Divisor k F →+ ℤ` is surjective (surjectivity of the degree map). This does not
assert the existence of a place of degree one, nor of a rational point of the model.

*Proof sketch.* This is the divisor form of F. K. Schmidt's theorem, transported from
the degree-surjectivity API of ArithmeticGaloisDuality §R02.3.2, *Function-field places,
ideles and `S`-units*, along the valuation-divisor map of
AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 and the comparison 0.1(1): a degree-one idele maps to
a degree-one divisor. A direct proof, independent of class field theory, runs through the Weil
bound: if `e > 1` divided every place degree, the model would have no `𝔽_{q^r}`-points for
`e ∤ r`, contradicting `|#X(𝔽_{q^r}) − q^r − 1| ≤ 2g q^(r/2)` (SchemeAndStackFoundations §5.11 *The Weil bound via surfaces*,
together with DeligneWeightsAndPurity §1.9 for base extension) for large `r` prime to `e`; Bézout
then combines finitely many places into a degree-one divisor. (Roquette, *Class field theory in
characteristic p*, §4.3.3, p. 26, which records the theorem and its original zeta-function proof;
§8.1 for Witt's algebraic proof.)

*Needs:* ArithmeticGaloisDuality §R02.3.2, *Function-field places, ideles and `S`-units*,
degree-surjectivity API; AutomorphicLFunctionsAndLocalFactors
§AL.0.6.1 *Curve additive analysis*; Layer 0.1.

**Checks.**

- A genus-one curve over `𝔽_q` always has a rational point by the Weil bound, but a curve of
  genus `g ≥ 2` can have `X(𝔽_q) = ∅`; it still has a degree-one divisor. A formalisation that
  produced a rational point would be false for such curves.
- For `F = 𝔽_q(t)` the place at infinity already has degree one.
- Over a non-finite field the statement fails: the function field of a pointless conic over `ℝ`
  has every divisor of even degree (SchemeAndStackFoundations §3.6, *picardComponent_test_conic*).

### 0.3 Divisor classes and Picard points over a finite field

Prove divisorClass_picardPoints: for `F = k(X)` with finite exact constants `k`, the divisor class
group `Cl(F)` is isomorphic to `Pic(X)` and to the group of `k`-points
`Pic_{X/k}(k)` of the Picard scheme, compatibly with degree; in particular
`Cl⁰(F) ≅ Pic⁰_{X/k}(k) = J(k)` for the Jacobian `J`, and the class number is
`h = #J(k)`. The degree-one component `Pic¹_{X/k}` is the trivial `J`-torsor (it has a `k`-point,
the class of a degree-one divisor from 0.2), but such a point is not a point of `X(k)`.

*Proof sketch.* AlgebraicCurves Layer 12D identifies `Divisor k F` with the Weil divisors of the
model and `Cl(F)` with its Picard group; SchemeAndStackFoundations §3.6 gives the injection `Pic(X) → Pic_{X/k}(k)` with cokernel
inside `Br(k)`, and `Br(k) = 0` for a finite field (Wedderburn; ClassFieldTheory Layer 5). The
torsor `Pic¹` has a `k`-point by 0.2 and `picardComponent_point_iff`.

*Needs:* AlgebraicCurves Layer 12; SchemeAndStackFoundations §3.6; ClassFieldTheory Layer 5;
Tau Ceti `Divisor.degreeClass`, `Divisor.finite_ker_degreeClass`, `Divisor.classNumber`; Layer 0.2.

**Checks.**

- For `ℙ¹`, `Pic⁰(𝔽_q) = 0` while `Pic(ℙ¹) = ℤ`, so `h = 1`.
- The class group of an affine chart `Spec R_x` depends on the removed places; it agrees with
  `Cl⁰(F)` only through AlgebraicCurves Layer 3's exact sequence, never by definition.
- Over `ℝ` the same comparison has nonzero cokernel `Br(ℝ) = ℤ/2` (the pointless conic), so
  `Br(k) = 0` is a genuine hypothesis.

### 0.4 Rational theta characteristics

Prove exists_thetaCharacteristic: let `F = k(X)` with finite exact constants `k`, and
`K` the divisor of a nonzero Weil differential of `F`, so that `deg K = 2g − 2`
(`TauCeti.degree_weilDifferentialDivisor`) and the class of `K` is the canonical class of
AlgebraicCurves §4.3. Then there is `D : TauCeti.Divisor k F` with `2D − K` principal; necessarily
`deg D = g − 1`. Equivalently, the invertible sheaf `L = 𝒪_X(D)` on `X` admits an isomorphism
`L ⊗ L ≅ Ω_{X/k}`, so `X` has a theta characteristic defined over `k`. The classes of all such `D`
form one coset of the `2`-torsion subgroup `Cl(F)[2]`, which equals `Cl⁰(F)[2] ≅ J(k)[2]` (§0.3).
No rational point of `X` is assumed, and `D` need not be effective.

*Source and proof sketch.* For odd `p` the existence of `D` is taken from Arm67, pp. 238–246, as
cited by Dor23, Remark A.2, p. 50, for a rational theta characteristic on a curve over a finite
field of odd characteristic; it is not derived in this section. For `p = 2` it is derived here. As
`k` is perfect, `F` has a separating element `f`, and at a place `P` every uniformizer `t` is
separating with `dt` of order zero at `P`; so the order of `df` at `P` is that of `df/dt`, whose
expansion in `κ(P)((t))` is the formal derivative of that of `f` and, in characteristic `2`, has
only even powers of `t`. Hence `(df) = 2D` for a divisor `D`, and `2D − K = (df) − K` is principal
(AlgebraicCurves §4.3). The other assertions follow from the cited sections. Principal divisors
have degree zero (`TauCeti.Divisor.degree_principal`), so
`2 deg D = 2g − 2`. Through §0.3, JacobianChallenge §A.2 identifies divisor classes with
isomorphism classes of invertible sheaves, sums with tensor products, so
`𝒪_X(D) ⊗ 𝒪_X(D) ≅ 𝒪_X(2D) ≅ 𝒪_X(K)`; JacobianChallenge §B.2 reads `Ω_{X/k}` as `𝒪_X(K′)` for
the divisor `K′` of a nonzero Weil differential, and `K′ − K` is principal (AlgebraicCurves §4.3).
If `2D − K` and `2D′ − K` are both principal, the class of `D − D′` is killed by `2` and so has
degree zero; conversely, adding such a class to `D` preserves the condition.

*Needs:* Layer 0.3; AlgebraicCurves §4.3; JacobianChallenge §§A.2 and B.2; Tau Ceti
`degree_weilDifferentialDivisor` and `Divisor.degree_principal`; for `p = 2`, Tau Ceti
`IsFunctionField.exists_transcendental_and_isSeparable_adjoin_of_perfectField`,
`Place.transcendental_and_isSeparable_adjoin_of_ord_eq_one`,
`weilDifferentialOrder_weilDifferentialOfSeparating_eq_zero`,
`Place.ord_derivativeOfSeparating_eq_sub` and
`Place.laurentSeriesExpansionResidueField_derivativeOfSeparating`.

**Checks.**

- For `F = 𝔽_q(t)`, `K = (dt) = −2∞` (worked example 1) and `D = −∞` works: `L = 𝒪(−1)` and
  `L ⊗ L = 𝒪(−2) ≅ Ω_{ℙ¹}`, with `deg D = −1 = g − 1`. Since `Cl⁰(F) = 0` this is the only class,
  and it contains no effective divisor.
- For `y² = x³ + x + 1` over `𝔽_5` (worked example 2), `g = 1`, so `K` has degree `0` and
  `ℓ(K) = g = 1`; hence `K` is principal and `D = 0` works. As `h = 9` is odd, `Cl⁰(F)[2] = 0`
  and this class is the only one.
- Over `ℝ` the pointless conic (§0.2, Checks) has `deg K = −2`, but every divisor has even degree,
  so no `D` of degree `−1` exists: the finiteness of `k` is used.

### Examples

For `F = 𝔽_q(t)`: `k̃ = 𝔽_q`, `g = 0`, `h = 1`, the place `∞` has degree one, and the idele with
`t⁻¹` at `∞` and `1` elsewhere has valuation degree `1`.

### Dependencies

AlgebraicCurves Layers 0, 3, 5, 8 and 12; ArithmeticGaloisDuality §R02.3.2;
AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 *Curve additive analysis*; SchemeAndStackFoundations
§3.6 and §5.11; DeligneWeightsAndPurity §1.9; ClassFieldTheory Layer 5; Tau Ceti
`Divisor.degree`, `Divisor.degree_principal`, `Place.ordAddMonoidHom`, `Divisor.degreeClass`,
`Divisor.finite_ker_degreeClass` and `Divisor.classNumber`. Section 0.4 also uses AlgebraicCurves
§4.3 and JacobianChallenge §§A.2 and B.2.

## Layer 1: Riemann–Roch spaces over a polynomial subring

Fix `x ∈ F` transcendental over `k` (the constant field `k` here is any field; finiteness is not
used in this layer), `n = [F : k(x)]`, and the two charts of AlgebraicCurves Layer 2: the
integral closure `O_fin` of `k[x]` in `F` and the integral closure `O_∞` of the local ring
`k[1/x]_{(1/x)}` in `F`. Both are finite free modules of rank `n` over their (principal) base
rings by AlgebraicCurves Layer 2's finite normalization, with no separability hypothesis. This
layer describes `L(D)` through these two lattices; it is the mathematics behind every explicit
computation of a Riemann–Roch space, stated as theorems about the native `TauCeti.riemannRochSpace`.
Hess assumes `x` separating; his arguments use only that both integral closures are finite free
modules over their base rings, which AlgebraicCurves Layer 2 proves for every transcendental `x`, so
the statements below are made for every such `x`.

### 1.1 The two-chart description of `L(D)`

Associate to `D` the pair `(D_fin, D_∞)` of fractional ideals of `O_fin` and `O_∞`
attached to a divisor `D` (the place–prime bijection of AlgebraicCurves Layer 2 and the
divisor–fractional-ideal isomorphism of AlgebraicCurves Layer 3, applied on each chart), and prove
riemannRochSpace_eq_inf_chartIdeals:

```text
L(D) = (D_fin)⁻¹ ∩ (D_∞)⁻¹      inside F,
```

where the intersection is of `k`-subspaces of `F`. The two chart ideals have the following API:

- Addition of divisors multiplies the ideals; the resulting map is a group isomorphism from
  divisors onto pairs of invertible fractional ideals on the two charts.
- For every integer `r`, `D + r·(x)_∞` corresponds to `(D_fin, x^(−r)·D_∞)` and
  `D + r·(x)_0` corresponds to `(x^r·D_fin, D_∞)`.
- A principal divisor gives principal ideals generated by the same element on both charts.

*Proof sketch.* A nonzero function `a ∈ F` lies in `(D_fin)⁻¹` exactly when `ord_v(a) ≥ −D_v` at every
place `v` with `ord_v(x) ≥ 0`, because `O_fin` is Dedekind with these places as its primes; the
same holds on the infinite chart for the places with `ord_v(x) < 0`. Every place lies on one of
the two charts. Zero belongs to both fractional ideals and to `L(D)` by the
multiplicative membership condition. (Hess, *Computing Riemann–Roch spaces in algebraic function fields and related
topics*, Proposition 9 and proof, p. 7; Remark 10, p. 7, for the pole shifts.)

*Needs:* AlgebraicCurves Layers 2 and 3; Tau Ceti `riemannRochSpace`.

**Checks.**

- For `F = k(t)`, `x = t` and `D = 2·∞`, the pair is `(k[t], t^(−2)·k[1/t]_{(1/t)})`;
  its inverse pair is `(k[t], t²·k[1/t]_{(1/t)})`. Their intersection is the polynomials of
  degree at most `2`, the span of `1, t, t²`. Reversing the first sign instead gives `L(−2∞) = 0`.
- For `deg D < 0` the intersection is `0`, matching `L(D) = 0`; using additive valuations with the
  junk value `ord_v(0) = 0` would wrongly exclude `0` when some `D_v < 0`, so membership is the
  multiplicative inequality of `TauCeti.riemannRochSpace`.
- Using only the finite chart gives the infinite-dimensional `k`-space `(D_fin)⁻¹`; the infinite
  chart is what makes `L(D)` finite-dimensional.

### 1.2 Reduced bases and the invariants of a divisor

Prove exists_reducedBasis: for free modules `M_fin` over `k[x]` and `M_∞` over `O_{k(x),∞}` of
the same rank `n` spanning the same `k(x)`-vector space, there are bases `v₁, …, vₙ` of `M_fin`
and integers `d₁ ≥ ⋯ ≥ dₙ` such that `x^d₁ v₁, …, x^dₙ vₙ` is a basis of `M_∞`; the
integers are unique. Then prove `riemannRoch_reducedBasis`: for every divisor `D` there are
uniquely determined integers `d₁ ≥ ⋯ ≥ dₙ` (the `k[x]`-invariants `|D|_i` of `D`) and elements
`v₁, …, vₙ ∈ F`, linearly independent over `k(x)`, such that for every `r ∈ ℤ`

```text
{ x^j v_i : 1 ≤ i ≤ n, 0 ≤ j ≤ d_i + r }   is a k-basis of L(D + r·(x)_∞).
```

Consequently `ℓ(D) = Σ_i max(0, d_i + 1)` and, by Riemann–Roch,
`Σ_i d_i = deg_k D + [k̃ : k](1 − g_exact) − n` (Hess, Corollary 11, p. 8), where `k̃` is the
exact constant field and `g_exact = TauCeti.genus k̃ F`. When `k` is exact this is the standing
`g`; otherwise one must first transport the places and divisors to `k̃`. The truncated
`TauCeti.genus k F` over a nonexact base does not in general equal `g_exact`.

The reduced invariants and bases have the following API:

- The sorted integers `d_i` are unique.
- For every integer `r`, `|D + r·(x)_∞|_i = |D|_i + r`.
- The dimension is `ℓ(D) = Σ_i max(0, d_i + 1)`.
- Their sum is `deg_k D + [k̃:k](1−g_exact) − n`.
- For `f ∈ Fˣ`, `|D − div f|_i = |D|_i`, and multiplication by `f` carries a reduced
  basis for `D` to one for `D − div f`.

*Proof sketch.* Choose bases of `(D_fin)⁻¹` and `(D_∞)⁻¹` and the transition matrix
`M ∈ GL_n(k(x))`. Column reduction by unimodular `k[x]`-operations, guided by the leading
coefficients in `1/x` (Hess Lemma 1: the leading-coefficient matrix is nonsingular exactly when
the basis is reduced), strictly lowers the sum of the column degrees, which is bounded below by
the degree of `det M`; this gives the normal form of Corollaries 3–4. In a reduced basis an
element `Σ_i a_i v_i` with `a_i ∈ k[x]` lies in `(D_∞)⁻¹` exactly when `deg a_i ≤ d_i`, with polynomial degree `deg 0=−∞`, because
the degree of a sum is the maximum of the degrees of its terms. (Hess, Lemma 1, p. 4;
Corollaries 3 and 4, pp. 5–6; Theorem 7 and its proof, pp. 6–8; Corollary 11, p. 8.)

*Needs:* Layer 1.1; AlgebraicCurves Layers 2–4 (finite normalization, divisors, Riemann–Roch,
exact constants); Mathlib matrices over `Polynomial k` and `RatFunc k`.

**Checks.**

- For `F = k(t)`, `x = t`, `n = 1`: `|D|₁ = deg D + (1 − 0) − 1 = deg D` when `g = 0`, `k̃ = k`, so
  `ℓ(m·∞) = m + 1` for `m ≥ 0` and `0` for `m < 0`; a formula without the `max(0, ·)` would give
  negative dimensions.
- For an elliptic function field `F = k(x, y)`, `y² = x³ + ax + b` (characteristic not `2` or
  `3`, nonsingular), `n = 2` and `D = 0`: `L(r·(x)_∞)` has basis `1, x, …, x^r` and
  `y, xy, …, x^(r−2)y`, so `(|0|₁, |0|₂) = (0, −2)` with sum `−2 = 0 + (1 − 1) − 2`.
- The invariants depend on `x`: replacing `x` by `x²` changes `n` and the `d_i`, while `ℓ(D)` does
  not change; a definition that forgot the dependence on `k[x]` would be ill posed.
- In characteristic `p`, take `F=k(t)` and the inseparable subfield `k(x)` with `x=t^p`.
  For `D=0`, use `v=(1,t,…,t^(p−1))` and invariants `0,−1,…,−1`. At `r=0` the
  basis is just `1`; at `r=1` it is `1,t,…,t^p`, of dimension `p+1`, and at `r=−1`
  it is empty. Separability of `F/k(x)` cannot be required by this headline.
- For exact constants `k̃/k` of degree `2` and `g_exact = 2`, the sum is `deg_k D − 2 − n`.
  Here the native supremum over `k` is `TauCeti.genus k F = 3`; using it in Hess's formula
  would incorrectly give `deg_k D − 4 − n`.

### 1.3 CM fields and CM types relative to the place at infinity

Keep `x ∈ F` transcendental over `k`, and assume `F/k(x)` separable. Let `∞` be the place of
`k(x)` at which `1/x` is a uniformizer, `k(x)_∞ = k((1/x))` its completion (AlgebraicCurves §5.7)
and `Ω` a fixed algebraic closure of `k(x)_∞`. For a finite separable extension `L/k(x)` put
`J_L := Hom_{k(x)}(L, Ω)`, on which `Aut(Ω/k(x)_∞)` acts by composition on the target,
`σ ↦ τ ∘ σ`. Call `L` **totally real** when every element of `J_L` takes its values in `k(x)_∞`.
Call `F` a **CM field** (relative to `x`)
when, `F⁺` being its largest totally real subfield, every place of `F⁺` above `∞` has exactly one
place of `F` above it; equivalently, for every `ν ∈ J_{F⁺}` the elements of `J_F` restricting to
`ν` form one orbit. For a CM field `F` and an integer `d ≥ 1`, a **generalized CM type of weight
`d`** is a function `Φ : J_F → ℤ_{≥0}` with

```text
Σ_{σ ∈ J_F, σ|_{F⁺} = ν} Φ(σ) = d      for every ν ∈ J_{F⁺},
```

and a **CM type** is a generalized CM type of weight one: the choice of one `σ ∈ J_F` above each
`ν ∈ J_{F⁺}`. (Brownawell–Chang–Papanikolas–Wei, §3.1, Definition 3.1.1 and Remark 3.1.2 (1),
pp. 18–19, over `𝔽_q(t)`, and §3.3, Definition 3.3.2, p. 21, for geometric CM fields over
`𝔽_q(t)`, those with constant field `𝔽_q` (the general case is their Appendix A, Definition A.2.1,
pp. 55–56), with `J_F` read as the embeddings into `ℂ_∞` sending `t` to `θ`; their Remark 3.1.2 (1)
also counts every totally real field as a CM field.) Prove cmType_basic: `J_L` has `[L : k(x)]`
elements and its orbits are the places of
`L` above `∞` (for `L = F`, the places of the infinite chart `O_∞` of §1.1), the orbit of a place
`w` having `e_w f_w` elements; `L` is totally real exactly when `∞` splits completely in `L`; the
compositum of two totally real subfields of `F` is totally real, so `F⁺` exists; every totally real
`F` is a CM field with `F⁺ = F`; the sum of types of weights `d` and `d′` is a type of weight
`d + d′`; and the types of each weight carry two actions, additive in `Φ` and commuting with each
other, `(τΦ)^ρ = τ(Φ^ρ)`:

- `Aut(Ω/k(x))` acts on the left through the target, `(τΦ)(σ) = Φ(τ⁻¹ ∘ σ)`, since `τ` carries the
  elements of `J_F` restricting to `ν ∈ J_{F⁺}` onto those restricting to `τ ∘ ν`;
- `Aut(F/k(x))` acts on the right through the source, `(Φ^ρ)(σ) = Φ(σ ∘ ρ⁻¹)`, so that
  `(Φ^ρ)^{ρ′} = Φ^{ρρ′}`, since `ρ(F⁺)` is totally real of the degree of `F⁺`, hence equal to `F⁺`,
  and `σ ↦ σ ∘ ρ` carries the elements of `J_F` restricting to `ν` onto those restricting to
  `ν ∘ ρ|_{F⁺}`.

The orbits in the definition of a CM field and in cmType_basic are those of the subgroup
`Aut(Ω/k(x)_∞)` acting through the target.

These are the function-field counterparts of the number-field notions of ShimuraVarieties §5.1
(CM types of CM algebras, with their reflex data), ComplexMultiplicationAndExplicitReciprocity §1.2
(types lifted from a CM subfield) and PELModuli §M0.25 (generalized CM types `Σ r_τ τ` of a CM
number field). Here `Ω` replaces `ℂ`, the place `∞` replaces the archimedean places, and `[F : F⁺]`
need not be two. Under this comparison the action through the target is that of `Aut(ℂ)` on types
in ShimuraVarieties §5.1, through which the reflex field is read there (`τ` fixes `E*` exactly when
`τΦ = Φ`), and the action through the source is composition of embeddings with automorphisms of the
field, through which primitivity is read there, as a right stabiliser in a Galois closure. For
`k = 𝔽_q` and `x = θ`, the embeddings of `L` into the field `ℂ_∞` of
DrinfeldModulesAndTModulesPartII §0.0 are the elements of `J_L`, through the algebraic closure of
`k(θ)_∞` inside `ℂ_∞`, and `ρ ∈ Aut(L/k(θ))` acts on them by `σ ↦ σ ∘ ρ`.

*Needs:* Layer 1.1; AlgebraicCurves §§5.7, 6.1 and 6.3 (completions, the places of an extension
above a place and the identity `Σ_w e_w f_w = [L : k(x)]`); Mathlib `AlgebraicClosure`,
`LaurentSeries`, `spectralNorm` and `spectralNorm_unique_field_norm_ext` (the unique extension of
the absolute value of `k(x)_∞` to `Ω`, through which an element of `J_L` determines a place of `L`
above `∞`).

**Checks.**

- `k = 𝔽_q` with `q ≥ 3` and `F = k(x)(y)`, `y^(q−1) = x`: `x` has order `−1` at `∞`, so `∞` is
  totally ramified in `F` and in every intermediate field `k(x)(y^((q−1)/m))`, `m ∣ q − 1`, `m > 1`.
  Hence `F⁺ = k(x)`, `F` is a CM field with `[F : F⁺] = q − 1`, `J_F = {y ↦ ζ y₀ : ζ ∈ μ_{q−1}}`
  for a root `y₀ ∈ Ω`, the CM types are the `q − 1` singletons, and there are `q(q − 1)/2` types of
  weight two; for `q = 3` they are `(2, 0)`, `(1, 1)` and `(0, 2)`.
- `q` odd and `F = k(x)(y)`, `y² = 1 + 1/x`: `1 + 1/x ≡ 1` modulo `1/x` is a square in
  `k((1/x))`, so `∞` splits, `F` is totally real and `F⁺ = F`. The unique CM type takes the value
  `1` on both elements of `J_F`; choosing one of two "conjugate" embeddings, as for a number field,
  fails the fibre condition.
- For `F = k(x)`, `J_F` is the inclusion and the unique type of weight `d` takes the value `d`.
- The two actions differ. `k = 𝔽_q` with `q ≡ 2 mod 3` and `F = k(x)(y) = k(y)`, `y³ = x`: `∞` is
  totally ramified and `[F : k(x)] = 3` is prime, so `F⁺ = k(x)` and `F` is a CM field whose CM
  types are the three singletons of `J_F = {y ↦ ζ^i y₀ : i = 0, 1, 2}`, for a root `y₀ ∈ Ω` and a
  primitive cube root of unity `ζ ∈ Ω`. `Aut(Ω/k(x))` permutes them transitively, while
  `Aut(F/k(x))` is trivial, since `y` is the only cube root of `x` in `k(y)` (`3 ∤ q − 1`, so
  `ζ ∉ k`). In the first Check both actions induce the same permutations of `J_F`, by `μ_{q−1}`.

### Examples

On `𝔽_5(x, y)` with `y² = x³ + x + 1`, `L(2·O) = span(1, x)` and `L(3·O) = span(1, x, y)`,
where `O` is the place at infinity, `(x)_∞ = 2·O`; the invariants of `D = 0` are `(0, −2)`.

### Dependencies

AlgebraicCurves Layers 2, 3 and 4; Tau Ceti `riemannRochSpace`, `genus`; Mathlib matrices over
`Polynomial k` and `RatFunc k`. Section 1.3 also uses AlgebraicCurves §§5.7, 6.1 and 6.3 and
Mathlib `AlgebraicClosure`, `LaurentSeries`, `spectralNorm` and
`spectralNorm_unique_field_norm_ext`.

## Layer 2: divisor lattices and self-dual volumes in the completed adeles

Here `k = 𝔽_q` with exact constants; write `K=F` for the function field. The completed adeles `𝔸_K`, the residue character `ψ_ω` of a
nonzero rational differential `ω`, its conductor exponents `n_v = ord_v(ω)`, the self-dual
measures and Poisson summation are those of AutomorphicLFunctionsAndLocalFactors §AL.0.6.1,
*Curve additive analysis*, and the local lattice duality and self-dual volumes are its §AL.0.3.1;
they are not constructed again. This layer adds the divisor-lattice statements that make
Riemann–Roch visible in that adelic picture, among them the divisor-lattice volumes used by
Layer 6. Only the additive character, the self-dual measures, the adelic Fourier transform and
those supplier statements are used; no zeta integral occurs.

### 2.1 Divisor lattices

Define the divisor lattice `A(D)={a ∈ 𝔸_K : a_v ∈ π_v^(−D_v) O_v for every place v}` for a divisor
`D` (membership is the valuation inequality `|a_v|_v ≤ q_v^(D_v)`, which includes `a_v = 0`).
Prove divisorLattice_isCompactOpen, divisorLattice_inter_diagonal
(`A(D) ∩ K = L(D)` under the diagonal embedding, with `0` included for every `D`),
and divisorLattice_quotient: the quotient `𝔸_K ⧸ (A(D) + K)` is a finite-dimensional
`k`-vector space, naturally isomorphic to the repartition quotient
`A_F ⧸ (A_F(D) + F)` of AlgebraicCurves Layer 4, hence of dimension `i(D) = ℓ(W − D)` for a
canonical divisor `W`. On the repartition side this dimension is pinned: with
`A_F = TauCeti.repartitionSpace k F`, `A_F(D) = TauCeti.adeleFiltration D` and
`F = TauCeti.diagonalRepartitions k F`, `TauCeti.finrank_quotient_repartitionSpace` gives
`dim_k (A_F ⧸ (A_F(D) + F)) = TauCeti.Divisor.indexOfSpecialty D` under
`IsIntegrallyClosedIn k F`. The lattice API is:

- If `D ≤ D′`, then `A(D) ⊆ A(D′)`.
- For `f ∈ Kˣ`, multiplication gives `f · A(D) = A(D − div f)`.
- For `D ≤ D′`, the index is `[A(D′) : A(D)] = q^(deg D′ − deg D)`.

*Proof sketch.* Compact openness is the product of the compact open `π_v^(−D_v) O_v` with almost
all factors `O_v`. The diagonal intersection is the definition of `L(D)`. For the quotient,
AlgebraicCurves Layer 5's completion comparison gives a map of repartitions into `𝔸_K` with dense
image in the `D`-filtration sense. At the places of a Dedekind affine chart `R` this is the pinned
`TauCeti.repartitionToFiniteAdeles` into the finite adeles of `R`, whose range is dense
(`TauCeti.denseRange_repartitionToFiniteAdeles`); at the finitely many places off the chart it is
the density of `F` in each completion. Since `A(D)` is open, every class of
`𝔸_K ⧸ A(D)` is hit by a repartition, and the kernel of the induced map is
`A_F(D) + F` by the diagonal intersection; `TauCeti.finrank_quotient_repartitionSpace` then gives
the dimension. The index is the local count
`dim_k(π_v^(−b)O_v/π_v^(−a)O_v) = (b − a)d_v` of AlgebraicCurves Layer 4, pinned as
`TauCeti.Place.finrank_quotient_filtration`, and transported to one-place steps of the
filtration by `TauCeti.adeleFiltrationQuotientEquiv`. (Parshin, *Notes on the
Poisson formula*, §2.1, p. 7, and §2.2, pp. 9–10, for divisor lattices in the full adeles.)

*Needs:* AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 *Curve additive analysis*;
AlgebraicCurves Layers 4 and 5; Tau Ceti `riemannRochSpace`, `repartitionSpace`,
`adeleFiltration`, `diagonalRepartitions`, `finrank_quotient_repartitionSpace`,
`Divisor.indexOfSpecialty`, `repartitionToFiniteAdeles`, `denseRange_repartitionToFiniteAdeles`,
`adeleFiltrationQuotientEquiv` and `Place.finrank_quotient_filtration`.

**Checks.**

- On `𝔽_q(t)`, with canonical divisor `W = −2∞`: for `D = −∞`, `A(D) ∩ K = 0` and
  the quotient has dimension `i(−∞) = ℓ(−∞) = 0`; for `D = −2∞` it has dimension `ℓ(0) = 1`.
- If the condition at `∞` is dropped (the affine finite adeles of `𝔽_q(t)`), the intersection
  of `K` with `∏_{v≠∞} π_v^(−D_v) O_v` is the infinite-dimensional space of functions with bounded
  poles away from `∞`; the condition at `∞` is what cuts it down to `L(D)`.
- The index formula weights by `d_v`: for a single place `v` of degree `2`,
  `[A([v]) : A(0)] = q²`, not `q`.

### 2.2 Volumes of divisor lattices for the self-dual measure

For a nonzero rational differential `ω` with local conductor exponents `n_v = ord_v(ω)` (so
`Σ_v n_v d_v = 2g − 2` by `TauCeti.degree_weilDifferentialDivisor`), let `μ_{ω,v}` be the Haar
measure on `K_v` that is self-dual for the pairing `(a, b) ↦ ψ_{ω,v}(ab)` (AutomorphicLFunctionsAndLocalFactors
§AL.0.3.1, with conductor `ν = n_v` by §AL.0.6.1), and `μ_ω` their restricted product on `𝔸_K`
(AdelicAlgebraicGroups Layer 0), the self-dual measure of §AL.0.6.1. The local volume
`μ_{ω,v}(O_v) = q_v^(−n_v/2)`, the annihilator `π_v^(−n_v) O_v` of `O_v`, the behaviour under
`ω ↦ fω`, the comparison with the measure `μ_int` giving every `O_v` volume one and the quotient
volume `μ_ω(𝔸_K/K) = 1` are those supplier statements. Prove selfDual_global_volumes: for every
divisor `D`,

```text
μ_ω(A(D)) = q^(deg D + 1 − g).
```

By Riemann–Roch the exponent is `ℓ(D) − i(D)`, so `μ_ω(A(D)) = q^(ℓ(D))` exactly when `i(D) = 0`.

*Proof sketch.* At `D = 0`, `A(0) = ∏_v O_v` and the local volumes of §AL.0.3.1 multiply to
`q^(−Σ_v n_v d_v / 2) = q^(1−g)`. For general `D`, let `D₀` be the placewise minimum of `D` and
`0`; the index formula of 2.1 gives `μ_ω(A(D)) = q^(deg D − deg D₀) μ_ω(A(D₀))` and
`μ_ω(A(0)) = q^(−deg D₀) μ_ω(A(D₀))`, so `μ_ω(A(D)) = q^(deg D) μ_ω(A(0))`. (Parshin, §2.2,
p. 10, the volume formulas before (9) and formula (10); see the remark on source corrections
below.)

*Needs:* Layer 2.1; AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1 and AL.0.6.1;
AdelicAlgebraicGroups Layer 0; Tau Ceti `degree_weilDifferentialDivisor`.

**Checks.**

- On `𝔽_q(t)` with `ω = dt`, `(ω) = −2∞`: `μ_ω(A(0)) = μ_ω(∏_v O_v) = q^(0+1−0) = q`, the
  whole factor `q^(−n_∞/2) = q` coming from `∞`; the integral normalization would give `1`.
- On `𝔽_q(t)` with `ω = dt` and `D = −2∞`: `μ_ω(A(−2∞)) = q^(−2+1) = q^(−1)`. Here `ℓ(D) = 0`
  and `i(D) = ℓ(0) = 1`, so the volume is `q^(ℓ(D) − i(D))`, not `q^(ℓ(D)) = 1`.
- The exponent weights places by degree: for a place `v` of degree `2`,
  `μ_ω(A([v])) = q² μ_ω(A(0)) = q^(3−g)`; counting `[v]` as degree `1` would give `q^(2−g)`.
- For every `D`, `μ_ω(A(D)) · μ_ω(A((ω) − D)) = q^(deg D + 1 − g) · q^(2g − 2 − deg D + 1 − g) = 1`,
  as self-duality requires of a compact open subgroup and its annihilator (2.3); the measure
  `c · μ_ω` would give `c²`.
- Replacing `ω` by `t·ω` on `𝔽_q(t)` moves `n_0` from `0` to `1` and `n_∞` from `−2` to `−3`,
  so the local volumes of `O_0` and `O_∞` change by `q^(−1/2)` and `q^(1/2)` (§AL.0.3.1,
  `ν(ψ_b) = ν(ψ) + ord b`), and `μ_ω(A(D))` is unchanged, as the formula, which does not involve
  `ω`, requires.

### 2.3 Fourier transforms of lattice indicators

With the Fourier transform `f̂(b) = ∫ f(a) ψ_ω(ab) dμ_ω(a)` of §AL.0.6.1, prove
fourier_indicator_divisorLattice: for every divisor `D`,

```text
(1_{A(D)})^ = q^(deg D + 1 − g) · 1_{A((ω) − D)},
```

and for a translate, `(1_{c + A(D)})^(b) = ψ_ω(cb) · (1_{A(D)})^(b)`.
Prove testFunctions_span_translates: the locally constant compactly supported functions on
`𝔸_K` are the finite linear combinations of indicators of translates `c + A(D)`; the
unshifted indicators `1_{A(D)}` alone do not span.

*Proof sketch.* The indicator of a compact open subgroup has Fourier transform equal to its volume
times the indicator of its annihilator (§AL.0.1.7; the sign of the kernel does not matter for a
subgroup), and the volume is 2.2. The annihilator of `A(D)` under `ψ_ω` is `A((ω) − D)`: testing
against adeles supported at one place reduces it to the local duality
`(P_v^m)^∨ = P_v^(−n_v−m)` of §AL.0.3.1 with `m = −D_v`, and `−n_v + D_v = −((ω) − D)_v`. The
translate formula is §AL.0.1.8, whose phase `ψ(−L(c,b))` for the negative kernel becomes
`ψ_ω(cb)` for the positive kernel used here. A test function is constant on
cosets of some `A(D)` and supported on finitely many cosets of a larger one.
(Parshin, §2.1, p. 7, and §2.2, pp. 9–10.)

*Needs:* Layers 2.1–2.2; AutomorphicLFunctionsAndLocalFactors §§AL.0.1.7–AL.0.1.8, §AL.0.3.1
and §AL.0.6.1 *Curve additive analysis*.

**Checks.**

- For `𝔽_q(t)`, `ω = dt`, `D = 0`: `(1_{∏O_v})^ = q · 1_{A(−2∞)}`.
- Applying the transform twice to `1_{A(D)}` gives
  `q^(deg D + 1 − g) q^(deg((ω) − D) + 1 − g) = q^(2g − 2 + 2 − 2g) = 1` times the indicator, in
  line with `f̂̂(a) = f(−a)`.
- For `|k| > 2`, `c ∉ A(D′)` and `λ ∈ kˣ ∖ {1}`: `λ(c + A(D′)) = λc + A(D′)` differs from
  `c + A(D′)`, because `(λ − 1)c ∉ A(D′)`. So `1_{c+A(D′)}` is not `kˣ`-invariant, while every
  unshifted indicator is, and it lies outside their span. On `𝔽₃(t)` take `D′ = 0`, `c` equal
  to `t⁻¹` at the place `t = 0` and `0` elsewhere, and `λ = 2`: then `(λ − 1)c = c ∉ A(0)`. For
  `c ∈ A(D′)` (for instance `c = 0`) the coset is `A(D′)` itself and its indicator is unshifted,
  so the hypothesis `c ∉ A(D′)` is needed.

**Source corrections.** Parshin's §2.2 (p. 9) writes the adelic pairing as a sum of local
character values; it is their product (equivalently the character applied to the finite sum of
traced residues), since a sum over all places of values in `U(1)` diverges. The same page calls
the additive character of `𝔽_q` injective; for `q = p^f` with `f > 1` every character of `𝔽_q`
has image in `μ_p`, and the correct choice is a nontrivial character of `𝔽_p` composed with the
trace, whose induced pairing is nondegenerate. Parshin's §2.1 (p. 7, footnote 4) asserts that the
unshifted lattice indicators span the test functions; translates are needed, as in 2.3.

### Examples

On `𝔽_q(t)`, `ω = dt`: `μ_ω(A(m∞)) = q^(m+1)`, which for `m ≥ 0` is `q^(ℓ(m∞))`.

### Dependencies

AutomorphicLFunctionsAndLocalFactors §§AL.0.1.7–AL.0.1.8, §AL.0.3.1 and §AL.0.6.1 *Curve additive
analysis*; AdelicAlgebraicGroups Layer 0; AlgebraicCurves Layers 4 and 5; Tau Ceti
`degree_weilDifferentialDivisor`, `riemannRochSpace`, `repartitionSpace`, `adeleFiltration`,
`diagonalRepartitions`, `finrank_quotient_repartitionSpace`, `Divisor.indexOfSpecialty`,
`repartitionToFiniteAdeles`, `denseRange_repartitionToFiniteAdeles`,
`adeleFiltrationQuotientEquiv` and `Place.finrank_quotient_filtration`.

## Layer 3: Artin–Schreier–Witt theory

`F` is any field of characteristic `p`. The tame and Kummer theory of covers is AlgebraicCurves
Layers 6–8, and the general ramification filtrations and Hasse–Arf are Tau Ceti's
`TauCeti.LocalFieldsRamification.upperRamificationGroup` and
`TauCeti.LocalFieldsRamification.hasseArf`; the length-one Artin–Schreier conductor is
ArithmeticGaloisRepresentations §3.7 and the Artin–Schreier genus formula is AlgebraicCurves
Layer 10. This layer supplies the cyclic
`p`-power theory of every length, which none of those layers states.

### 3.1 The Artin–Schreier–Witt operator and cyclic `p`-power extensions

Define `artinSchreierWitt p F : WittVector p F →+ WittVector p F` as `℘ = Frob − id`, where
`Frob = WittVector.frobenius` (on a field of characteristic `p` it raises every Witt coordinate to
the `p`-th power), and its truncation `℘_n` on `TruncatedWittVector p n F` (Frobenius preserves the
kernel of `WittVector.truncate n`). At length one this is the additive polynomial `x^p − x`
over every extension field, including characteristic two (Goss, §1.1, Example 1.1.1 and
Proposition 1.1.2, p. 1). Define `aswQuotient p F n`, the Artin–Schreier–Witt group of
length `n`,

```text
Q_n(F) := W_n(F) ⧸ ℘_n W_n(F)   ≅   W(F) ⧸ (℘ W(F) + ker(truncate n)),
```

and `Q_∞(F) := W(F)/℘W(F) ≅ lim_n Q_n(F)`. Give each finite-length group the discrete topology
and the infinite group this inverse-limit topology, equivalently its `p`-adic module topology.
For `a ∈ W_n(F)` let `F(℘⁻¹a)` be the field generated by the
coordinates of any solution of `℘_n y = a` in `W_n(F^sep)`; it depends only on the class of `a`.

Prove **Witt-vector additive Hilbert 90**, `witt_additiveHilbert90`: for a finite cyclic Galois extension `L/F`
in characteristic `p`, a chosen generator `σ`, and every `n ≥ 0`, the sequence
`0 → W_n(L)/W_n(F) → W_n(L) → W_n(F) → 0` is exact. The maps are
`[a] ↦ a−σa` and `Tr_W(a) = Σ_{τ ∈ Gal(L/F)} τa`, where both the sum and subtraction
use the Witt group law. Construct this trace, identify its values with invariant vectors,
and prove that it commutes with truncation. The kernel of `1−σ` is `W_n(F)`, its
image is the trace kernel, and the trace is onto. (Kosters–Wan, Proposition 3.1, p. 6.)
*Needs:* Mathlib Witt operations and the finite Galois correspondence; `Algebra.trace_surjective` for a finite separable field extension, followed by induction
on Witt length.

**Checks for Hilbert 90.**

- At `n = 0` all three groups are zero and both maps are zero.
- For `L = F`, the first group is zero and the trace is the identity, including at `n = 1`.
- For `y^p−y=a` of degree `p`, the length-one trace of `1` is `0`, whereas
  `Tr(−y^(p−1)) = 1`; thus trace surjectivity cannot be tested on `1` alone.
- At `p=2,n=2`, take `L=𝔽₂(t,y)` with `y²+y=t` and `σy=y+1`. The Witt trace of
  `[y]=(y,0)` is `(1,t)`, an invariant vector. Summing the coordinates separately
  would give `(1,0)`, so the trace must use Witt addition.

Prove artinSchreierWitt_galois: (i) every cyclic extension `L/F` of degree `p^n` inside `F^sep`
is `F(℘⁻¹a)` for some `a ∈ W_n(F)` whose image in `Q_1(F) = F/℘F` is nonzero (`n ≥ 1`);
the length-zero case is the trivial extension; (ii) for every
`a`, `F(℘⁻¹a)/F` is cyclic of degree equal to the additive order of the class of `a` in `Q_n(F)`
(namely `p^s` with `s = n − r` and `r ≤ n` the largest index with `π_r(a) = 0`); (iii) the pairing
`Gal(F^ab/F)/p^n × Q_n(F) → W_n(𝔽_p) = ℤ/p^n`, `(σ, ℘y) ↦ σy − y`, is a perfect pairing, giving
a topological isomorphism `Q_n(F) ≅ Hom_cont(G_F, ℤ/p^n)`; at infinite length,
`Q_∞(F) ≅ Hom_cont(G_F, ℤ_p)` and the maximal pro-`p` abelian quotient of `G_F`, with its
Krull topology, is `Hom_cont,ℤ_p(Q_∞(F), ℤ_p)` with the topology obtained from the finite-length
pairings. This inverse-limit duality is the meaning of perfectness at infinite length; it is
not a pairing into the Pontryagin dualizing group `ℚ_p/ℤ_p`. (iv) two classes generate the same subfield exactly when they
generate the same cyclic subgroup of `Q_n(F)`.

The group isomorphisms in (iii) are `exists_addEquiv_aswQuotient_characters` at length `n`
and `exists_addEquiv_aswQuotient_padicCharacters` at infinite length, for every prime `p` and
every field `F` of characteristic `p`, without a perfectness assumption. Each asserts an
additive equivalence onto the continuous characters of the absolute Galois group, with values
in `ℤ/p^n` and in the additive group of `ℤ_p` with its `p`-adic topology respectively, together
with the equation that fixes it as the solution pairing: if `℘y = x` with `y` a Witt vector over
the algebraic closure, `σ` is a Galois automorphism and `m` is an integer whose length-`k`
truncation is that of `σy − y`, then the character of the class of `x` takes at `σ` a value
congruent to `m` modulo `p^k` (at the fixed length `k = n` for the first, at every length `k`
for the second). Solutions `y` exist because `℘` is onto over an algebraically closed field,
and `σy − y` lies in `W(𝔽_p) = ℤ_p` and does not depend on the choice of `y`, so the equation
determines the equivalence. Reduction modulo `p^n` therefore agrees with Witt truncation
(Kosters–Wan, Theorem 3.4 and its inverse-limit argument, pp. 8–9).

The operator and quotient have the following API:

- The operator is additive for the Witt group law and commutes with truncation.
- Classes generate the same field exactly when they generate the same cyclic subgroup;
  the extension degree equals the order of the class.
- Field embeddings induce maps on the quotients; localization gives `Q_n(F) → Q_n(F_v)`,
  whose kernel consists of classes split at `v`, and need not be zero.
- For `m ≤ n`, truncation induces the projection `Q_n(F) → Q_m(F)`.

*Proof sketch.* Additive Hilbert 90 for Witt vectors over a cyclic extension (the exact sequence
`0 → W_n(L)/W_n(F) → W_n(L) → W_n(F) → 0` given by `a ↦ a − σa` and the trace) produces the
generator in (i). In (ii), on `Q_n(F)` multiplication by `p` is the Verschiebung, which reads off
the order; the comparison with the length-`(r + 1)` Artin–Schreier extension shows the degree is
the full order. (iii) follows from (i)–(ii) by Pontryagin duality of the finite pieces. (Kosters–Wan,
*On the arithmetic of `ℤ_p`-extensions*, Proposition 3.1, p. 6; Theorem 3.2 and proof, pp. 6–8;
Theorem 3.4 and proof, pp. 8–9.)

*Needs:* Mathlib `WittVector`, `WittVector.frobenius`, `WittVector.verschiebung`,
`WittVector.truncate`, `TruncatedWittVector`, `Field.absoluteGaloisGroup`, `InfiniteGalois`
(Krull topology and the Galois correspondence); Witt-vector additive Hilbert 90 above.

**Checks.**

- `Q_0(F) = 0`, and `F(℘⁻¹0) = F`.
- At every length a coboundary `℘b` has class zero and gives the extension `F`.
  In contrast, in `Q_1(𝔽_p)` the class of `1` is nonzero, since `x^p−x = 0`
  for every `x ∈ 𝔽_p`; its extension has degree `p`.
- For `n = 2`, `p = 2` and `F = 𝔽_2(t)`, `℘` is not the coordinatewise map
  `(x₀, x₁) ↦ (x₀² − x₀, x₁² − x₁)`: on the Teichmüller vector `[t] = (t,0,…)` its first two coordinates are
  `(t²+t, t²+t³)`, and `t²+t³ ≠ 0`. The class of `(t,0)` in `Q_2(F)` has order `4`;
  a coordinatewise additive quotient would have exponent `2`.
- For `F=𝔽₂`, `℘=0` on `W(F)=ℤ₂`. The class of `1` gives the continuous
  projection `ℤ̂ → ℤ₂`, sending arithmetic Frobenius to `1`; its reductions have
  orders `2,4,8` at lengths `1,2,3`. Its infinite image excludes a finite-image-only
  interpretation, while the zero class gives the zero character at every length.
- For `F=𝔽₃`, the class of `1` sends arithmetic Frobenius to `1 ∈ ℤ₃`;
  geometric Frobenius maps to `−1`, whose reductions at lengths `1,2` are `2,8`,
  rather than `1,1`. This distinguishes the solution pairing from its negative.
- For algebraically closed `F` of characteristic `p`, `℘` is onto at every length
  and at infinite length, so both the Witt quotient and the character group are zero.
  A quotient by the zero subgroup instead would retain the nonzero class of `1`.
- Multiplying a class by a unit of `ℤ/p^n` preserves the generated field and changes the attached
  character; a definition that attached a field to a character, rather than to a cyclic
  subgroup, would distinguish them.

### 3.2 Reduced Witt–Laurent representatives

Let `K = k((T))` with `k` finite of characteristic `p`, `T` a uniformizer, `α ∈ k` with
`Tr_{k/𝔽_p}(α) ≠ 0` and `β = [α] ∈ W(k)` its Teichmüller lift. Prove aswReduced_exists_unique:
every class in `Q_∞(K)` has a unique representative

```text
c·β + Σ_{i > 0, p ∤ i} c_i·[T^(−i)],   c ∈ W(𝔽_p) = ℤ_p,  c_i ∈ W(k),  c_i → 0 p-adically,
```

and at finite length `n` the same holds with `c ∈ ℤ/p^n`, `c_i ∈ W_n(k)` and only finitely many
`c_i ≠ 0`. Moreover: if every coordinate of `x` has positive valuation then `x ∈ ℘W(K)`; if every
coordinate is integral then `x ≡ cβ`; and if the first coordinate `x_j` of negative valuation has
`p ∤ v(x_j)`, then `min_i v(c_i) = j`, where `v` on `W(k)` is the index of the first nonzero
coordinate.

The finite-length assertion, for every `n ≥ 0`, is `aswReduced_exists_unique_length`: every
class of `Q_n(K)` is the class of `c·β + Σ_i c_i·[T^(−i)]` for a unique `c ∈ ℤ/p^n` and a unique
finitely supported family `c_i ∈ W_n(k)` supported on positive indices prime to `p`. A lift of
`c_i` to `W(k)` is used to form the sum; two lifts differ in `V^n W(k) = p^n W(k)`, so the class
does not depend on it. At `n = 0` both sides are zero.

The reduced representatives have the following API:

- Reassembly from `c` and the `c_i` recovers the original quotient class.
- All `c_i` vanish exactly for unramified classes; their extensions are constant, of degree
  equal to the order of `c`.
- Put `n_c = min_i v(c_i)` and `n₀ = min(n_c,v(c))`. The length-`n₀` part is trivial;
  the length-`n_c` extension is unramified of degree `p^(n_c−n₀)` and every higher step is
  totally ramified when `n_c < ∞`. If all `c_i=0`, the length-`n` extension is unramified
  of degree `p^max(0,n−v(c))`, with degree `1` for the zero class.
- Changing the uniformizer changes the representative while preserving the attached extensions.

*Proof sketch.* Eliminate pole orders divisible by `p` using `℘`: since
`Frob[b T^(−i)] = [b^p T^(−pi)]`, the term `[a T^(−pi)]` is congruent to `[a^(1/p) T^(−i)]` modulo
`℘W(K)` (`k` is perfect). Integral terms are moved into the constant part through the trace,
using that `℘` is surjective on the subgroup of Witt vectors all of whose coordinates lie in
`Tk[[T]]`; uniqueness is proved modulo `p^j` by induction on
`j`. At finite length, `V℘ = ℘V` in characteristic `p` (both equal `p − V`), so
`V^n u ≡ V^n F^n u = p^n u` modulo `℘W(K)`; hence `℘W(K) + V^nW(K) = ℘W(K) + p^nW(K)`,
`Q_n(K) = Q_∞(K)/p^n`, and the finite-length statement is the infinite one reduced modulo `p^n`
(`W(k)/p^n = W_n(k)` because `k` is perfect). (Kosters–Wan, Proposition 4.3 and proof,
pp. 15–16; Lemma 4.13 and proof, p. 22.)

*Needs:* Layer 3.1; Mathlib `WittVector.teichmuller`, `WittVector.map`, `TruncatedWittVector.out`
and `Algebra.trace`.

**Checks.**

- `W(k)/℘W(k) ≅ ℤ_p` through `Tr_{W(k)/ℤ_p}`, and `β = [α]` with `Tr_{k/𝔽_p}(α) ≠ 0` maps to a
  unit, so it generates the unramified `ℤ_p`-extension; for `α′` with `Tr_{k/𝔽_p}(α′) = 0` the
  class of `[α′]` is divisible by `p` and does not generate, so the trace condition on `β` is
  necessary to represent every unramified class with `c ∈ ℤ_p`.
- For `x = [T^(−p)]` the reduced form is `[T^(−1)]`, not `[T^(−p)]`; a "reduced form" that kept
  pole orders divisible by `p` would not be unique.
- Integral classes are constant: `[1 + T] − [1]` has all coordinates of positive valuation, so
  `[1 + T] ≡ [1] ≡ c β` with `c = [k : 𝔽_p] / Tr_{W(k)/ℤ_p}(β)`; for `k = 𝔽_{p^p}` this `c` lies in
  `pℤ_p`.

### 3.3 Comparing one-pole covers with Witt classes

Prove artinSchreier_onePole_comparison: over `F = k(t)` with `k` finite of characteristic `p`,
for `m > 0` with `p ∤ m`, the cover `F(y)/F`, `y^p − y = t^(−m)`, corresponds under 3.1 to
the cyclic subgroup generated by the class of `t^(−m)` in `Q_1(F)`. Localization at `0` sends
it to the reduced class of `T^(−m)` in `Q_1(k((T)))`, while localization at `∞` sends it to
zero. The class remains nonzero after every constant extension. This compares the cover and
Witt-class constructions; it does not construct their genus or ramification formulas again.

*Proof sketch.* The degree-`p` equation is the length-one Witt equation. Its pole at `0` has
order prime to `p`, even after extending the constants, so the local reduced class is nonzero.
At `∞` the right side has positive valuation and is a coboundary by 3.2. The field comparison
is 3.1's cyclic-subgroup correspondence. (Kosters–Wan, Theorem 3.2, pp. 6–8;
Proposition 4.3, pp. 15–16.)

*Needs:* Layers 3.1–3.2; ArithmeticGaloisRepresentations §3.7; AlgebraicCurves Layers 6, 7 and 10.

**Checks.**

- For `k = 𝔽_3`, `m = 2`: different exponent `6`, genus `1`, conductor `3·[0]`, and the model has
  exactly `4` rational points (worked example (4) below), using the supplied genus and different
  formulas; the local class at `0` is nonzero, whereas `∞` splits into three rational places. Over `𝔽_9` the same curve has sixteen
  rational points; the genus and local conductor remain unchanged.
- For `p = 2`, `m = 1`: genus `0`, and indeed `y² + y = 1/t` is a rational curve.
- With `m = p` the right side is congruent to `t^(−1)` and the formula for `m = p` would give the
  wrong genus.

### Examples

Over `𝔽_3((T))`, the class of `[T^(−6)] + [1]` reduces to `[T^(−2)] + cβ` with `c` read off from the
trace. At length one take `β = 1`, so `c = 1`. The ramified class `T^(−2)` and the unramified
class `1` are independent: their compositum has group `(ℤ/3)²` and degree `9`. Their sum
defines a degree-`3`, totally ramified diagonal subfield of that compositum, rather than the
whole compositum. Addition of characters must not be confused with adjoining both classes.

### Dependencies

Mathlib `WittVector`, `WittVector.frobenius`, `WittVector.verschiebung`, `WittVector.truncate`,
`WittVector.teichmuller`, `WittVector.map`, `TruncatedWittVector`, `TruncatedWittVector.out`,
`Field.absoluteGaloisGroup`, `InfiniteGalois`, `Algebra.trace` and `Algebra.trace_surjective`;
ArithmeticGaloisRepresentations §3.7; AlgebraicCurves Layers 6, 7 and 10.

## Layer 4: equal-characteristic class field theory and ray geometry

`K` is an equal-characteristic nonarchimedean local field of characteristic `p`: complete
for a discrete valuation with finite residue field
`𝔽_Q`, ring of integers `O`, maximal ideal `𝔭` and uniformizer `π`.
LubinTateFormalModulesAndQuasiCanonicalLifts §§0.1–0.2 and 1.1–1.4 supply formal modules and
the Lubin–Tate construction over every discrete valuation ring with finite residue field, and
its §§2.1–2.5 the torsion and reciprocity comparison over finite extensions of `ℚ_p`; this layer
adds the equal-characteristic torsion, ramification and reciprocity, and §4.2 states existence
and injectivity for every nonarchimedean local field. ClassFieldTheory
Layers 5–8 supply the local invariant, the local class formation, the absolute local Artin map
`Art_K : Kˣ → Gal(K^ab/K)` (arithmetic normalization), its conductors, and local existence for
finite extensions of `ℚ_p` and for norm subgroups of index prime to `p`, all at the pinned Tau
Ceti (`TauCeti.ClassFieldTheory.artinMap`, `TauCeti.ClassFieldTheory.conductorExponent`,
`TauCeti.ClassFieldTheory.localAbelianExistence` and
`TauCeti.ClassFieldTheory.localAbelianExistence_primeToResidueCharacteristic`); its scope section
excludes Lubin–Tate theory and `p`-primary existence in equal characteristic, which this layer
supplies. The completion `F_v` of a function field over `𝔽_q` at a place of any degree is such
a field: it is `κ(v)((T))` by the pinned `TauCeti.Place.completionEquivLaurentSeriesOfSection`
(§4.5), and `κ(v)((T))` is a nonarchimedean local field by
`TauCeti.LaurentSeries.isNonarchimedeanLocalField` (AlgebraicCurves Layer 9 is the planning
owner); so every statement applies at the places of Layers 0–7.

### 4.1 Lubin–Tate formal modules

Use LubinTateFormalModulesAndQuasiCanonicalLifts §§0.1–0.2 for formal modules, their
tangent-compatible coefficient actions and their adic points, and §§1.1–1.4 for Lubin–Tate
series, the Lubin–Tate formal module and its coordinate independence; that construction holds
over every discrete valuation ring with finite residue field, so over `O`. Formal-group
homomorphisms are the pinned `TauCeti.FormalGroupHom`. The ring and adic hypotheses are those
in the exact supplier contract. The statements below are for `char K=p`;
LubinTateFormalModulesAndQuasiCanonicalLifts §§2.1–2.5 supply their counterparts over finite
extensions of `ℚ_p`.

For a Lubin–Tate series `f` for `π` (`f ≡ πX` modulo degree `2` and `f ≡ X^Q` modulo `π`; for
instance `πX + X^Q`), let `F_f` be the Lubin–Tate formal module of
LubinTateFormalModulesAndQuasiCanonicalLifts §1.3: the commutative formal group law over `O`
(Mathlib `FormalGroup` with `FormalGroup.IsComm`) of which `f` is an endomorphism, with action
`[·]_f : O → End(F_f)`, `[a]_f ≡ aX` modulo degree `2` and `[π]_f = f`. Define the torsion
`μ_{f,m} := {α ∈ 𝔪_{K^sep} : f^{∘m}(α) = 0}` (evaluated only in maximal ideals of finite
extensions, where the series converge) and `K_{π,m} := K(μ_{f,m})`.

Prove lubinTate_torsion: for `m ≥ 1`, the Weierstrass polynomial of the power series `f^{∘m}`
has distinct roots, and `μ_{f,m}` is an `O`-module
isomorphic to `O/𝔭^m` (any `α ∈ μ_{f,m} ∖ μ_{f,m−1}` is a generator), `K_{π,m}/K` is totally
ramified and abelian of degree `(Q − 1)Q^(m−1)`, `α` is a uniformizer of `K_{π,m}`, `π` is a norm
from `K_{π,m}`, and `u ↦ (α ↦ [u]_f(α))` is an isomorphism `(O/𝔭^m)ˣ ≅ Gal(K_{π,m}/K)`. Neither
`K_{π,m}` nor the Galois action depends on the choice of `f` for the given `π`.
The torsion API is:

- For two series `f, g` for the same `π`, the strict comparison `F_g → F_f` of
  LubinTateFormalModulesAndQuasiCanonicalLifts §1.4 maps `μ_{g,m}` onto `μ_{f,m}`, `O`-linearly
  and compatibly with the Galois action, so `K_{π,m}` and the isomorphism with `(O/𝔭^m)ˣ` do not
  depend on `f`.
- Torsion identifies with `O/𝔭^m`; the field is Galois of the stated degree and `π` is a norm.
- For `m≥1`, `M=K_{π,m}`, a primitive torsion point `α` and `a∈Oˣ` with
  `a≢1 mod 𝔭^m`, put `j=ord_K(a−1)`, so `0≤j<m`; it is independent of the lift
  of the unit class. The automorphism
  `σ_a(α)=[a]_f(α)` has displacement `ord_M(σ_a(α)−α)=Q^j`.
  Under the unit-class isomorphism, `Gal(M/K)^0` is the whole group and
  `Gal(M/K)^r` is the image of `U_K^(r)` for every integer `r≥1`, trivial for `r≥m`.
- For `x ∈ Kˣ` with `d=ord_K(x)>0`, take the unramified extension `L/K` of degree `d`
  and a uniformizer `π_L` with `N_{L/K}(π_L)=x`. Relative formal modules give abelian
  fields `K_{x,m}/K` containing `L`, totally ramified over `L`, of degree
  `d(Q−1)Q^(m−1)` and norm group `⟨x⟩ × U_K^m` for `m≥1`.
  The unramified degree equals `ord_K(x)` and is not an independent parameter.

*Proof sketch.* Separability of `f^{∘m}` in
characteristic `p` needs a separate argument (its derivative is not a unit in general); it is
proved by showing that the roots are simple through the `O`-module structure. The degree is
computed by Newton polygons: the constant term of `f^{∘m}/f^{∘(m−1)}` is a unit times `π`, and all
its roots have the same valuation. For the ramification assertion, the formal difference
`[a]_f(α) −_f α = [a−1]_f(α)` is primitive level-`(m−j)` torsion. Its valuation in `M`
is `Q^j`, and ordinary subtraction has the same valuation because the formal addition
has linear part `X+Y` and integral higher terms. This determines the lower filtration;
the Herbrand function sends `Q^s−1` to `s` for `1≤s≤m`, giving the asserted upper groups.
(Yoshida, *Local class field theory via Lubin–Tate theory*,
§§3.1–4.2: Lemma 3.4, p. 416; Proposition 3.5, p. 417; Corollary 3.7, p. 418; Proposition 4.4,
p. 419; §5.1, Definition 5.3 and Proposition 5.4, p. 423; Proposition 5.10, p. 425;
Appendix II, Proposition 8.1, p. 436; Proposition 6.14 and its proof, p. 433.)

*Needs:* LubinTateFormalModulesAndQuasiCanonicalLifts §§0.1–0.2 (formal modules and adic
points) and §§1.1–1.4 (the Lubin–Tate formal module and its coordinate comparison); Tau Ceti
`TauCeti.FormalGroupHom`; Mathlib `FormalGroup`, `PowerSeries`; ClassFieldTheory Layer 5 (local fields and their
unramified extensions); Tau Ceti `TauCeti.LocalFieldsRamification.lowerRamificationGroup`,
`TauCeti.LocalFieldsRamification.herbrand` and
`TauCeti.LocalFieldsRamification.upperRamificationGroup` (lower groups, Herbrand function and
upper numbering);
AlgebraicCurves Layer 9 (the expansion of a completed place, pinned as
`TauCeti.Place.completionEquivLaurentSeriesOfSection`).

**Checks.**

- For `m = 1` the degree is `Q − 1`, prime to `p`; for `Q = 2`, `K_{π,1} = K` and `K_{π,2}/K`
  has degree `2`.
- For `m ≥ 2` the degree is divisible by `Q^(m−1)`, so the extension is wildly ramified and lies
  outside the prime-to-`p` existence theorem of ClassFieldTheory Layer 8.
- For `K = 𝔽_Q((π))` and `f = πX + X^Q`, `F_f` is the additive law `X + Y` with `[a]_f = aX`
  for `a ∈ 𝔽_Q` (LubinTateFormalModulesAndQuasiCanonicalLifts §1.3). Then `μ_{f,1}` is the set of
  the `Q` roots of `X(X^(Q−1) + π)`, an `𝔽_Q`-line under ordinary addition, and `K_{π,1}` is
  `K((−π)^(1/(Q−1)))`, of degree `Q − 1` because `X^(Q−1) + π` is Eisenstein. Over a finite
  extension of `ℚ_p` no Lubin–Tate law is additive, so computing torsion with ordinary addition
  would be wrong there.
- If `ord_K(x) = 2`, the relative field has unramified degree `2`, total degree
  `2(Q − 1)Q^(m−1)`, and its norm group has valuation subgroup `2ℤ`; using an unramified
  extension of degree `1` cannot give that norm group.
- For `Q=3,m=2`, unit classes with `ord_K(a−1)=0,1` have displacements `1,3`.
  The lower group orders at indices `0,1,2,3` are `6,3,3,1`, while the upper
  orders at `0,1,2` are `6,3,1`; identifying lower and upper numbering would give
  order `3` instead of `1` at depth `2`.
- For `Q=2,m=2`, the lower orders at `0,1,2` are `2,2,1` and the upper orders
  at `0,1,2` are also `2,2,1`; the first unit quotient is trivial, so there is
  no nontrivial tame factor to insert.

### 4.2 Local existence, local Kronecker–Weber and injectivity in equal characteristic

Prove localKroneckerWeber: `K^ab = K^ur · K_π` with `K_π = ⋃_m K_{π,m}`.

The next two theorems are stated for every nonarchimedean local field `K`, of either
characteristic. In characteristic zero they are the pinned
`TauCeti.ClassFieldTheory.localAbelianExistence` and `TauCeti.ClassFieldTheory.injective_artinMap`,
so their content is the case `char K = p`. Prove `localAbelianExistence_all`: every open
subgroup `H ⊆ Kˣ` of finite index, in particular one of index divisible by `p` when
`char K = p`, is the norm subgroup `TauCeti.ClassFieldTheory.localNormSubgroup K V` of an
abelian layer `V` (`OpenNormalSubgroup.IsAbelianClassFieldLayer`), that is, `N_{L/K}(Lˣ) = H` for
a finite abelian extension `L/K` inside `K^sep`. That `L` is unique and `[L : K] = [Kˣ : H]`, by
the pinned `TauCeti.ClassFieldTheory.localClassField_unique` and
`TauCeti.ClassFieldTheory.index_localNormSubgroup`, which hold in every characteristic.
`localAbelianExistence_laurentSeries` is its case `K = k((T))` with `k` finite, a local field by
`TauCeti.LaurentSeries.isNonarchimedeanLocalField`; it differs in its carriers (an intermediate
field of an algebraic closure, the field norm and `Module.finrank`) and states the uniqueness and
the degree itself. Prove `injective_artinMap_all`: the absolute local Artin map
`TauCeti.ClassFieldTheory.artinMap K : Kˣ →* G_K^ab` is injective.

Prove artinMap_completion_all, for every nonarchimedean local field: the image of `Art_K` is the
abelian Weil group `W_K^ab = {σ : σ|_{K^ur} ∈ φ^ℤ}`, and `Art_K` extends to an isomorphism of
topological groups onto `Gal(K^ab/K)` from the completion of `Kˣ` for its open subgroups of
finite index, `lim Kˣ/H`. Hence sending `H` to its class field is an inclusion-reversing
bijection from the open subgroups of finite index of `Kˣ` onto the finite abelian extensions of
`K` inside `K^sep`, the complete local class-field correspondence. In characteristic zero every subgroup of finite
index is open, that completion is Mathlib's profinite completion and the isomorphism is the
pinned `TauCeti.ClassFieldTheory.profiniteCompletionArtinEquiv`; in characteristic `p` the two
completions differ.

Prove lubinTate_artin: `Art_K(π)` is trivial on `K_π` and acts as `φ` on `K^ur`, and for
`u ∈ Oˣ`, `Art_K(u)` is trivial on `K^ur` and acts on `μ_{f,m}` by `[u⁻¹]_f`.

Write `U_K^(0)=Oˣ` and `U_K^(r)=1+𝔭^r` for `r≥1` (Tau Ceti's `TauCeti.unitFiltration K r`).
Unit-filtration reciprocity, `Art_{L/K}(U_K^(r)) = Gal(L/K)^r` for finite abelian `L/K` with
group `G` and integers `r ≥ 0`, holds in either characteristic; it is derived from suppliers as
follows and is not a target here. For a subgroup `H ≤ G` with fixed field `M`, the
restriction of `Art_{L/K}(x)` to `M` is `Art_{M/K}(x)` (ClassFieldTheory Layer 7,
`artinMap_restrict`), whose kernel is `N_{M/K}(Mˣ)` (Layer 6). Hence `Art_{L/K}(U_K^(r)) ⊆ H`
exactly when `U_K^(r) ⊆ N_{M/K}(Mˣ)`, exactly when `Gal(M/K)^r = 1`
(`TauCeti.ClassFieldTheory.unitFiltration_le_normGroup_iff_upperRamificationGroup_eq_bot`,
`M/K` being abelian), exactly when `G^r ⊆ H` (the image of `G^r` in `G/H` is `Gal(M/K)^r`,
`TauCeti.LocalFieldsRamification.map_restrictNormalHom_upperRamificationGroup`). Taking
`H = Art_{L/K}(U_K^(r))` and then `H = G^r` gives the equality. For an infinite abelian `E/K`,
with `Gal(E/K)^r` the inverse limit of the groups `Gal(L/K)^r` of its finite subextensions, the
image of `U_K^(r)` under `u ↦ Art_K(u)|_E` is `Gal(E/K)^r`: by the same Tau Ceti criterion each
finite-level norm group contains `U_K^(v)` once `G^v = 1`, so this map is continuous on the
compact group `U_K^(r)`; its image is closed, and a closed subgroup is the inverse limit of its
finite images. Since inversion preserves `U_K^(r)`, lubinTate_artin restricts
`Art_K(U_K^(r))` on `K_{π,m}` to the image of `U_K^(r)` under the unit-class isomorphism
`(O/𝔭^m)ˣ ≅ Gal(K_{π,m}/K)` of §4.1.

These extend ClassFieldTheory Layer 8's existence, injectivity and class-field correspondence,
pinned under `[CharZero K]` as `TauCeti.ClassFieldTheory.localAbelianExistence`,
`TauCeti.ClassFieldTheory.injective_artinMap` and
`TauCeti.ClassFieldTheory.localClassFieldCorrespondence`, to all nonarchimedean local fields.

*Proof sketch.* The Lubin–Tate extensions give norm groups `⟨π⟩ × (1 + 𝔭^m)` (Yoshida
Proposition 5.10, using the relative formal modules for an element `x` of positive valuation in
place of `π`); combined with the unramified extensions they realize every open subgroup of finite
index, and the base-change property (Theorem 5.15) shows the resulting map
`Kˣ → Gal(K_LT/K)` is compatible with norms from finite separable extensions. Local
Kronecker–Weber follows from the Hasse–Arf theorem (Tau Ceti
`TauCeti.LocalFieldsRamification.hasseArf`) as in
Yoshida §6. The map so constructed satisfies the two characterizing properties of the Artin map
(action on `K^ur` and triviality on norms), so it is ClassFieldTheory's `Art_K` up to the
normalization: Yoshida uses geometric Frobenius, and his `Art_K(x)` is the inverse of
ClassFieldTheory's. (Yoshida, Theorem A, pp. 411–412; Definition 4.10, p. 422; Proposition 5.10,
p. 425; Theorem 5.15 and Corollary 5.16, p. 427; the existence theorem in §5.3(iv), p. 428;
Theorems 6.11 and 6.15, pp. 432–433.)

*Needs:* Layer 4.1; ClassFieldTheory Layers 4, 6, 7 and 8; Tau Ceti
`TauCeti.ClassFieldTheory.artinMap`, `TauCeti.ClassFieldTheory.artinMap_restrict`,
`TauCeti.ClassFieldTheory.ker_artinMap_eq_iInf`, `TauCeti.ClassFieldTheory.localNormSubgroup`,
`OpenNormalSubgroup.IsAbelianClassFieldLayer`, `TauCeti.ClassFieldTheory.localClassField_unique`,
`TauCeti.ClassFieldTheory.index_localNormSubgroup`, `TauCeti.LocalFieldsRamification.hasseArf`,
`TauCeti.LocalFieldsRamification.map_restrictNormalHom_upperRamificationGroup` and
`TauCeti.ClassFieldTheory.unitFiltration_le_normGroup_iff_upperRamificationGroup_eq_bot`.

**Checks.**

- `H = ord⁻¹(rℤ)` for `r≥1` gives the unramified extension of degree `r`; the norm
  has valuation subgroup `rℤ` and is onto the units. For `r=1`, `H=Kˣ`, the extension
  is `K` and both its degree and the subgroup index are `1`.
- `H = ⟨π⟩ × (1 + 𝔭^m)` gives `K_{π,m}`, of degree `(Q − 1)Q^(m−1)`.
- The openness hypothesis cannot be dropped in characteristic `p`. For `K = 𝔽_p((T))` the
  quotient `U_K^(1)/(U_K^(1))^p` is an infinite compact `𝔽_p`-vector space, topologically
  generated by the classes of `1 − T^i` with `p ∤ i`, so it has discontinuous linear forms; their
  kernels pull back to subgroups of `Kˣ` of index `p` that are not open. Norm subgroups are open,
  so none of these is a norm group. In characteristic zero a subgroup of index `n` contains the
  open subgroup `(Kˣ)^n`, and the hypothesis is automatic.
- In characteristic `p` the extension of `Art_K` to the completion of `Kˣ` for all subgroups of
  finite index is onto `Gal(K^ab/K)` but not injective. An injective extension would be a
  homeomorphism of profinite groups. The closure in that completion of a non-open subgroup `N` of
  index `p` (previous Check) is open, so its image would be an open subgroup of `Gal(K^ab/K)`
  whose preimage under `Art_K` is `N`, and `N` would be a norm group. The completion for open
  subgroups of finite index is the source of the isomorphism.
- In `K = 𝔽_p((T))`, `1 + T` lies in every subgroup of index prime to `p`, so the prime-to-`p`
  existence theorem cannot show that `Art_K(1 + T) ≠ 1`. The `p`-primary class field of the next
  Check does: `[T^(−1), 1 + T) = 1 ≠ 0`, so `1 + T` is not a norm from `y^p − y = T^(−1)`.
- For `K = 𝔽_p((T))`, the subgroup `H = ⟨𝔽_pˣ, T, 1 + T²O⟩`, of index `p`, is the norm group of
  the Artin–Schreier extension `y^p − y = T^(−1)` (conductor exponent `2`, Layer 4.4; by 4.3,
  `[T^(−1), T) = 0` and `[T^(−1), 1 − aT) = −a`). Every norm subgroup of index prime to `p`
  contains `1 + TO`, so the prime-to-`p` theorem of ClassFieldTheory Layer 8 cannot produce `H`.
- With Yoshida's normalization substituted for ClassFieldTheory's, lubinTate_artin would read
  `[u]_f` instead of `[u⁻¹]_f`; the sign check is the action of `Art_K(π)` on `K^ur`.
- In `K_{π,2}/K` for `Q=3`, lubinTate_artin gives images of `U_K^(0),U_K^(1),U_K^(2)` of
  orders `6,3,1`. These are the upper group orders of §4.1, as unit-filtration reciprocity
  requires; the lower group orders `6,3,3,1` would disagree at depth `2`.
- Every `Art_K(u)` with `u ∈ Oˣ` is trivial on the unramified `ℤ_p`-extension. On the
  tower `⋃_m K_{π,m}` the image of `U_K^(r)`, `r≥1`, is `1+𝔭^r` inside
  `lim_m (O/𝔭^m)ˣ = Oˣ`, its finite images being `U_K^(r)/U_K^(m)` for `m≥r`.

### 4.3 The Schmid–Witt symbol

Define `[·,·)_n : Q_n(K) × Kˣ → ℤ/p^n` (`K` of characteristic `p`) by
`[℘y, b)_n := Art_K(b)(y) − y`, and `[·,·)_∞ : Q_∞(K) × K̂ˣ → ℤ_p` on the `p`-adic
completion `K̂ˣ = lim Kˣ/(Kˣ)^(p^n)` by the same formula (using the pro-`p` quotient of
`Art_K` from 4.2). Here every finite-level quotient has the quotient topology from the local
field and `K̂ˣ` its inverse-limit, profinite topology. Its `p`-adic module topology is generally
finer and is not used for this duality.
Prove schmidWitt_perfect: `[ , )_n` is bilinear, kills `(Kˣ)^(p^n)` and induces a perfect
pairing of the discrete group `Q_n(K)` with the profinite group `Kˣ/(Kˣ)^(p^n)`; the infinite
version identifies each side with the continuous `ℤ_p`-linear dual of the other, with the
topologies specified in 3.1. At a fixed finite length it is not perfect
against the whole of `K̂ˣ`. Prove schmidWitt_characterization: the symbol is the unique
`ℤ_p`-bilinear continuous pairing with `[a, T′) = Tr_{W(k)/ℤ_p}(a)` for `a ∈ W(k)` and any
uniformizer `T′`, and `[[cT′^(−i)], T′) = 0` for `c ∈ k`, `i > 0`, `p ∤ i`. Prove
schmidWitt_formula: for `x ∈ W(K)` and `y ∈ K̂ˣ`,

```text
[x, y) = Tr_{W(k)/ℤ_p} Res( x̃ · dlog ỹ ),
```

where `x̃` lies in the `p`-adic completion `R = lim_m W_m(k)((T))` of `W(k)((T))`, and is
the characteristic-zero lift of the reduced representative of Layer 3.2
(`[cT^(−i)] ↦ [c]T^(−i)`) and, for `y = T^e ∏ (1 − a_{ij}T^i)^(p^j)` in the pro-`p` completion (`e ∈ ℤ_p`),
`dlog ỹ := e·dT/T + Σ_{i,j} p^j dlog(1 − [a_{ij}]T^i)`. For `e ∈ ℤ` this is the logarithmic
derivative of the usual Teichmüller-coefficient lift. For general `e` it is the limit of these
logarithmic derivatives at finite precision; no Laurent monomial `T^e` with noninteger exponent
is required. The residue is taken at each finite precision and
then passed to the inverse limit; the pole orders need not have one common lower bound.
Finally prove schmidWitt_normGroup: for a finite
subgroup `B ⊆ Q_n(K)`, the compositum of the extensions `K(℘⁻¹b)`, `b ∈ B`, has norm group the
annihilator of `B` in `Kˣ`.

*Proof sketch.* Bilinearity and the kernel are formal from Layer 3.1 (iii). Perfectness is
Layer 3.1 (iii) combined with the topological isomorphism `K̂ˣ ≅ Gal(K^ab/K)^(p)` of 4.2. The
characterization holds because the pairing is continuous and the elements `T′`, `1 − aT′^i`
topologically generate `K̂ˣ`; the value on `W(k)` is the Frobenius computation on the unramified
extension, and the vanishing on Teichmüller poles is Schmid's theorem. The explicit formula is
checked on the generators `(x, T)`, `(β, 1 − aT^i)` and `([bT^(−l)], 1 − aT^i)`, using that the
right side is also bilinear and continuous. The norm-group statement is the annihilator form of
4.2. (Kosters–Wan, Theorem 3.4, pp. 8–9; §4.1 and Remark 4.1, pp. 14–15; Proposition 4.2, p. 15;
Proposition 4.4 and proof, pp. 15–16; §4.4's completed ring `R`, p. 17; Theorem 4.7 and proof, pp. 18–19.)

*Needs:* Layers 3.1, 3.2 and 4.2; ClassFieldTheory Layer 7.

**Checks.**

- A constant class `a ∈ W(k)` pairs with `b` as `v(b) · Tr_{W(k)/ℤ_p}(a)`: trivially with units,
  and by the trace with a uniformizer.
- At `n = 1`, `T^p` pairs trivially with every class, while its image in `K̂ˣ` has valuation
  coordinate `p ≠ 0`: perfectness at finite length needs the quotient by `(Kˣ)^p`.
- Computing `[x, y)` by dividing ghost coordinates in characteristic `p` is meaningless (the ghost
  map is not injective there); the formula requires the characteristic-zero completed ring `R`.
- The reduced class `Σ_{j≥0} p^j[T^(−(pj+1))]` has coefficients tending to zero but unbounded
  pole orders. Its lift lies in `R` and not in ordinary `W(k)((T))`; modulo `p^m` only finitely
  many negative terms remain, so every finite-precision residue is defined.

### 4.4 Conductors of Artin–Schreier–Witt extensions

For `K = k((T))` and `x ∈ W(K)` in the reduced form of Layer 3.2, prove `aswConductor_eq`: for
every `n ≥ 0` the conductor exponent `TauCeti.ClassFieldTheory.conductorExponent` of
`K(℘⁻¹π_n(x))/K`, the least `u` with `U^(u) ⊆ N(K(℘⁻¹π_n(x))ˣ)`, equivalently
`U^(u) ⊆ ker Art_K` on that extension (`U^(0) = Oˣ`, `U^(u) = 1 + 𝔭^u`), is

```text
u_n = 0                                               if v(c_i) ≥ n for all i,
u_n = 1 + max { i · p^(n − v(c_i) − 1) : v(c_i) < n }   otherwise.
```

Only the terms with `v(c_i) < n` affect `π_n(x)`, and there are finitely many since `c_i → 0`:
a term with `v(c_i) ≥ n` lies in `p^n W(K) ⊆ V^n W(K)`. The theorem is therefore stated for
`x = c₀ + Σ_{i∈s} c_i·[T^(−i)]` with `s` a finite set of positive indices prime to `p`, every
`c_i ∈ W(k)` nonzero, and any constant `c₀ ∈ W(k)`, which is congruent to some `cβ` modulo
`℘W(k)`. The extension is any field `L/K` generated by the first `n` coordinates of a Witt
vector `y` over `L` with `π_n(℘y) = π_n(x)`; such an `L` is `K`-isomorphic to `K(℘⁻¹π_n(x))`. At
`n = 0` the extension is `K` and both sides are `0`.

For a nonzero reduced class `x ∈ Q_∞(K)`, put
`n₀ = min(v(c), min_{p ∤ i} v(c_i))` and let `x₀ = p^(−n₀)x` in `Q_∞(K)`.
This is the primitive class obtained by dividing all reduced coefficients by `p^n₀`.
Prove aswUpperRamification: evaluation on `x₀` identifies
`Gal(K(℘⁻¹x)/K)` with the full continuous dual `Hom_cont,ℤ_p(ℤ_p x₀, ℤ_p)`;
its upper ramification group `G^r` (`r ≥ 1`) consists of the maps `τ` with
`v(τ(x₀)) ≥ min_{p ∤ i} (v(c_i) + max(0, ⌈log_p(r/i)⌉)) − n₀`.
Here `v(0) = ∞`, the minimum of an empty family is `∞`, and `∞−n₀=∞`.
For primitive `x`, `n₀=0`. Evaluation on the unnormalized `x` has image
`p^n₀ℤ_p`, and does not identify the group with its full abstract dual when `n₀>0`.
At finite length `n≤n₀` the extension is trivial; for `n>n₀` it is the
length-`(n−n₀)` layer of `x₀`, and its ramification groups are the images of the
displayed subgroup. The zero class gives the trivial extension and trivial groups;
a nonzero constant-only class gives an unramified tower with trivial positive groups.
The conductor API is:

- For finite abelian extensions, `f(L₁L₂/K)=lcm(f(L₁/K),f(L₂/K))` as conductor ideals;
  the exponents therefore take their maximum.
- At length one, a nonzero pole part has conductor `1+max{i:c_i≠0}`.
- A constant-only class has conductor zero, in agreement with
  ArithmeticGaloisRepresentations §3.7.

*Proof sketch.* Unit-filtration reciprocity (§4.2) identifies `Art_{L/K}(U_K^(r))` with
`Gal(L/K)^r` at every finite abelian level, and its inverse-limit form does so on the tower
`K(℘⁻¹x)`. This is the input used in Kosters–Wan §4.5.1 immediately before Theorem 4.12,
p. 21. The image of `U^(r)` under the Schmid–Witt symbol is computed from the explicit
formula of 4.3 on the topological generators `(1 − aT^i)^(p^j)` of the principal units, which lie
in `U^(r)` exactly when `ip^j ≥ r`, with `j ≥ 0`; thus the least allowed `j` is
`max(0, ⌈log_p(r/i)⌉)`. This nonnegative bound must be retained when passing to a character
quotient; Herbrand's theorem passes to quotients. Normalize the class first so that
its character is onto `ℤ_p`; division by `p^n₀` shifts the finite layers and subtracts
`n₀` from the valuation bound. (Kosters–Wan, Theorem 4.12, pp. 21–22;
Lemma 4.13 and the normalization preceding Proposition 4.14, p. 22;
Proposition 4.14 and proof, pp. 22–23.)

**Source correction.** The displayed bound in Kosters–Wan Proposition 4.14 omits this clamp,
as does the expression for `φ₁(U^r)` in Theorem 4.12.
The unit generators preceding Theorem 4.12 have nonnegative indices; negative powers of `p`
cannot supply additional units. The conductor formula itself is unchanged.

*Needs:* Layers 3.2, 4.2 (unit-filtration reciprocity) and 4.3; Tau Ceti
`TauCeti.LocalFieldsRamification.map_restrictNormalHom_upperRamificationGroup` (quotient
compatibility), `TauCeti.ClassFieldTheory.conductorExponent` with
`TauCeti.ClassFieldTheory.conductorExponent_le_iff` (unit-defined conductors) and
`TauCeti.LaurentSeries.isNonarchimedeanLocalField`; ClassFieldTheory Layer 7 (the Artin map).

**Checks.**

- Every constant class has conductor exponent `0`.
- At length `1` a single coefficient `c_m ≠ 0`, `p ∤ m`, gives `m + 1`.
- At length `2` a sole coefficient `c_m` with `v(c_m) = 1` gives `m + 1`, while a unit coefficient
  gives `pm + 1`; a formula ignoring `v(c_i)` would give `pm + 1` in both cases.
- For `x=p[T⁻¹]`, `n₀=1` and `x₀=[T⁻¹]`. At `r=1` the normalized bound is
  `1−1=0`, so `G¹=G≅ℤ_p`; evaluation on `x` instead has image `pℤ_p`.
  The length-one layer is trivial and the length-two layer has conductor exponent `2`.
- For `x = β + p[T^(−m)]`, `m > p` prime to `p`, the infinite extension has Galois group
  `ℤ_p` and inertia `pℤ_p`. At `r = 1` the corrected bound is `1`; the unclamped bound is
  at most `0` and incorrectly makes the whole Galois group inertia. A constant-only class
  has `G^r = 0` for every `r ≥ 1`.
- The finite layers are cut out by the length-`n` equation, not by `℘y = x` itself. For
  `x = [T^(−1)]` the first `n` coordinates of a solution generate a field of degree `p^n`, so no
  finite extension of `K` contains a full solution of `℘y = x`; a statement that required one
  would hold only for classes in `℘W(K)`, whose extension is `K`.

### 4.5 Finite ray characters and local-coordinate comparisons

For an effective modulus `m`, use §AL.3.10.4, *Ramified rank-one curve reciprocity*, for the
ray quotient `C_m = C_K / im U_m`, with
`U_m = ∏_v U_v^{m_v}`, `U_v^0 = O_vˣ` and `U_v^j = 1 + 𝔭_v^j` for `j ≥ 1`.
Its degree and rigidified-Picard comparisons give
`0 → C_m⁰ → C_m → ℤ → 0`, with `C_m⁰` finite. For `m ≠ 0`, the kernel of
`C_m → Pic(X)` is the quotient of `∏_{v|m}(O_v/𝔭_v^{m_v})ˣ` by the image of `kˣ`;
for `m = 0` it is trivial. Finiteness follows from this sequence and finiteness of `Cl⁰`.
Approximation moves a degree-one divisor away from `m`. Fix a class `a ∈ C_m` of
valuation degree `1`, and `r ≥ 1`. The finite quotient `C_m/⟨a^r⟩` fixes the degree direction;
`C_m` itself is infinite. Define RayCharacterData to consist of a finite abelian group `A`,
a specified isomorphism `C_m/⟨a^r⟩ ≅ A`, a selected character `χ : A → μ_N` for a
specified `N ≥ 1`, and its local restriction maps. Write `θ : C_K → A` for the
quotient map followed by this isomorphism, and `χ∘θ : C_K → μ_N` for the selected
global character. Define rayCharacterData_conductor as the **quotient conductor**:
the least `m′≤m` for which `θ` kills every `U_v^{m′_v}`. Define
rayCharacterData_selectedConductor by the same condition on `χ∘θ`; this is the
**selected-character conductor**. These data use the existing ray class group and
finite-group notions. Here `U_v^0 = O_vˣ` and `U_v^j = 1 + 𝔭_v^j` for `j ≥ 1`.

The ray-character data and least conductor have the following API:

- The induced global character has finite image.
- For either map, a positive local conductor exponent `c` kills `U_v^c` and does
  not kill `U_v^(c−1)`; exponent zero means that this map kills every local unit.
- The selected-character conductor divides the quotient conductor, with equality
  when `χ` is faithful. The quotient conductor is the componentwise maximum over
  all characters of `A`, whether or not the selected character is faithful.
- After the degree splitting, `θ(a)` determines the quotient's constant-field part;
  `χ(θ(a))` determines that of the selected character.

The local wild cyclic parts use §§3.2 and 4.3–4.4; the prime-to-`p` parts use ClassFieldTheory.
(Milne, Appendix A, A.10–A.11, pp. 134–136, for finite norm quotients;
Kosters–Wan, Proposition 4.14, pp. 22–23, for the wild conductor;
Conrad, *Geometric global class field theory*, §2, pp. 1–3, for the ray-class interpretation.)

For an actual normalized place `v` of any degree, consume the local expansion isomorphism
`ι : F_v ≃ κ(v)((T))` of the pinned Tau Ceti, `TauCeti.Place.completionEquivLaurentSeriesOfSection`
(`TauCeti/FieldTheory/FunctionField/Place/Expansion/Laurent/CoefficientField.lean`), specified by a
coefficient-field section `κ(v) → O_v` lifting the residue map and a uniformizer sent to `T`; it
carries the valuation of `v` to the `T`-adic one
(`TauCeti.Place.valuation_completionEquivLaurentSeriesOfSection`), hence unit filtrations to unit
filtrations. Over a finite constant field `κ(v)/k` is separable, so the `k`-linear form
`TauCeti.Place.completionEquivLaurentSeriesResidueField` (same file) applies. AlgebraicCurves Layer 9 is
the planning owner of these expansions. Prove schmidWitt_localCoordinates: transporting
through `ι` preserves the residue conductor `n_v` and the local self-dual volume
`q_v^(−n_v/2)` of `O_v` (AutomorphicLFunctionsAndLocalFactors §AL.0.3.1) for a nonzero rational
differential `ω` and its residue character (§AL.0.6.1). Prove schmidWitt_changeParameter:
changing the uniformizer and coefficient section changes reduced representatives and lifts,
but the transported Artin symbol and conductor are unchanged. Both are comparison statements
on the supplied completion, not an identification of the global field with its Laurent-series
completion. (Kosters–Wan, Proposition 4.2, p. 15, and Proposition 4.4 and proof, pp. 15–16, whose
characterization uses every uniformizer; Yoshida, Appendix I, §7, p. 434, for local expansions.)

Prove localCoordinates_truncation: for every `N ≥ 1`, the integral-coordinate map induces
a ring isomorphism `O_v/𝔭_v^N ≃ κ(v)[T]/(T^N)`, compatible with the projections for
`N′ ≤ N`; for `N = 0` both sides are the zero ring. This is the quotient of the pinned integral
expansion isomorphism `TauCeti.Place.completionIntegersEquivPowerSeriesOfSection`
(`TauCeti/FieldTheory/FunctionField/Place/Expansion/CoefficientField.lean`; its `k`-linear form
`TauCeti.Place.completionIntegersEquivPowerSeriesResidueField`) by the corresponding powers of the
maximal ideals, which it matches by
`TauCeti.Place.mem_filtration_iff_le_order_completionIntegersEquivPowerSeriesOfSection`
(Yoshida, Appendix I, §7, p. 434).

*Needs:* §§0.1–0.2, 3.1–3.2 and 4.1–4.4; AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1 and
AL.0.6.1 (residue conductor and local self-dual volume); Tau Ceti
`TauCeti.Place.completionEquivLaurentSeriesOfSection`,
`TauCeti.Place.completionIntegersEquivPowerSeriesOfSection` and their `k`-linear forms;
AlgebraicCurves Layer 9; ArithmeticGaloisDuality §R02.3.2;
AlgebraicCurves Layers 3 and 5 (approximation and finite degree-zero classes);
Mathlib finite abelian groups and characters.

**Checks.**

- On `𝔽_q(t)` with `m = 0`, the quotient is `ℤ/r`; a degree character has conductor zero
  regardless of its value on the degree-one class, so that value cannot be reconstructed from
  its restrictions to local units.
- On `𝔽_q(t)`, the degree-zero ray group is trivial for `m = 0`, has order `q−1` for
  `m = [0]+[∞]`, and is the additive group of order `q` for `m = 2[0]`.
  In the last case the classes of `1+cT` modulo `T²` add their coefficients;
  replacing all positive unit depths by the tame quotient misses this wild part.
- For `y^p−y = T⁻¹`, the local character kills `U^2` and not `U^1`; its conductor is `2`,
  whereas an unramified character kills `U^0` and has conductor `0`.
- On `ℙ¹/𝔽_p`, use `m=2[∞]`, `a=[0]` and `r=1`. The quotient is
  `A=(𝔽_p,+)` and its Lang cover is `y^p−y=t`, with quotient conductor `2[∞]`.
  Selecting the trivial character gives selected-character conductor zero; a nontrivial
  character is faithful and has conductor `2[∞]`.
- Omitting the finite degree quotient gives an infinite group and cannot define finite
  RayCharacterData.
- For `F = 𝔽_q(t)`, `v = ∞` and `π_v = t⁻¹`, the local coordinate sends `π_v` to `T`
  and `dt` to `−T⁻² dT`, giving conductor exponent `−2` and `μ(O_v) = q`.
  Sending `t` to `T` reverses the valuation and fails the comparison.
- At the degree-two place `t² + 1` of `𝔽_3(t)` (irreducible, since `−1` is not a square
  modulo `3`), `κ(v) = 𝔽_9` and `ι` identifies `F_v` with `𝔽_9((T))`, `T ↦ t² + 1`, `𝔽_3`-linearly.
  A comparison with `𝔽_3((T))`, the form available at rational places only, would have residue
  field `𝔽_3` and lose `d_v = 2`.
- Modulo `T²`, `(1+T)² = 1+2T`; in characteristic two it is `1`.
  Keeping the quadratic coefficient gives the wrong precision-two multiplication.

### 4.6 Rigidified Picard schemes

Here, and in §4.7, `k` may be any perfect field, `X/k` is a smooth projective geometrically
connected curve of genus `g`, and `m` is any effective divisor, viewed as a finite closed
subscheme of length `N = deg_k m`. Put `U = X − supp(m)`. No point of `X(k)` is chosen.
For `m ≠ 0`, use the degree-`d` part of the rigidified Picard sheaf and its smooth
representing algebraic space from RelativeJacobiansAndIntegralCurveModels §§1.3–1.5.
Its pairs are `(L,ψ)` with `ψ : O_{m_T} ≅ L|_{m_T}`; the supplier uses this same direction.
For `m=0`, use SchemeAndStackFoundations §3.6's ordinary relative Picard sheaf.
Write `Pic_m^d` for these spaces and `J_m=Pic_m^0`. The supplied unit sequence and
universal rigidified family are used with tensor, dual and base change as supplied.

Prove generalizedPicard_schemeStructure: the forgetful morphism `Pic_m^d → Pic_X^d` to the
ordinary Picard scheme is affine, smooth of relative dimension `N−1` for `N>0`, so each
component is separated; each component is a smooth geometrically connected scheme, `J_m` is a
commutative algebraic group and `Pic_m^d` is a `J_m`-torsor under tensor product. Its
dimension is `g+N−1` for `N>0`, and `g` for `m=0`. The forgetful maps
`Pic_{m′}^d → Pic_m^d` for `m≤m′` are morphisms of these schemes, compatible with
composition, tensor and field extension. Scheme structure is
RelativeJacobiansAndIntegralCurveModels §1.8 applied over `Spec k` to the separated smooth
locally finite-type group algebraic space `⨆_d Pic_m^d`; affineness over the scheme `Pic_X`
gives it directly as well. What this target adds to the supplied algebraic spaces is that
affineness, geometric connectedness, the torsor structure, the dimension and the
forgetful-map compatibilities.

For `m≠0`, use the supplied exact unit sequence

```text
1 → 𝔾_m → Res_{m/k} 𝔾_m → J_m → J → 0,
```

where `J=Pic_X^0` and the boundary of `u` is `(O_X,u)`. Prove
generalizedJacobian_linearStructure: the kernel of `J_m → J` is smooth connected
affine of dimension `N−1`. Over an algebraic closure, with `r=#supp(m_k̄)`, its torus
quotient has rank `r−1` and its unipotent kernel has dimension `N−r`; the unit filtration
has additive successive quotients. The unipotent group need not be a product of
additive groups. At `m=0`, the forgetful map is the identity with zero kernel.

*Proof sketch.* After a finite separable field extension splitting a point of `m`,
normalize the ordinary Poincaré bundle there. With `A` the rank-`N` algebra of `m` and
`M` its restricted universal line bundle, normalized generating sections satisfy
`λ(β)=1` and `Aβ=M`, where evaluation at the chosen point is `λ : M → O`.
The generator condition inverts the determinant of `A → M`, `a ↦ aβ`, so this is an
affine open in a rank-`N−1` affine bundle. The supplied rigidified space is therefore
affine over the ordinary Picard scheme after this extension; affine descent makes it
affine over `Pic_X` over `k`, hence separated, and a scheme, which
RelativeJacobiansAndIntegralCurveModels §1.8 also gives once separatedness is known. The
supplied unit sequence identifies its geometric fibers with units modulo scalars; splitting
the Artin algebra gives the dimension and structure.
(Guignard, §4.7, Proposition 4.8 and Lemma 4.9, pp. 1317–1319; Conrad, §2, pp. 1–3.)

*Needs:* RelativeJacobiansAndIntegralCurveModels §§1.3–1.5 and §1.8; SchemeAndStackFoundations
§§1.1, 3.3 and 3.6; Tau Ceti `TauCeti.DescentDatum.descended` and
`TauCeti.DescentDatum.isPullback_toDescended` (affine descent along `Pic_X ⊗_k k′ → Pic_X`);
JacobianChallenge Layers A–C; ReductiveGroupsPartII RG2.0a.

**Checks.**

- At `m = 0`, both the functor and `Pic_m^d` are the ordinary Picard sheaf and its degree
  component. The expression `g+N−1` is not used at `N=0`.
- If `m` is one rational point, normalizing the fiber removes scalar automorphisms and
  `Pic_m^d ≅ Pic_X^d`; `J_m → J` has zero-dimensional trivial kernel, not a new `𝔾_m`.
- On `ℙ¹`, `m=[0]+[∞]` gives `J_m=(𝔾_m²)/𝔾_m ≅ 𝔾_m`. For `m=2[∞]`, a normalized
  unit is `1+bT` modulo `T²`, and multiplication adds `b`, so `J_m ≅ 𝔾_a` in every
  characteristic, including two. Inverting the coordinate gives the same test at `2[0]`.
- A single closed point of degree two has, after separable closure, two points in its support;
  its kernel is `Res_{κ(v)/k} 𝔾_m/𝔾_m`, a one-dimensional torus, not `𝔾_a`.
  This tests degree and field extension in the functor and in both representing schemes.
- On the real conic `x²+y²+z²=0`, take a closed point `m` of degree two. There is no
  real degree-one line bundle, so `Pic_m^1(ℝ)=∅`, although the ordinary relative
  `Pic_X^1` has a real point with a nonzero Brauer obstruction. The construction gives
  a torsor without promising a rational point. Finite-field points are established in §4.8.

### 4.7 The ray Abel map and Rosenlicht's universal property

Over every perfect field, form the ray Abel map `α_m : U → Pic_m^1` by `x ↦ (O(x),1|_m)` when `m ≠ 0`, and by the ordinary
Abel map when `m=0`. Over finite fields this is §AL.3.10.4's supplied Abel map. Extend its
base-change and forgetful compatibilities and its additive maps `Sym^n U → Pic_m^n`
to the perfect-field setting, compatible with addition of divisors
and with `n=0,1`. For `m ≠ 0` and `n ≥ max(0,2g+N−1)`, prove
rayAbel_affineBundle: this map is a torsor under the vector bundle
`pr_* L_univ(−m)` of rank `n−N−g+1`, hence smooth surjective with geometrically connected
fibers. Indeed, the base-change-compatible exact sequence
`0 → pr_*L(−m) → pr_*L → pr_*(L|_m) → 0` identifies its fiber with the inverse image of
the universal rigidification. Every such section is nonzero on every curve fiber and cuts
out an effective degree-`n` divisor disjoint from `m`. The `m=0` projective-bundle form is
§3.7, `abelMaps_highDegree`, with its descent when there is no rational point. (Guignard, Propositions
4.11–4.12, pp. 1319–1320, and Proposition 4.14 and proof, pp. 1320–1321.)

Let `G` be a smooth connected commutative algebraic group over the perfect field `k`, `Q` a
`G`-torsor, and `u : U → Q` a morphism. Say that `u` has modulus `m` when, after every
algebraically closed field extension, `u(div f)=0` for every rational function `f` with
`f ≡ 1 mod m`. Its divisor is supported in `U`; at `m=0` every nonzero `f` is allowed.
For a degree-zero divisor, the sum of values in the torsor is a well-defined element of
`G`, independent of a temporary choice of origin in `Q`.
Prove rayAbel_rosenlicht: `u` has modulus `m` if and only if there is a unique pair
of a group homomorphism `h : J_m → G` and an `h`-equivariant morphism
`h¹ : Pic_m^1 → Q` such that `u = h¹ ∘ α_m`. The modulus and Abel-map API is:

- Modulus and the induced maps commute with field base change.
- Composition with a homomorphism of torsors preserves the modulus and composes the induced maps.
- Enlarging the modulus and restricting the open set preserves the modulus relation.
- The factoring pair is unique and compatible with all three operations.

This is the universal property for a specified modulus; it is stated over
perfect fields, not only finite fields. (Russell, §3.3, p. 34, for the principal-congruence
form of Rosenlicht's property; the following proof uses the preceding Abel-bundle theorem.)

*Proof sketch.* Over an algebraic closure, sum `u` on `Sym^n U`, with values in the `n`-fold
contracted product of `Q`. Two effective divisors in a fiber of the ray Abel map differ by
`div f` with `f ≡ 1 mod m` (with no condition at zero modulus). The modulus relation makes
their images equal. In high degree, the Abel map is smooth surjective with geometrically
reduced fibers, so equality on geometric points gives equality on its fiber product;
fppf descent gives a morphism on `Pic_m^n`. Addition of effective divisors makes these
morphisms compatible as `n` increases. Translate by high-degree divisors and subtract their
values to obtain `h` on `Pic_m^0` and `h¹` on `Pic_m^1`. Every divisor class is a difference
of effective classes in arbitrarily high degrees, so the resulting maps are independent
of the translation, are equivariant and are unique. Uniqueness descends them to `k`.
Conversely, the rigidified bundle associated to `div f` with `f ≡ 1 mod m` is the unit,
so any such factorization kills that divisor. This proof uses no fundamental-group
invariance for affine bundles.

*Needs:* §4.6; AutomorphicLFunctionsAndLocalFactors §AL.3.10.4, *Ramified rank-one curve reciprocity* (the finite-field Abel map);
JacobianChallenge Layers A–C (coherent cohomology and base change);
SchemeAndStackFoundations §§1.1 and 3.7 (descent and ordinary Abel maps); Tau Ceti
`TauCeti.homDescentEquiv` (descent of morphisms along the Abel map and to `k`).

**Checks.**

- At `m=0`, the Abel map and universal property recover the ordinary Picard torsor and
  Albanese property. On `ℙ¹`, its degree-zero group is trivial and a map with modulus zero
  to a commutative group torsor is constant.
- On `ℙ¹`, `m=[0]+[∞]`, trivialize degree zero using `[1]`. For
  `D=[c]−[1]`, multiplication by `(t−c)/(t−1)` carries its canonical rigidification to
  `(c,1)`. In the coordinate `u_0/u_∞` on `J_m`, the Abel map is `c ↦ c`, and `t : 𝔾_m → 𝔾_m`
  satisfies the modulus relation. Inversion would fail this factorization test.
- On `ℙ¹`, `m=2[∞]`, put `T=t⁻¹` and translate by `[0]`. Normalize a rigidification to
  `1+bT` and use coordinate `−b` on `J_m ≅ 𝔾_a`. The divisor `[c]−[0]` is principal with
  function `1−cT`, so the Abel map is `c ↦ c`. The map `t : 𝔸¹ → 𝔾_a` has modulus `2[∞]`:
  the coefficient of `T` in the principal congruence relation forces the sum of its values
  to be zero. It fails modulus `[∞]`, since `(t−1)/t ≡ 1 mod T` but
  `u([1]−[0])=1`. This also works in characteristic two.
- For positive `m`, a high-degree Abel fiber has dimension `n−N−g+1`; for
  `ℙ¹,m=2[∞],n=1` it is a point, and for `n=2` it is an affine line. The latter has
  nontrivial Artin–Schreier covers in characteristic `p`. Connected fibers alone do not
  identify finite étale covers of the total space and base.
- For an elliptic curve and `m=[P]`, the degree-one map from `X−{P}` misses the class
  of `P`. Thus surjectivity cannot be asserted below `n≥2g+N−1=2` in general.

### 4.8 Ray classes as rational rigidified line bundles

Return to `k=𝔽_q`, with `q` any prime power, including powers of two, and the exact-constant
curve of §0. Consume §AL.3.10.4, *Ramified rank-one curve reciprocity*, for the degree-preserving
isomorphism `C_m ≅ ⨿_{d∈ℤ} Pic_m^d(k)`, its degree-zero identification with `J_m(k)`,
its degree-one torsor comparison and its modulus, tensor and divisor compatibilities.
In particular `Pic_m^1(k)` is nonempty, even when `U(k)` is empty; no effective degree-one
divisor is assumed.

Prove rayPicard_coordinateComparison: in the convention `O_m → L|_m` of §4.6, the
supplied comparison sends an idele `b` to `O(D)`, `D=Σ_v ord_v(b_v)[v]`, with
rigidification section `b_v⁻¹` at each `v|m`. Thus a local unit `u` maps to `(O,u⁻¹)`,
whereas the boundary in the supplied unit sequence is `(O,u)`. Approximation gives a
meromorphic section with the prescribed jets, and changing that section by a function
congruent to one preserves the pair; this identifies the convention with the supplied
ray-class isomorphism. The inverse direction for the rigidification must not be substituted
without also inverting its section. (Conrad, §2 and Theorem 3.2, pp. 1–4; Guignard,
§4.7, pp. 1317–1318.)

*Needs:* AutomorphicLFunctionsAndLocalFactors §AL.3.10.4, *Ramified rank-one curve reciprocity*; §4.6; AlgebraicCurves Layers 3–5
(divisors and approximation).

**Checks.**

- On `ℙ¹`, `m=0`, the full group is `ℤ`, its degree-zero part is zero and its degree-one
  fiber is a singleton. Replacing the full group by `J_m(k)` loses constant characters.
- For `m=[0]+[∞]`, the divisor `[c]−[1]` maps to `c` in the multiplicative coordinate of
  §4.7, while an idele with local unit `λ` at zero and one elsewhere maps to `λ⁻¹`.
  Over `𝔽_5`, `λ=2` therefore gives `3`, not `2`.
- For `m=2[∞]`, a local idele unit `1+bT` maps to rigidification `1−bT` modulo `T²`,
  hence to `b` in the additive coordinate of §4.7. The degree-zero ray group has order
  `q`, and forgetting to `[∞]` kills it. The same inversion computation is valid at `p=2`.
- A degree-one divisor need not be effective, and need not be a rational point outside
  `m`. Using an effective degree-one divisor as the degree splitting would impose an
  extra hypothesis on `X`; the comparison imposes none.

### 4.9 Lang ray covers, Frobenius and geometric connectedness

Choose `a ∈ Pic_m^1(k)` and put `A=J_m(k)`. Use §AL.3.10.4, *Ramified rank-one curve
reciprocity*, for the Lang isogeny `L_m(y)=Frob_q(y)−y` with kernel `A` and its pullback
along `α_a(x)=α_m(x)−a`. Denote the supplied torsor by `Y_{m,a} → U`; its deck action
is translation on `y`. Its finite étaleness, modulus compatibilities and geometric
connectedness are part of that supplied geometric construction and comparison.

Prove rayLang_coordinateComparison: with §4.8's coordinates, arithmetic Frobenius at
a degree-`d` closed point `v∈U` translates by `[v]−d·a`, and its Artin character is
`b ↦ [b]_m−deg(b)·a` from `C_K` to `A`. Sum the Lang equation over the `d`
conjugates of a geometric point: the left side is `Frob_q^d(y)−y`, and the right side
is `[v]−d·a`. The supplied finite-cover comparison then gives the displayed Artin
character. Geometric Frobenius has the opposite translation. The rank-one local-system
convention in §AL.3.10.4 evaluates a character on inverse arithmetic Artin, so it inverts
these deck eigenvalues. (Conrad, Theorem 3.2, p. 4.)

*Needs:* AutomorphicLFunctionsAndLocalFactors §AL.3.10.4, *Ramified rank-one curve reciprocity*; ArithmeticGaloisDuality §R02.3.2;
§§4.6–4.8; ReductiveGroupsPartII RG2.3.7 for the supplied Lang isogeny.

**Checks.**

- On `ℙ¹`, `m=0`, `A=0` and the Lang cover is the identity, which is geometrically
  connected. Constant extensions will come from the degree factor in §4.10.
- For `m=[0]+[∞]`, `a=[1]`, the equation is `z^(q−1)=t` over `𝔾_m` and the deck group is
  `𝔽_qˣ`. Over `𝔽_5`, the fiber at `t=2` satisfies `z^5=2z`: arithmetic Frobenius
  multiplies by `2`, while geometric Frobenius multiplies by `3`. At `q=2` the group is
  trivial and the equation gives the identity cover, although `J_m=𝔾_m` remains nontrivial.
- For `m=2[∞]`, `a=[0]`, the equation is `y^q−y=t`, with additive deck group `𝔽_q`.
  At `q=3,t=1`, arithmetic Frobenius translates by `1`, not `−1=2`. At `q=2` this is a
  nontrivial degree-two geometrically connected cover, so the construction retains wild
  ramification in characteristic two.
- Replacing `a` by `a+b`, `b∈A`, subtracts `d b` from the Frobenius value at degree `d`.
  The geometric Lang cover can change by a constant twist; it is the full ray character,
  including its degree-one value, that is independent of this splitting.
- Over `𝔽_3`, take `m=2[∞]`, `a=[1]` and the degree-two place `t²+1`. The Lang equation
  is `y³−y=t−1`, and `Frob_9(y)−y=Tr_{𝔽_9/𝔽_3}(t−1)=−2=1`. Replacing `d·a` by `a`
  would instead give `−1=2`; the degree multiplier is essential even on `ℙ¹`.

### 4.10 Finite ray characters, constant covers and least conductors

Let `B` be any finite abelian group and `θ : C_m → B` a homomorphism. Choose `r≥1` killing
`θ(a)`, where the degree-one ray class `a` and its Picard point are identified by §4.8.
Extend §AL.3.10.4's finite rank-one character dictionary to arbitrary finite abelian `B`.
Form its `B`-torsor by pushing out the product of the supplied `Y_{m,a}` and
the constant cover `U_{𝔽_{q^r}} → U` along

```text
A × ℤ/r → B,       (x,j) ↦ θ(x) + j·θ(a).
```

This is a finite étale `B`-torsor. Its construction API is:

- A homomorphism of finite abelian groups pushes out the torsor and its Artin character.
- The generic character is the specified composition of `θ` with `C_K→C_m`.
- If `θ` factors through a smaller ray quotient, construction at the larger modulus
  agrees with restriction of the smaller-modulus cover.
- Its isomorphism class is independent of `r` and the degree splitting.

A torsor can have deck automorphisms, so no uniqueness of an unpointed isomorphism is asserted. The Artin character of this construction is `θ`
composed with `C_K → C_m`, by §4.9 and the arithmetic Frobenius degree convention.

Prove finiteRayLangCover_classifies, the arbitrary-finite-abelian-group extension:
the construction is a bijection between
`Hom(C_m,B)` and isomorphism classes of finite étale `B`-torsors on `U` whose generic
characters kill every `U_v^{m_v}`. Conversely, a torsor gives its continuous finite
Galois representation; finite Artin reciprocity and local compatibility give the map
on `C_K`, and the unit condition makes it factor through `C_m`. Equality of the generic
representations gives an isomorphism on `U`, since `U` is normal. This proves surjectivity
and injectivity, including disconnected torsors. For a surjective `θ`, the associated
connected abelian cover has exact constant field
`𝔽_{q^c}`, where `c=[B:θ(C_m^0)]`; its geometric monodromy is `θ(C_m^0)`.
Thus finiteRayLangCover_connected says connectedness is equivalent to surjectivity
of `θ`, and finiteRayLangCover_geometricallyConnected says geometric connectedness is
equivalent to `θ(C_m^0)=B`. A nonsurjective map gives `[B:im θ]` connected components.
Prove finiteRayLangCover_normGroup: if `θ` is onto and `L/K` is the constructed field
cover, `N_{L/K} C_L` is the inverse image of `ker θ` in `C_K`, and `[L:K]=|B|`.
This follows by applying the supplied finite Artin isomorphism to this actual extension.
For an open finite-index `H≤C_K`, choose `m` with `im U_m≤H` and take
`B=C_K/H`. The resulting cover realizes the arithmetic class field of `H` by the
stated Lang and constant-cover construction; uniqueness in a fixed separable closure is
the supplied class-field uniqueness. The proof uses finite reciprocity for constructed
extensions and does not assume existence in order to construct these covers.

Use §AL.3.10.4's least-conductor comparison on each character of `B`. Prove its
finite-abelian-group extension rayLangCover_conductor: the least modulus for this torsor (or for its connected
field cover when `θ` is onto) has local exponent the least `j≥0` killing `U_v^j` under
`θ`. Equivalently it is the componentwise maximum of the conductors of all characters
`χ∘θ`, `χ : B → ℚ/ℤ`. Exponent zero means unramified, and an exponent `j>0` kills
`U_v^j` but not `U_v^(j−1)`. This is the quotient conductor rayCharacterData_conductor
of §4.5 when `B=A`; a chosen `χ` instead has rayCharacterData_selectedConductor. The quotient's
wild part is computed by §§4.3–4.4 and its tame part by ClassFieldTheory. Prove
rayLangCover_modulusFactor: factorization through `C_{m′}`, `m′≤m`, is equivalent to
that conductor dividing `m′`, and to being obtained from the finite-ray construction
for `m′` with its specified ramification bound. Extension of the underlying finite étale
cover to `X − supp(m′)` detects only disappearance of ramification at removed support
points; it cannot detect a decrease between two positive exponents. The input modulus
need not be least.
The proof uses §4.9's coordinate comparison, the supplied rank-one conductor theorem
and the local norm/ramification correspondence; it
does not infer unramifiedness from Swan conductor zero, which also allows tame ramification.
(Conrad, Theorem 3.2, p. 4; Milne ADT, Appendix A, Corollaries A.8–A.9,
pp. 132–133, Lemma A.10 and Propositions A.11–A.12, pp. 134–136, for finite
Artin/norm quotients over finite constants; Kosters–Wan, Proposition 4.14,
pp. 22–23, with the correction of §4.4, for the local wild filtration.)

**Checks.**

- On `ℙ¹`, `m=0`, reduction of degree modulo `r>1` gives the connected constant cover
  `ℙ¹_{𝔽_{q^r}} → ℙ¹`. Its conductor is zero and it has `r` geometric components. The
  norm subgroup is `deg⁻¹(rℤ)`, not the whole degree-zero kernel. The trivial character
  gives the identity cover; with a larger specified group `B`, the
  zero homomorphism gives the disjoint trivial `B`-torsor.
- The cover `z^(q−1)=t` has least modulus `[0]+[∞]` when `q>2`: it is tamely ramified
  at both points, with exponent one and Swan zero. At `q=2` it is the identity cover
  and its least modulus is zero. A rule returning the input modulus fails this test.
- The cover `y^q−y=t` has least modulus `2[∞]`. Every nontrivial additive character
  reduces to a length-one Artin–Schreier character with a simple pole, of conductor two.
  Its group has order `q`, its constant degree is one, and this holds for every `q`,
  including `2`. Replacing `2[∞]` by `[∞]` would discard the cover. In particular `y^p−y=t`
  is already finite étale on `𝔸¹` for both moduli `2[∞]` and `[∞]`, but its character
  factors through only the former ray group: identical opens do not detect multiplicity.
- If `θ(C_m^0)=0` and `θ(a)` generates `B`, the torsor is connected with constant degree
  `|B|`; if `θ(C_m^0)=B`, it is geometrically connected irrespective of `θ(a)`.
  A proper image of `θ` gives a disconnected torsor even though every local conductor
  can still be correctly bounded: `B=ℤ/4`, `θ(D)=2 deg D` gives two connected components,
  each a constant quadratic cover. These test all three monodromy conditions separately.
- Changing `a` to `a+b` changes the geometric Frobenius term by `−d·θ(b)` and the
  constant term by `+d·θ(b)`. Their sum is still `θ([v])`, so the complete torsor and
  its least conductor do not depend on this auxiliary choice.

### 4.11 Hecke characters of a function field

Let `F` be as in the Conventions (written `K` in §§4.5–4.10), with the idele group `J_F`, the idele
class group `C_F = J_F/Fˣ`, the degree, the idele-class norms and the reciprocity maps of
ArithmeticGaloisDuality §R02.3.2. Let `R` be `ℂ`, a field with the discrete topology, or a finite
extension of `ℚ_ℓ` with `ℓ ≠ p`. A **Hecke character** of `F` with values in `R` is a continuous
homomorphism `χ : C_F → Rˣ` (Mathlib's `ContinuousMonoidHom`), that is, a continuous character of
`J_F` trivial on `Fˣ`. Its local component `χ_v : F_vˣ → Rˣ` is its restriction to the ideles equal
to `1` away from `v`. It is **unramified at `v`** when `χ_v` is trivial on `O_vˣ`, and then
`χ(ϖ_v) := χ_v(π_v)` does not depend on the uniformizer `π_v`. Its local conductor exponent
`c_v(χ)` is the least `j ≥ 0` with `χ_v` trivial on `U_v^j` (`U_v^0 = O_vˣ`, `U_v^j = 1 + 𝔭_v^j`);
for `R = ℂ` it is Tau Ceti's `TauCeti.ClassFieldTheory.characterConductorExp` applied to `χ_v`. Its
conductor is the effective divisor `𝔣(χ) = Σ_v c_v(χ)[v]`. A complex Hecke character is
**unitary** when `|χ| = 1`. For a finite étale `F`-algebra `F′ = ∏_i F_i`, the `F_i` finite
separable extension fields of `F`, put `C_{F′} := ∏_i C_{F_i}`: a Hecke character of `F′` is a
family of Hecke characters of the `F_i`, and its restriction to `C_F` is its composite with the
product of the idele-class maps `C_F → C_{F_i}` of the class formation of ArithmeticGaloisDuality
§R02.3.2. (Feng–Yun–Zhang, §2.1, p. 8, use complex Hecke characters of a quadratic étale `F′`
over odd `q`, and their restriction to `C_F`, in this form.) Prove heckeCharacter_structure:

- every Hecke character is unramified at all but finitely many places, each `c_v(χ)` exists, and
  `χ` factors through the ray quotient `C_m` of §4.5 exactly when `𝔣(χ) ≤ m`; in particular it is
  unramified everywhere exactly when it factors through `C_0 ≅ Pic(X)`;
- for `z ∈ Rˣ`, `x ↦ z^(deg x)` is an everywhere unramified Hecke character, and every Hecke
  character is `χ₀ · z^(deg)` with `χ₀` of finite order and `z ∈ Rˣ` (the degree-zero idele classes
  are compact and `C_F ≅ ker(deg) × ℤ`); a complex `χ` is unitary exactly when `|z| = 1`;
- `χ` has finite order exactly when it factors through a finite quotient of `C_F`. Then it factors
  through `C_{𝔣(χ)}/⟨a^r⟩` for a class `a ∈ C_{𝔣(χ)}` of degree one and `r` the order of `χ(a)`,
  so it is the selected global character of RayCharacterData (§4.5) at the modulus `𝔣(χ)`,
  whose selected-character conductor is `𝔣(χ)`, and the Artin character of a finite abelian ray
  cover of §4.10;
- for a finite separable extension `F′/F` of function fields, `χ ∘ N_{F′/F}`, with
  `N_{F′/F} : C_{F′} → C_F` the idele-class norm, is a Hecke character of `F′`, unramified above
  every place where `χ` is unramified.

**The quadratic character.** Let `E` be a quadratic étale `F`-algebra: a separable quadratic
extension field of `F`, or `F × F`; for instance the function algebra `F′` of a finite étale double
cover `X′ → X` (§7.1). For each place `v`, let `η_v = η_{E_v/F_v}` be the norm character
(ClassFieldTheory §7.2) of the quadratic étale `F_v`-algebra `E_v = E ⊗_F F_v`, and put
`η_{E/F}(x) = ∏_v η_v(x_v)` for `x ∈ J_F`, a finite product because `E/F` is unramified at all but
finitely many places and `η_v` is trivial on `O_vˣ` at those. Prove quadraticCharacter_reciprocity:
for a field `E` and every place `v`, `E ⊗_F F_v ≅ ∏_{w ∣ v} E_w` as `F_v`-algebras, `E_w` the
completions of `E` at the places above `v` (at the places of an affine model, Tau Ceti's
`IsDedekindDomain.HeightOneSpectrum.adicCompletionSemilocalEquiv`), so `E_v` is a field exactly
when one place `w` lies above `v`, and `N(E_vˣ)` is then the norm group of `E_w/F_v`.
`η_{E/F}` is continuous and trivial on `Fˣ`, a character `C_F → {±1}`, so through `{±1} ⊆ Rˣ` a
Hecke character for every `R` above of characteristic different from two. For a field `E` it is
the reciprocity map `C_F → Gal(E/F)` of ArithmeticGaloisDuality §R02.3.2 followed by
`Gal(E/F) ≅ {±1}`, so it corresponds under reciprocity to the Galois character
`G_F → Gal(E/F) ≅ {±1}`, and its kernel is
`N_{E/F}(C_E)`, of index two; for `E = F × F` it is trivial. It is unramified exactly at the places
unramified in `E`, with `η_{E/F}(ϖ_v) = 1` at a split and `−1` at an inert place; for `E = F′` from
an étale double cover it is unramified everywhere, a character of `Pic(X)`. It is the character `η`
of §7.1. *Route:* the reciprocity map is continuous, its kernel `N_{E/F}(C_E)` being open, and is
compatible with local reciprocity. An idele is the product of finitely many ideles concentrated at
single places and of an idele that is `1` at the places ramified in `E` and a unit elsewhere, which
is a norm and has trivial symbol. Read in `{±1}`, the local Artin symbol at `v` is `η_v`, by the
decomposition of `E_v` and ClassFieldTheory §7.2 for `E_w/F_v`; at a split place the
decomposition group and `η_v` are trivial. Triviality on `Fˣ` follows.

The number-field quadratic character is ClassFieldTheory §11.3, and number-field Hecke characters,
with the idelic character attached to a Dirichlet character over `ℚ`, are GlobalNumberFields
Layer 9; this section is their function-field counterpart. FunctionFieldArithmeticPartII §10.14
defines `η` for a finite flat double cover with reduced branch divisor, through the finite Artin
norm quotient: the case of this section where `E` is the function field of the cover.

*Needs:* §§0.1, 4.5 and 4.10; ArithmeticGaloisDuality §R02.3.2 (idele classes, degree, compactness
of the degree-zero classes, idele-class norms and the reciprocity maps compatible with local
reciprocity); ClassFieldTheory §7.2 (local norm characters); AlgebraicCurves §§5.7, 6.1 and 7.1–7.2
(completions, the places of `E` above a place, and the finiteness of the places ramified in a
finite separable extension); Tau Ceti
`IsDedekindDomain.HeightOneSpectrum.adicCompletionSemilocalEquiv` and
`TauCeti.ClassFieldTheory.characterConductorExp`.

**Checks.**

- For `z ∈ ℂˣ` not a root of unity, `z^(deg)` has the open kernel `ker(deg)` but infinite order:
  for a function field an open kernel does not give finite order, unlike the number-field
  equivalence of GlobalNumberFields Layer 9. It is unitary exactly when `|z| = 1`.
- For the constant extension `E = F ⊗_{𝔽_q} 𝔽_{q²}`, `E_v` is an unramified field when `deg v` is
  odd and is split when `deg v` is even, so
  `η_{E/F}(x) = ∏_{deg v odd} (−1)^(ord_v x_v) = (−1)^(deg x)`, the character `z^(deg)` at
  `z = −1`, everywhere unramified.
- For odd `q` and `E = F(√t)` over `F = 𝔽_q(t)`, ramified exactly at `t = 0` and `t = ∞`, tamely:
  `𝔣(η) = [0] + [∞]`, and at the place `t − c`, `c ∈ 𝔽_qˣ`, `η(ϖ) = 1` exactly when `c` is a square
  in `𝔽_q`. At the principal idele `t`: at `0` and at `∞`, `−t = N(√t)` is a norm, and the unit
  `−1` is a norm from the ramified extension exactly when it is a square in `𝔽_q`, so both
  components are `(−1)^((q−1)/2)`; every other component is `1`; the product is `1`.

### Examples

Over `𝔽_3((T))`: the length-one class of `[T^(−2)]` has conductor exponent `3`; the length-two class
of `[T^(−2)]` has exponent `1 + 2·3 = 7`; the length-two class of `3·[T^(−2)]`, whose coefficient
has `v = 1`, has exponent `3`.

The geometric examples on `ℙ¹` distinguish ordinary, tame, wild and constant covers.
With degree-one classes `[1]` for `[0]+[∞]` and `[0]` for `2[∞]`, the two Lang equations
are `z^(q−1)=t` and `y^q−y=t`. Their rational-fiber Frobenius actions are multiplication
by `t` and addition of `t`. A constant extension of degree `r` instead sends a degree-`d`
place to `d mod r`; it has conductor zero and has geometric monodromy zero.
For the combined modulus `[0]+2[∞]`, the unit calculation gives `J_m ≅ 𝔾_m × 𝔾_a`.
Quotients of the product of the two displayed Lang covers and a suitable constant cover
therefore realize all finite ray-character data for this modulus, including the degree value.

### Dependencies

Layers 0 and 3; LubinTateFormalModulesAndQuasiCanonicalLifts §§0.1–0.2, 1.1–1.4 and
2.1–2.5; AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1 and AL.0.6.1 (§4.5's local-coordinate
comparison); ClassFieldTheory Layers 4–8; Tau Ceti's local ramification, reciprocity, conductor and
formal-group and local-expansion declarations listed under *From Tau Ceti* (among them
`TauCeti.LocalFieldsRamification.hasseArf`,
`TauCeti.LocalFieldsRamification.map_restrictNormalHom_upperRamificationGroup`,
`TauCeti.ClassFieldTheory.unitFiltration_le_normGroup_iff_upperRamificationGroup_eq_bot`,
`TauCeti.ClassFieldTheory.artinMap`, `TauCeti.ClassFieldTheory.localNormSubgroup`,
`TauCeti.ClassFieldTheory.conductorExponent`, `TauCeti.FormalGroupHom`,
`TauCeti.Place.completionEquivLaurentSeriesOfSection`,
`TauCeti.LocalFieldsRamification.lowerRamificationGroup`,
`TauCeti.LocalFieldsRamification.herbrand`,
`TauCeti.LocalFieldsRamification.upperRamificationGroup`,
`TauCeti.ClassFieldTheory.artinMap_restrict`, `TauCeti.ClassFieldTheory.ker_artinMap_eq_iInf`,
`OpenNormalSubgroup.IsAbelianClassFieldLayer`, `TauCeti.ClassFieldTheory.localClassField_unique`,
`TauCeti.ClassFieldTheory.index_localNormSubgroup`,
`TauCeti.ClassFieldTheory.conductorExponent_le_iff`,
`TauCeti.LaurentSeries.isNonarchimedeanLocalField` and
`TauCeti.Place.completionIntegersEquivPowerSeriesOfSection`);
AlgebraicCurves Layers 3, 5 and 9; ArithmeticGaloisDuality §R02.3.2; Mathlib `FormalGroup` and
`PowerSeries`. Section 4.11 also uses AlgebraicCurves §§5.7, 6.1 and 7.1–7.2.
The geometric branch also uses AlgebraicCurves Layers 8 and 12, JacobianChallenge Layers
A–C, SchemeAndStackFoundations §1.1, §§3.3, 3.6–3.7, Tau Ceti's affine descent
(`TauCeti.DescentDatum.descended`, `TauCeti.DescentDatum.isPullback_toDescended`) and
`TauCeti.homDescentEquiv`,
ReductiveGroupsPartII RG2.0a and RG2.3.7,
RelativeJacobiansAndIntegralCurveModels §§1.3–1.5 and §1.8, and AutomorphicLFunctionsAndLocalFactors
§AL.3.10.4 *Ramified rank-one curve reciprocity*. No result of
GlobalShtukasAndFunctionFieldLanglands is an input.

## Layer 5: zeta functions and `L`-polynomials of function fields

Here `k = 𝔽_q`, `hF : IsFunctionField k F` and `IsIntegrallyClosedIn k F`. The zeta function is
defined from divisors of the function field, with no scheme and no cohomology; its comparison with
the scheme-theoretic zeta function of WeilConjectures WC.1 and with the Jacobian numerator of
DeligneWeightsAndPurity §1.6 is a theorem of this layer (5.4). The Riemann hypothesis for curves (the inverse roots of
`L` have absolute value `√q`) is imported from DeligneWeightsAndPurity §1.6 and
SchemeAndStackFoundations §5.11 *The Weil bound via surfaces*, never derived here.

### 5.1 The zeta series, its Euler product and point counts

Define `effectiveDivisorCount n := #{D : Divisor k F | D effective, deg D = n}` (finite by
`TauCeti.Divisor.finite_setOf_nonneg_degree_le`), the zeta series
`zeta F := Σ_{n ≥ 0} effectiveDivisorCount n · T^n ∈ ℤ[[T]]`, `placeCount d := #{v : deg v = d}`
(finite by AlgebraicCurves Layer 5) and `pointCount r := Σ_{d ∣ r} d · placeCount d` for `r ≥ 1`.
Prove `zeta_eulerProduct`: `zeta F = ∏_v (1 − T^(deg v))⁻¹` as formal power series (each coefficient
involves only finitely many places, so the product converges `T`-adically); `zeta_logDeriv`: for
every `r ≥ 1`,

```text
r · A_r = Σ_{i=1}^{r} N_i · A_{r−i},       A_n = effectiveDivisorCount n,  N_i = pointCount i,
```

equivalently `T·Z′/Z = Σ_{r≥1} N_r T^r`, and over `ℚ`, `log Z = Σ_{r≥1} N_r T^r / r`; and
pointCount_eq: `N_r` equals the number of places of degree one of the constant extension
`F·𝔽_{q^r}` and the number of `𝔽_{q^r}`-points of the regular projective model of `F`.

The counting definitions have the following API:

- The zero divisor is the only effective divisor of degree zero, so `A_0 = 1` and
  the constant coefficient of the zeta series is one.
- For the rational function field, `N_r = q^r + 1` for `r ≥ 1`.
- For `r,s ≥ 1`, the constant extension has `N_r(F·𝔽_{q^s}) = N_{rs}(F)`.
- For `r ≥ 1`, Möbius inversion gives `r · placeCount r = Σ_{d ∣ r} μ(r/d) N_d`.

*Proof sketch.* An effective divisor is a unique finite sum of places with multiplicities, which is
the coefficientwise expansion of the Euler product. Differentiating logarithmically gives
`Σ_v d_v T^(d_v)/(1 − T^(d_v))`, whose `r`-th coefficient is `Σ_{d∣r} d · placeCount d`. A place of
degree `d` splits in `F·𝔽_{q^r}` into `gcd(d, r)` places of degree `d / gcd(d, r)` (AlgebraicCurves
Layer 8: a constant extension is unramified and composes residue fields, `F″_{P″} = F_P·𝔽_{q^r}`),
and the degree-one ones are counted by `d ∣ r`. (Roquette, *Class field theory in
characteristic p*, equation (4), p. 22, for the Euler product; §4.3.3, pp. 25–26,
for the zeta-function setting.)

*Needs:* Tau Ceti `Divisor.finite_setOf_nonneg_degree_le`, `Place.degree`,
`Place.one_le_degree_of_isFunctionField`; AlgebraicCurves Layers 5, 8 and 12; Layer 0.1.

**Checks.**

- For `F = 𝔽_q(t)`: `A_n = (q^(n+1) − 1)/(q − 1)`, `zeta = 1/((1 − T)(1 − qT))` and
  `N_r = q^r + 1` (the monic irreducible polynomials together with `∞`).
- A place of degree two contributes first in `T²` and contributes `2` to `N_2` but nothing to
  `N_1`; counting places instead of points (`N_r = placeCount r`) breaks `zeta_logDeriv` at
  `r = 2`.
- `A_0 = 1`, and the empty divisor is the unique effective divisor of degree `0`; a definition
  counting divisor classes instead of divisors would give `h` for large degrees and fail at `𝔽_q(t)`.
- At index zero `pointCount 0 = 0`, while `A_0 = 1`; zero is not an extension-field degree.
- On `ℙ¹`, `placeCount 0 = 0`, `placeCount 1 = q+1` and
  `placeCount 2 = (q²-q)/2`. Thus `pointCount 2 = (q+1)+2·(q²-q)/2 = q²+1`, whereas
  `effectiveDivisorCount 2 = q²+q+1`. These three counts are different; confusing any two
  changes the second coefficient of the zeta series or its logarithmic derivative.

### 5.2 Effective divisors in large degree

Prove effectiveDivisorCount_eq: for every `n ≥ 0`,
`A_n = Σ_{[C] : deg C = n} (q^(ℓ(C)) − 1)/(q − 1)`, the sum over divisor classes of degree `n`,
and there are exactly `h` such classes for every `n ∈ ℤ`. Consequently, for `n > 2g − 2`
(`effectiveDivisorCount_of_large`, stated in the cleared form `(q − 1)·A_n = h·(q^(n + 1 − g) − 1)`),

```text
A_n = h · (q^(n + 1 − g) − 1)/(q − 1).
```

*Proof sketch.* Effective divisors linearly equivalent to `C` correspond to the lines in `L(C)`,
there are `(q^(ℓ(C)) − 1)/(q − 1)` of them. Translation by a degree-one divisor class
(Layer 0.2) identifies the classes of each degree with `Cl⁰(F)`. For `n > 2g − 2`,
`ℓ(C) = n + 1 − g` (AlgebraicCurves Layer 5). (Roquette, §4.3.3, p. 27, for the grouping by
classes.)

*Needs:* Layers 0.2 and 5.1; AlgebraicCurves Layers 3–5; Tau Ceti `Divisor.classNumber`,
`Divisor.finite_ker_degreeClass`.

**Checks.**

- For `𝔽_q(t)`, `h = 1`, `g = 0`: `A_n = (q^(n+1) − 1)/(q − 1)` for all `n ≥ 0`.
- For an elliptic function field (`g = 1`): `A_n = h(q^n − 1)/(q − 1)` for `n ≥ 1`, so
  `A_1 = h = N_1`, the number of rational places.
- Without Layer 0.2 the classes of degree `n` could be empty (they are, for `n` not divisible by
  the gcd of the place degrees); over a finite field this never happens.

### 5.3 Rationality, functional equation and the class number

Write `L_F=(1 − T)(1 − qT)Z_F`. Prove `zeta_rationality`: `L_F` is a
polynomial `L(T) = Σ_{j=0}^{2g} a_j T^j ∈ ℤ[T]` of degree exactly `2g` with

```text
a_0 = 1,   a_1 = N_1 − (q + 1),   a_{2g} = q^g,   a_{2g−j} = q^(g−j) a_j  (0 ≤ j ≤ g),
L(1) = h,   L(T) = q^g T^(2g) L(1/(qT)).
```

Equivalently `Z(T) = L(T)/((1 − T)(1 − qT))` and `Z(1/(qT)) = q^(1−g) T^(2−2g) Z(T)`.

*Proof sketch.* Split the sum of 5.2 at degree `2g − 2`: the classes of degree at most `2g − 2`
give a polynomial, and the classes of larger degree give two geometric series whose sum has
denominator `(1 − T)(1 − qT)`. For the functional equation, pair each class `C` with `W − C` for a
canonical class `W` (degree `2g − 2`): Riemann–Roch gives `ℓ(C) − ℓ(W − C) = deg C + 1 − g`, which
interchanges the two halves of the sum. After cancellation in this rational expression, evaluating the polynomial numerator
at `T=1` gives `h` from the geometric-series residue; no value of `Z(1)` is taken. (Roquette, §4.3.3, p. 26 (rationality, residue and
functional equation), p. 27 (the class-sum argument) and p. 28 (the numerator, its degree `2g` and
`a_1 = N_1 − (q + 1)`).)

*Needs:* Layers 0.2, 5.1 and 5.2; AlgebraicCurves Layer 4 (Riemann–Roch and the canonical class);
Tau Ceti `genus`, `Divisor.classNumber`.

**Checks.**

- For `g = 0`: `L = 1`.
- For `g = 1`: `L = 1 + (N_1 − q − 1)T + qT²` and `L(1) = N_1 = h`.
- The leading coefficient is `q^g`, not `1`; a numerator normalized to be monic would violate
  `L(0) = 1`.

### 5.4 Comparison with the scheme zeta function and the Jacobian

Prove zeta_eq_schemeZeta: `zeta F` equals the zeta function `Z(X, T)` of the regular projective
model `X` (WeilConjectures WC.1, the closed-point Euler product), and `L_F`
equals the curve numerator of WeilConjectures §1.16, *A curve numerator before root bounds*, and the
reversed characteristic polynomial `P^rev_{π_J}` of the Frobenius endomorphism of the Jacobian
(DeligneWeightsAndPurity §1.6). Consequently `N_r = q^r + 1 − Σ_{i=1}^{2g} α_i^r` with
`L(T) = ∏_i (1 − α_i T)`, `|α_i| = √q` for every complex embedding, `#J(𝔽_q) = L(1) = h`, and
`|N_r − q^r − 1| ≤ 2g q^(r/2)`.

*Proof sketch.* Closed points of `X` are places, with the same degrees (AlgebraicCurves
Layer 12), so the two Euler products agree term by term. The identification of the numerators is
then forced by equality of the power series. The root bound and the Jacobian identification are
DeligneWeightsAndPurity §1.6; this layer's divisor-theoretic rationality (5.3) and the
cohomological numerator of WeilConjectures WC.1 are compared through their actual Euler products.

*Needs:* Layers 5.1–5.3; DeligneWeightsAndPurity §1.6; WeilConjectures WC.1;
AlgebraicCurves Layer 12.

**Checks.**

- For `y² = x³ + x + 1` over `𝔽_5`: `N_1 = 9`, `L = 1 + 3T + 5T²`, inverse roots of absolute value
  `√5` (discriminant `9 − 20 < 0`), and `h = L(1) = 9`.
- For `𝔽_q(t)`, `L = 1` and `N_r = q^r + 1` exactly.
- An identification of `L` with the non-reversed characteristic polynomial would give leading
  coefficient `1` and constant term `q^g`.

### 5.5 Constant field extensions

Prove lPolynomial_constantExtension: for `r ≥ 1`,
`L_{F·𝔽_{q^r}}(T^r) = ∏_{ζ^r = 1} L_F(ζT)`, equivalently the inverse roots of `L_{F·𝔽_{q^r}}` are
the `α_i^r`; and zeta_constantExtension: `Z_{F·𝔽_{q^r}}(T^r) = ∏_{ζ^r=1} Z_F(ζT)`.

*Proof sketch.* Compare Euler factors: a place of degree `d` splits into `gcd(d, r)` places of
degree `d/gcd(d, r)` in `F·𝔽_{q^r}` (from the unramifiedness of constant extensions and the
composition of residue fields in AlgebraicCurves Layer 8), and
`∏_{ζ^r = 1}(1 − (ζT)^d) = (1 − T^(dr/e))^e` with `e = gcd(d, r)`. (Roquette, equation (4), p. 22, for the Euler product;
AlgebraicCurves Layer 8 for the constant-extension splitting law.)

*Needs:* Layers 5.1 and 5.3; AlgebraicCurves Layer 8.

**Checks.**

- For `y² = x³ + x + 1` over `𝔽_{25}`: `N_2 = 27` and `L = 1 + T + 25T²` (since `α + β = −3`,
  `αβ = 5` give `α² + β² = −1`).
- For `r = 1` both identities are tautologies. For `𝔽_q(t)` both sides of the numerator
  identity are `1`; the zeta identity instead gives `1/((1 − T^r)(1 − q^r T^r))`.
- Substituting `T` instead of `T^r` on the left gives a polynomial of the wrong degree `2g` versus
  `2gr`.

### 5.6 Recovering the `L`-polynomial from `g` point counts

Define `IsLPolynomialData q g N P` for `P ∈ ℤ[T]` and `N : ℕ → ℤ`: `P(0) = 1`, `deg P ≤ 2g`,
`a_{2g−j} = q^(g−j) a_j` for `0 ≤ j ≤ g`, and the Newton identities
`r · a_r = Σ_{i=1}^{r} (N_i − q^i − 1) a_{r−i}` for `1 ≤ r ≤ g`. Prove
`isLPolynomialData_iff_eq_lPolynomial`: for `F` with finite exact constants over `k`, with
`P = L_F` given by `Z_F · (1 − T)(1 − qT) = P` (§5.3), a polynomial `P′ ∈ ℤ[T]` satisfies
`IsLPolynomialData q g N P′` with `q = #k`, `g` the genus and `N = pointCount` exactly when
`P′ = L_F`. Its reverse direction is lPolynomial_isLPolynomialData, that `L_F` satisfies the
data. Its forward direction follows from the algebraic uniqueness lemma
IsLPolynomialData.unique: for all `q, g` and `N`, two polynomials satisfying the data for the
same `q, g, N_1, …, N_g` are equal. Hence the counts `N_1, …, N_g` determine `L_F`, `h` and
every `N_r`.
The polynomial-data API is:

- Only the values `N_1,…,N_g` affect the predicate; changing the other entries preserves it.
- The normalization and symmetry give the coefficient `a_{2g}=q^g`; when `q>0` the degree is
  exactly `2g`, including degree zero at `g=0`.
- The Newton identities determine the first `g` coefficients over `ℤ`, and reciprocal symmetry
  determines the rest, as expressed by the uniqueness lemma IsLPolynomialData.unique.

*Proof sketch.* The Newton identities are the first `g` coefficients of `T·L′/L = Σ (N_r − q^r − 1)T^r`
(5.1 divided by the denominator), and they determine `a_1, …, a_g` recursively because the
coefficient of `a_r` is `r`, nonzero in `ℤ`; the functional equation (5.3) gives the remaining
coefficients. WeilConjectures §5.20 states the general recurrence for a factor of known degree from
its first `b` moments; the functional equation halves the number needed. (Roquette, §4.3.3, p. 28,
for `a_1 = N_1 − (q + 1)`.)

*Needs:* Layers 5.1 and 5.3; WeilConjectures §5.20 *Recurrences and Newton recovery*.

**Checks.**

- `g = 0`: no count is needed and `P = 1`.
- The total polynomial predicate also permits `q=0,1`: with `g=1,N_1=9`, its polynomials
  are `1+8T` and `1+7T+T²`, respectively. These are not finite-field zeta data.
- `q = 5`, `g = 1`, `N_1 = 9`: the unique solution is `1 + 3T + 5T²`.
- For `y² = x³ + x + 1` over `𝔽_5` (`N_1 = 9`, `L_F = 1 + 3T + 5T²`, §5.4) the equivalence
  accepts `1 + 3T + 5T²`, rejects `1 + 2T + 5T²` because `a_1 = 9 − 5 − 1 = 3 ≠ 2`, and rejects
  `1 + 3T + T²` because the symmetry requires `a_2 = 5·a_0 = 5`.
- Pairing `N_1 = 8` with `1 + 3T + 5T²` fails the predicate. Pairing it with
  `1 + 2T + 5T²` passes, but this is not the polynomial of the displayed curve.
  The counts must be proved to equal the point counts of the specified curve.

### 5.7 `L`-functions of local systems with finite coefficients

For a perfect complex `C` over a commutative ring `A` and a derived endomorphism `u`,
define its **characteristic series** in `1 + T A[[T]]` as the scalar by which `1−Tu`
acts on the supplied determinant line of `C ⊗_A^L A[[T]]`. A strictly perfect
representative gives the invertible chain map `1−Tu`, with inverse `Σ_{j≥0} T^j u^j`.
Its API is:

- The series is independent of the strictly perfect representative and chain lift.
- It commutes with arbitrary ring base change.
- A shift by one inverts the series.
- When cohomology is finite projective it equals
  `∏_i det(1−Tu | H^i C)^((−1)^i)`.

This characteristic-series bridge uses PadicMeasuresIwasawaAlgebras §5.1's determinant
functor and its canonical quasi-isomorphism, acyclic and base-change identifications;
no new determinant-line construction is made.
(Stacks, Tag 03UZ, Theorem 64.20.1, whose determinant is taken on the perfect complex
`RΓ_c`, perfect by Tag 03V3, Theorem 64.20.4.)

**Checks for the characteristic series.**

- A rank-one module in degree zero with `u=a` gives `1−aT`; shifting it by one
  gives `(1−aT)⁻¹`, distinguishing the cohomological sign.
- The contractible complex `[A →^1 A]` with the identity has series
  `(1−T)/(1−T) = 1`, independently of the two chosen bases.
- Over `A = ℤ/4`, `[A →^2 A]` with the identity again gives `1`; its two
  cohomology modules are `ℤ/2`, and neither has a projective determinant over `A`.

Let `Λ` be a finite field of characteristic `ℓ ≠ p` (or a finite commutative ring of order prime to `p`,
with the additional hypothesis that the sheaf `j_*ρ` below is flat over `Λ`) and `ρ` a
continuous representation of `Gal(F^sep/F)` on a finite free `Λ`-module `V`, unramified outside a
finite set of places. Define
`L(X, ρ, T) := ∏_v P_v(ρ,T^(d_v))⁻¹ ∈ Λ[[T]]ˣ`, where
`P_v(ρ,X) := det(1 − X Fr_v | V^{I_v})` uses geometric Frobenius on the
inertia invariants. Flatness of `j_*ρ` makes these finite stalks projective, so this determinant
is defined over `Λ`. Over a field it agrees with ArithmeticGaloisRepresentations §2.5's
`GaloisRep.localEulerFactor`; the finite-ring extension is a target here. Its API is:

- Over a field it agrees with that local Euler factor.
- At an unramified place it is the determinant on the whole representation module.
- It is independent of the Frobenius lift.
- Its constant coefficient is `1`.

Prove lFunction_cohomological: with `j : U → X` the inclusion of the unramified open,

```text
L(X, ρ, T) = det(1 − T·Fr | RΓ(X_{k̄}, j_*ρ))⁻¹     in Λ[[T]],
```

where the determinant is the characteristic series of the perfect cohomology complex. If all cohomology modules are
projective (in particular over a field), lFunction_cohomological_projective expresses it as
`∏_{i=0}^{2} det(1 − T·Fr | H^i(X_{k̄}, j_*ρ))^((−1)^(i+1))`. For general finite rings the
individual cohomology modules need not be projective, and this latter expression is not used.
The Euler product over the closed points of `U` alone uses `RΓ_c(U_{k̄}, ρ)`. No lift of `ρ` to
characteristic zero is assumed or used.

*Proof sketch.* The stalk of `j_*ρ` at a point outside `U` is `V^{I_v}` with its Frobenius, so
`L(X, ρ, T)` is the `L`-function of the constructible sheaf `j_*ρ`, and the identity is the
finite-coefficient cohomological interpretation of `L`-functions: for a scheme of finite type
over `𝔽_q`, a finite ring `Λ` of order prime to `p` and a constructible flat `Λ`-sheaf `𝓕`,
`L(X, 𝓕, T) = det(1 − Fr·T | RΓ_c(X_{k̄}, 𝓕))⁻¹` (Stacks Project, Tag 03UZ, Theorem 64.20.1;
Stacks omits its proof and refers for it to SGA 4½ in Remark 64.20.3, Tag 03V1; there it is
*Fonctions L modulo ℓⁿ et modulo p*, Théorème 2.2). For a proper
curve `RΓ_c = RΓ`. In characteristic `ℓ`, equality of traces for all powers of Frobenius does not by itself determine the
determinant, because a logarithmic derivative divides by integers; the determinant identity is
proved directly over `Λ[[T]]` as in loc. cit. (Abdurrahman–Venkatesh, *Symplectic L-functions and
symplectic Reidemeister torsion*, §3.2, p. 27: (3.1) for the definition of `L(X, ρ, t)` over a
coefficient field, (3.2) for its cohomological form for everywhere-unramified `ρ`. The ramified,
finite-ring identity rests on Stacks Tag 03UZ and its SGA 4½ proof.)

*Needs:* ArithmeticGaloisRepresentations §2.5; EtaleCohomologyFoundations §§F.2.5, F.3 and F.10.2–F.10.3 (compact supports, finiteness, Frobenius and
perfect-complex traces and finite-projective determinant comparisons);
PadicMeasuresIwasawaAlgebras §5.1 (`detLine`, `detLine_quasiIso`, `detLine_shortExact`,
`detLine_baseChange`, `detLine_shift`, `detLine_acyclic`); the characteristic-series
bridge above; Layer 5.1.

**Checks.**

- The constant rank-one sheaf `Λ` on `ℙ¹` gives `L = 1/((1 − T)(1 − qT))` in `Λ[[T]]`.
- Over a coefficient field, at a place where `ρ` restricted to inertia is a nontrivial tame character of rank one, the local
  factor is `1` (no inertia invariants), and the invariants are computed as a kernel; averaging
  over inertia is invalid when `ℓ` divides the order of the inertia image.
- Over `Λ=𝔽₃×𝔽₃`, the tame quadratic cover `y²=t` of `𝔽₅(t)` acting on `V=Λ`
  by `(-1,1)` has `V^{I_0}=0×𝔽₃`. This is a projective summand, and Frobenius
  acts as the identity on it, so `P_0(T)=(1,1−T)` and the Euler factor is
  `(1,(1−T)⁻¹)`, rather than `1`. Nontriviality over a ring does not force zero invariants.
- In characteristic `ℓ`, the identity of an `ℓ`-dimensional space has every power trace equal to
  `0` while `det(1 − T·id) = (1 − T)^ℓ = 1 − T^ℓ ≠ 1`; equality of all power traces does not imply
  equality of determinants.
- For `Λ = ℤ/4`, the perfect complex `[Λ →^{2} Λ]` in degrees `0,1` has both cohomology
  modules isomorphic to `ℤ/2`, which is not projective over `Λ`. For the identity chain map
  its complex determinant is `(1 − T)/(1 − T) = 1`; determinants on its two cohomology modules
  are not available. This tests the distinction even when the coefficient ring is finite.
- At an unramified rank-one stalk with Frobenius `a ∈ Λˣ`,
  `P_v=1−aT`; at a zero stalk it is `1`. In either case the constant
  coefficient is a unit, which justifies inversion in the Euler product.

### 5.7a Hecke `L`-functions of a function field

For a Hecke character `χ : C_F → Rˣ` (§4.11) and a finite set `S` of places containing every place
where `χ` is ramified, define the partial Hecke `L`-series

```text
L_S(χ, T) := ∏_{v ∉ S} (1 − χ(ϖ_v) T^(d_v))⁻¹   ∈ R[[T]],
```

a `T`-adically convergent product because there are finitely many places of each degree
(AlgebraicCurves Layer 5), and the Hecke `L`-series `L(χ, T) := L_{S(χ)}(χ, T)` for the set `S(χ)`
of places where `χ` is ramified, whose local factor at a ramified place is `1`. For `R = ℂ` and
`T = q^(−s)` these are the Hecke `L`-functions `L_S(χ, s)` and `L(χ, s)`. Prove heckeLSeries_basic:

- `L_S(χ, T) = Σ_D χ(D) T^(deg D)`, the sum over the effective divisors `D` with support outside
  `S`, where `χ(D) = ∏_v χ(ϖ_v)^(D_v)`;
- for `S ⊆ S′`, `L_{S′}(χ, T) = L_S(χ, T) · ∏_{v ∈ S′ ∖ S} (1 − χ(ϖ_v) T^(d_v))`;
- `L_∅(1, T)` is the zeta series `zeta F` of §5.1, and `L_S(χ · z^(deg), T) = L_S(χ, zT)` for
  `z ∈ Rˣ`;
- **Dirichlet characters of `𝔽_q[t]`.** Let `F = 𝔽_q(t)`, `A = 𝔽_q[t]`, `g ∈ A` nonzero and `χ` a
  character of `(A/g)ˣ`, extended by `0` to the residues not prime to `g`. Let `χ̃` be the Hecke
  character that is trivial on `Fˣ` and, on the open subgroup `W = F_∞ˣ × ∏_{v ≠ ∞} O_vˣ`, is
  `x ↦ χ_∞(x_∞) · χ((x_v)_{v ∣ g} mod g)⁻¹`. Here `χ_∞` is trivial on `t` and on `1 + 𝔭_∞` and
  agrees with `χ` on `𝔽_qˣ`, and `(x_v)_{v ∣ g} mod g` is the image in
  `∏_{v ∣ g} (O_v/𝔭_v^(ord_v g))ˣ = (A/g)ˣ`. It is well defined because `J_F = Fˣ · W` (`A` is a
  principal ideal domain) and `Fˣ ∩ W = 𝔽_qˣ`, on which the two factors cancel. Then
  `χ̃(ϖ_P) = χ(P)` for every monic irreducible `P ∤ g`, and for `S = {∞} ∪ {v ∣ g}`,
  `L_S(χ̃, T) = Σ_{f ∈ A monic, (f, g) = 1} χ(f) T^(deg f)`, the Dirichlet `L`-series of `χ` in
  `T = q^(−s)`.

The number-field Hecke `L`-functions are LFunctions §6.5 (algebraic characters presented at a
modulus) and AnalyticNumberTheoryPartI §2.3a (unitary characters, with completed functions); this
section is the function-field case. The Euler product `L_n(s)` of §7.6 is
`∏_{i=1}^{n} L_∅(η^i, q^(−i−2s))` for the everywhere unramified quadratic character `η` of the
double cover (Feng–Yun–Zhang, §2.6, p. 13, where `L_n(s) = ∏_{i=1}^{n} L(i + 2s, η^i)`).

*Needs:* §§4.11 and 5.1; AlgebraicCurves Layers 1 and 5 (the places of `𝔽_q(t)` and the finiteness
of the places of each degree).

**Checks.**

- For `F = 𝔽_q(t)` and the trivial character modulo `g = 1`, `S = {∞}` and
  `L_S(χ̃, T) = Σ_{f monic} T^(deg f) = Σ_n q^n T^n = 1/(1 − qT)`, which is `zeta F · (1 − T)`
  (§5.1, Checks): the factor of the degree-one place `∞` is removed.
- For nontrivial `χ` modulo `g`, `L_S(χ̃, T)` is a polynomial of degree at most `deg g − 1`: for
  `n ≥ deg g`, `f ↦ f mod g` maps the monic polynomials of degree `n` onto `A/g` with fibres of size
  `q^(n − deg g)`, and `Σ_{a ∈ (A/g)ˣ} χ(a) = 0`. For `q = 3`, `g = t` and `χ` the quadratic
  character of `(A/t)ˣ = 𝔽₃ˣ`, the monic `f` of degree one prime to `t` are `t + 1` and `t + 2`,
  with `χ(1) + χ(2) = 0`, and `L_S(χ̃, T) = 1`.
- For the constant quadratic extension, `η = (−1)^(deg)` (§4.11, Checks), so
  `L_∅(η, T) = zeta F(−T)` and `zeta F(T) · zeta F(−T)` is §5.5's identity at `r = 2`: a place of
  odd degree `d` is inert and contributes `(1 + T^d)⁻¹`, the quotient of the factor
  `(1 − T^(2d))⁻¹` of the place above it by `(1 − T^d)⁻¹`.

### 5.8 Quantitative Chebotarev in each degree

Let `M/F` be a finite Galois extension of function fields over `k`, with exact constants
`k_M = 𝔽_{q^h}` (Mathlib's `algebraicClosure k M`), `G = Gal(M/F)`, geometric subgroup
`N = Gal(M/Fk_M)` (the elements fixing `k_M` pointwise), and a conjugacy class `C ⊆ G`. The
number `π_C(r)` of places of `F` of degree `r ≥ 1`, unramified in `M`, whose arithmetic
Frobenius lies in `C` is ArithmeticGaloisRepresentations §5.13's `π_B(r)` for the cover attached
to `M/F` over its unramified locus `U` (the normalization of `U` in `M`, with `H = G`, `a = h`,
`H_geom = N` and `B = C`); that section also proves that it vanishes unless the image of `C` in
`Gal(k_M/k)` is `Frob_q^r`, and gives its asymptotic. To state the explicit estimate on the
pinned place carriers, define:

- `IsArithFrobAtPlace σ P`, for `σ ∈ G` and a place `P` of `M` over the place `v` of `F`
  (`TauCeti.Place.restrict`): `σ` lies in the decomposition group of `P` and is an arithmetic
  Frobenius at the maximal ideal of its valuation ring in the sense of Mathlib's
  `IsArithFrobAt`, that is `σ x ≡ x^(q_v)` modulo `𝔪_P` for every `x ∈ O_P`, with
  `q_v = #κ(v)`;
- `frobeniusPlaceCount k C r`: the number of places `v` of `F` of degree `r` such that every
  place `P` of `M` above `v` has ramification index one (`TauCeti.Place.ramificationIdx`) and
  satisfies `IsArithFrobAtPlace σ P` for some `σ ∈ C`.

Their API, each item the form on the pinned carriers of a §5.13 statement:

- Through `TauCeti.Place.residueAut_residue`, `IsArithFrobAtPlace σ P` says that
  `TauCeti.Place.residueAut` sends `σ` to `x ↦ x^(q_v)` on `κ(P)`. That automorphism lies in
  the image, which is all of `Aut(κ(P)/κ(v))` (`TauCeti.Place.residueAut_surjective`), and the
  kernel is the inertia group (`TauCeti.Place.ker_residueAut`). So at an unramified `P` exactly
  one `σ` satisfies it, while at a ramified `P` the solutions form a coset of the inertia group,
  which is why the count requires ramification index one at every place above `v`.
- For `τ ∈ G`, `σ` satisfies it at `P` exactly when `τστ⁻¹` does at `τ(P)`; since the places
  above `v` form one `G`-orbit, for a conjugacy class `C` the condition depends only on `v`.
- `frobeniusPlaceCount k C r = π_B(r)` for the cover above, by §5.13's agreement of its
  decomposition and inertia groups in finite Galois quotients with the valuation-theoretic
  ones; its finiteness and its vanishing in incompatible degrees are therefore §5.13's.

Prove `degree_sensitive_chebotarev`: for finite `k`, `F` with exact constants
(`IsIntegrallyClosedIn k F`), `M/F` finite Galois with `M` a function field over `k`, `r ≥ 1`,
and `C` compatible in degree `r` (every element of `C` acts on `k_M` by `x ↦ x^(q^r)`),

```text
|r · π_C(r) − (|C|/|N|)(q^r+1)|
  ≤ (2g_M + r(1+2g_X))q^(r/2) + r + R,       π_C(r) = frobeniusPlaceCount k C r.
```

Here `g_M` is the genus over the exact constants of `M`, `g_X` is the genus of `F/k`,
`R` is the sum of the degrees of the ramified places of `F`, and the inequality is in `ℝ`.
Both `|N|` and `q` are positive, with `q > 1`. The factor `|C|/|N|`, rather than `|C|/|G|`,
is essential when constants enlarge. The explicit error tends to zero after division by `q^r`,
giving the same limiting main coefficient as ArithmeticGaloisRepresentations §5.13,
*Chebotarev for function fields*, on each compatible constant-field progression.
The additional target here is this numerical bound; the asymptotic theorem and the
Haar-null consequence of DeligneWeightsAndPurity §3.7 retain their supplier proofs.

For the proof, use Kosters, *A short proof of a Chebotarev density theorem for function fields*,
Theorem 1.1 and Corollary 1.2, p. 2, with Lemmas 1.3–1.4 and proofs, pp. 3–5. The corollary's
sum is over rational places, as its proof shows; the printed all-place subscript is not the
intended statement. Its per-element estimate gives the following degree-`r` deduction.
Extend the constants of `F` to `k_r = 𝔽_{q^r}` and choose a field component `Mk_r`.
With `d = gcd(h,r)`, its group over `Fk_r` is the preimage of
`Gal(k_M/𝔽_{q^d})` in `G`. Its geometric subgroup is still `N`. Every element of a compatible
`C` belongs to the arithmetic-Frobenius coset for `k_r`. Sum the per-element weighted estimate
over `C`, allowing `C` to split into conjugacy classes of this smaller group. The resulting
weighted rational-point count `W_C(r)` satisfies
`|W_C(r) − (|C|/|N|)(q^r+1)| ≤ 2g_M q^(r/2)`, since `|C| ≤ |N|`.
For an unramified place of degree `e | r`, its `e` rational points after base change contribute
according to `Frob_v^(r/e) ∈ C`. The degree-`r` contribution is precisely
`r · π_C(r)`; all smaller degrees are at most `r/2`.
Their total contribution is at most
`Σ_{e | r, e < r} #X(𝔽_{q^e}) ≤ r((1+2g_X)q^(r/2)+1)` by the curve Weil bound.
Ramified contributions are nonnegative and at most `R`. The triangle inequality gives the
displayed estimate. This deduction does not identify all rational points after base change
with places of degree exactly `r`.

*Needs:* AlgebraicCurves Layers 6 and 8 (Galois places, constant-field components and genus);
§5.1; DeligneWeightsAndPurity §1.6 (the curve Weil bound); ArithmeticGaloisRepresentations
§5.13, *Chebotarev for function fields* (the count `π_B`, its constant-field vanishing, and
comparison with its asymptotic); Tau Ceti `Place.restrict`, `Place.ramificationIdx`,
`Place.residueAut`, `Place.residueAut_residue`, `Place.residueAut_surjective`,
`Place.ker_residueAut`, `genus`; Mathlib `IsArithFrobAt`,
`ValuationSubring.decompositionSubgroup`, `algebraicClosure`; finite-group conjugacy.

**Checks.**

- For a pure constant extension of degree `h`, `N = 1` and the only possible degree-`r`
  Frobenius is `Frob_q^r`; using `1/|G|` would give the wrong main term by a factor of `h`.
  In a quadratic constant extension `C = {1}` is compatible only in even degrees: in odd
  degrees `1` does not act on `𝔽_{q²}` by `x ↦ x^(q^r)`, and §5.13's count is zero there.
- For `M = F = 𝔽_q(t)` and `r = 1`, the count is `q+1`, `R = g_M = g_X = 0`, and the
  main term agrees exactly. For `r = 2`, `2 · π_C(2) = q²−q`;
  the difference from `q²+1` is the `q+1` degree-one points, which must be subtracted. The
  left side is then `q+1` and the right side `(0 + 2·1)q + 2 + 0 = 2q+2`.
- For a geometric extension (`h = 1`), the main coefficient becomes `|C|/|G|`.
  For `r = 1` there are no smaller-degree contributions, and the sharper intermediate
  error is `2g_M√q + R`; ramified rational points cannot be counted as unramified ones.
- Arithmetic, not geometric, Frobenius: for the cubic constant extension `M = F·𝔽_{q³}` of
  `F = 𝔽_q(t)`, let `σ₁` act on `𝔽_{q³}` by `x ↦ x^q` and take `C = {σ₁}`, `r = 1`. Each of the
  `q+1` places of degree one is inert, and `σ₁` acts on its residue field `𝔽_{q³}` by
  `x ↦ x^q`, so `π_C(1) = q+1` and the left side is `0`. Under the geometric
  convention (`x ↦ x^(q⁻¹)`, that is `σ₁⁻¹`) the count would be `0` while `C` stays compatible,
  and the left side `q+1` would exceed the right side `√q + 1`.
- Ramified places are excluded, not assigned a Frobenius: for odd `q` and `M = F(√t)` over
  `F = 𝔽_q(t)`, both `1` and the nontrivial `σ` are arithmetic Frobenius elements at the totally
  ramified places over `t = 0` and `t = ∞` (the inertia group is all of `G` and the residue
  fields are `𝔽_q`). The count gives `(q−1)/2` for each of `C = {1}` and `C = {σ}`, from the
  squares and non-squares `a ∈ 𝔽_qˣ`; for `C = {1}` the left side is
  `|(q−1)/2 − (q+1)/2| = 1` and the right side is `√q + 1 + 2`, with `R = 2`.

### Examples

For `F = 𝔽_q(t)`: `Z = 1/((1 − T)(1 − qT))`, `L = 1`, `h = 1`, `N_r = q^r + 1`. For the elliptic
function field `y² = x³ + x + 1` over `𝔽_5` (discriminant `−16·31 ≢ 0` mod `5`): the affine fibres over
`x = 0, 1, 2, 3, 4` have `2, 0, 2, 2, 2` points, so `N_1 = 9`, `L = 1 + 3T + 5T²`, `h = 9`.

### Dependencies

Layers 0.1–0.2; AlgebraicCurves Layers 2, 3, 4, 5, 6, 8 and 12; DeligneWeightsAndPurity §§1.6 and 1.9; WeilConjectures WC.1 and §5.20; ArithmeticGaloisRepresentations §§2.5 and 5.13;
EtaleCohomologyFoundations §§F.2.5, F.3 and
F.10.2–F.10.3; PadicMeasuresIwasawaAlgebras §5.1; Tau Ceti
`Divisor.finite_setOf_nonneg_degree_le`, `Place.degree`,
`Place.one_le_degree_of_isFunctionField`, `Divisor.classNumber`, `Divisor.finite_ker_degreeClass`,
`genus`, `Place.restrict`, `Place.ramificationIdx`, `Place.residueAut`,
`Place.residueAut_residue`, `Place.residueAut_surjective` and `Place.ker_residueAut`; Mathlib
`IsArithFrobAt`, `ValuationSubring.decompositionSubgroup` and `algebraicClosure`. Section 5.7a also
uses §4.11 and AlgebraicCurves Layer 1.

## Layer 6: automorphic functions over function fields

`K = k(X)` with `k = 𝔽_q`, `𝔸 = 𝔸_K` the completed adeles of AutomorphicLFunctionsAndLocalFactors
§AL.0.6.1. This layer supplies arithmetic automorphic functions, constant terms and cuspidal finiteness
for arbitrary connected reductive groups over `K` and coefficient rings in which `p` is invertible,
as the work of V. Lafforgue and Böckle–Harris–Khare–Thorne requires. The complex `GLₙ` specialization
is compared with AutomorphicLFunctionsAndLocalFactors' supplied function spaces
in §AL.R.3 *Restricted tensor realizations* and with
AutomorphicSpectralTheory's function-field branch.

### 6.1 Adelic points of affine groups over a function field

For a finitely generated commutative Hopf algebra `H` over `K` (an affine group scheme `G` of
finite type), define `G(𝔸) := WithConv (H →ₐ[K] 𝔸)`, a group by `AlgHom.convGroupOfSemiring`,
with the point topology `TauCeti.PointTopology.instTopologicalSpaceWithConv`, for which it is a
topological group (`TauCeti.PointTopology.isTopologicalGroup`); ReductiveGroupsPartII RG2.0 plans
this topology under these names. Since `𝔸` is a locally compact Hausdorff topological ring
(§AL.0.6.1), `G(𝔸)` is locally compact (`TauCeti.PointTopology.instLocallyCompactSpaceWithConv`),
and a morphism of Hopf algebras induces a continuous homomorphism of adelic points
(`BialgHom.continuous_mapDomain`); these are the pinned statements at `R = 𝔸` and are not
targets here. The additional function-field target adelicPoints_restrictedProduct compares these
points with the restricted product over the completed global places:
for a finite nonempty set `S` of places and a flat affine group scheme model `𝒢` of finite type over the `S`-integers
`O_S`, the natural map

```text
G(𝔸)  →  ∏′_{v} ( G(K_v), 𝒢(O_v) )
```

to the restricted product (Mathlib `RestrictedProduct`, with `G(K_v)` for `v ∈ S`) is a
homeomorphism of topological groups, independent of `(S, 𝒢)` up to enlarging `S`. Prove
adelicPoints_diagonal_discrete: `G(K) → G(𝔸)` is a closed embedding onto a discrete subgroup, and
adelicPoints_finite_stabilizer: for `U ⊆ G(𝔸)` compact open and `g ∈ G(𝔸)`, `g G(K) g⁻¹ ∩ U` is
finite. The adelic-point API is:

- For the tensor-product Hopf algebra of `G₁ × G₂`, the homeomorphism
  `TauCeti.PointTopology.tensorProductHomeomorph` is a group isomorphism
  `(G₁ × G₂)(𝔸) ≅ G₁(𝔸) × G₂(𝔸)`, so the construction commutes with products of groups.
- For `G=𝔾_m` it is ArithmeticGaloisDuality §R02.3.2's idele group, with the topology
  controlling both a unit and its inverse.
- For `G=𝔾_a` it is the additive group `𝔸`.

*Proof sketch.* Use the embedding-independent point topology
`TauCeti.PointTopology.instTopologicalSpaceWithConv` (ReductiveGroupsPartII RG2.0);
continuity and openness of the restricted-product comparison maps follow from writing
`𝔸` as the direct limit of the open subrings `∏_{v∈S} K_v × ∏_{v∉S} O_v`. Discreteness of `G(K)`
follows from the discreteness of `K` in `𝔸` (§AL.0.6.1). This is the function-field counterpart of
AdelicAlgebraicGroups Layer 1, which is written for number fields only. (Conrad, *Weil and Grothendieck approaches to
adelic points*, Proposition 2.1, p. 2; Example 2.3, p. 3; Theorem 3.6, p. 6, all for an arbitrary
global field; Böckle–Harris–Khare–Thorne, *Ĝ-local systems on smooth projective curves are
potentially automorphic*, Proposition 8.1, p. 34, stated for `G` split semisimple over `𝔽_q`;
its proof uses only that `G` is affine.)

*Needs:* AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 *Curve additive analysis*; Tau Ceti
`AlgHom.convGroupOfSemiring`, `ReductiveAffineGroupSchemeCat`,
`TauCeti.PointTopology.instTopologicalSpaceWithConv`, `TauCeti.PointTopology.isTopologicalGroup`,
`TauCeti.PointTopology.instLocallyCompactSpaceWithConv`, `BialgHom.continuous_mapDomain` and
`TauCeti.PointTopology.tensorProductHomeomorph`; ReductiveGroupsPartII RG2.0;
Mathlib `RestrictedProduct`, `RestrictedProduct.unitsEquiv`.

**Checks.**

- `𝔾_m(𝔸)` is the idele group with its own topology: the subspace topology from `𝔸` would make
  inversion discontinuous (a sequence of ideles converging to `1` in `𝔸` can have inverses that
  diverge).
- For `G = 𝔾_m`, `Kˣ` is discrete in the ideles but the quotient `C_K` is not compact (it surjects
  onto `ℤ` by degree), whereas for `G = 𝔾_a` the quotient `𝔸/K` is compact: discreteness of `G(K)`
  does not imply cocompactness.
- For `G = GL₁` and `U = ∏_v O_vˣ`, `g G(K) g⁻¹ ∩ U = 𝔽_qˣ` is finite of order `q − 1`.

### 6.2 Automorphic function modules

Let `G` be a connected reductive group over `K`, `U ⊆ G(𝔸)` a compact open subgroup, `Ξ ⊆ Z(𝔸)` a
discrete subgroup of the centre for which `Z(K)∖Z(𝔸)/((Z(𝔸) ∩ U)Ξ)` is finite (for
`G = GL_n`, the subgroup generated by the scalar of a degree-one idele, which exists by Layer 0.2),
and `R` a commutative ring. Define `𝒜(G,U,Ξ;R)`, the `R`-module of functions
`G(K)∖G(𝔸)/U → R` invariant under `Ξ`, and, for a character `χ : Z(K)∖Z(𝔸) → Rˣ` trivial on
`Z(𝔸) ∩ U` and on `Ξ`, the submodule of `χ`-equivariant functions, `f(zg)=χ(z)f(g)`.
The automorphic-function API is:

- Evaluation at a double-coset representative is `R`-linear.
- For `U′⊆U`, pullback from level `U` to level `U′` is injective.
- Finite double-coset sums define convolution by the algebra `H(G(𝔸),U)` of compactly
  supported `R`-valued `U`-bi-invariant functions.
- An `R`-algebra map `R→S` induces `𝒜(G,U,Ξ;R)⊗_R S → 𝒜(G,U,Ξ;S)`, an isomorphism
  on finitely supported functions.
- For `G=𝔾_m` these are functions on `C_K/(U·Ξ)`, with the supplied idele class group.

For `G = GL_n`, `R = ℂ` and a fixed unitary central character, prove the comparison
with the smooth central-character automorphic function space and its constant terms in
AutomorphicLFunctionsAndLocalFactors §AL.R.3 *Restricted tensor realizations*. Restriction to level `U` and `Ξ` identifies the two spaces, their quotient
measures, Hecke actions and cusp subspaces. This comparison is the input to §6.7's use of
§AL.3.4.1 Fourier reconstruction; the supplied complex theory has no dependence on Layer 6.

*Proof sketch.* These are definitions over Layer 6.1; the Hecke action is well defined because
`UgU` is a finite union of `U`-cosets. (Yu, *Comptage des systèmes locaux ℓ-adiques sur une courbe*,
§§2.2–2.3, pp. 8–12; Harder, *Chevalley groups over function fields and automorphic forms*, §1.1,
pp. 252–253; Böckle–Harris–Khare–Thorne, §8.1, p. 34, for `G` split semisimple over `𝔽_q`.)

*Needs:* Layer 6.1; Layer 0.2; ArithmeticGaloisDuality §R02.3.2;
AutomorphicLFunctionsAndLocalFactors §AL.R.3 *Restricted tensor realizations*, for the complex
`GL_n` comparison.

**Checks.**

- For `GL₁` with `U = ∏_v O_vˣ` and no central quotient, the double-coset set is `Pic(X)`, which
  surjects onto `ℤ` by degree and is infinite.
- For `K = 𝔽_q(t)`, `U = ∏_v O_vˣ` and `Ξ` generated by an idele of degree `r > 0`, there are exactly
  `r` double cosets for `GL₁`.
- For `G = GL₁`, `K = 𝔽_q(t)`, maximal integral level and `Ξ` generated by a
  degree-two idele, the quotient is `ℤ/2`. The admissible character `χ(d) = (−1)^d`
  forces values `(a,−a)`. Over `ℚ` no nonzero constant function is equivariant;
  over `ℤ/4` the constant function `(2,2)` is equivariant.

### 6.3 Constant terms and the cusp module

For a proper parabolic `K`-subgroup `P = MN` of `G`, the unipotent radical `N` is `K`-split, so
`N(K)∖N(𝔸)` is compact; normalize the invariant quotient measure to have volume one. Assume
`p` is invertible in `R`.
For `f ∈ 𝒜(G,U,Ξ;R)` define the constant term
`CT_P f (g) := ∫_{N(K)∖N(𝔸)} f(ng) dn`; since `f(·g)` is invariant under the
compact open subgroup `J = N(𝔸) ∩ gUg⁻¹`, the integral is the finite weighted sum
over the double-coset set `N(K)∖N(𝔸)/J`. This set is generally not a group. The weight of a
representative `n` is `μ(J)/#(N(K) ∩ nJn⁻¹)`, where `μ` is Haar measure on `N(𝔸)` with
covolume `1` for `N(K)`. A filtration with vector-group quotients shows `μ(J) ∈ ℤ[1/p]`, and
each finite stabilizer has `p`-power order. The weights therefore lie in `ℤ[1/p]` and sum to `1`,
so the integral is defined in `R`. Define
`C_cusp(G,U,Ξ;R)` as the intersection over all proper `K`-parabolics `P` of the kernels of
`CT_P`. The constant-term and cusp-module API is:

- Each constant term is `R`-linear and at `R=ℂ` equals the ordinary integral.
- Under refinement, the finer weights sum to each old weight, so the integral is unchanged.
- Membership in the cusp module means every proper constant term vanishes. It suffices
  to test maximal parabolics containing a fixed minimal one, up to `G(K)`-conjugacy.
- The cusp module is stable under the Hecke action.

*Proof sketch.* `K`-splitness of the unipotent radical gives a filtration by normal subgroups
with vector-group quotients on which `P` acts linearly (Morris I, §5.4, p. 104, after SGA 3 XXVI,
Proposition 2.1, and Borel–Tits, Théorème 3.17), and the compactness of `K∖𝔸` (§AL.0.6.1) gives compactness of `N(K)∖N(𝔸)`; the
quotient measure is built in stages from these vector-group quotients and AdelicAlgebraicGroups
Layer 0's Haar products. (Böckle–Harris–Khare–
Thorne, §8.1, definition of `C_cusp(U, R)`, p. 34, for `G` split semisimple over `𝔽_q`;
Ciubotaru–Harris, *On the generalized Ramanujan and Arthur conjectures over function fields*, §3,
p. 8, for semisimple `G`; Morris, *Eisenstein series for reductive
groups over global function fields I*, §4, Proposition on the compactness of `N(F)∖N°`, p. 102.)

*Needs:* Layer 6.2; Layer 2.2 (for the covolume-one measure `μ_ω` of §AL.0.6.1 every divisor
lattice has volume `q^(deg D + 1 − g)`, and every compact open subgroup of `𝔸` lies between two
divisor lattices with `p`-power indices, so `μ(J) ∈ ℤ[1/p]`); AutomorphicLFunctionsAndLocalFactors
§AL.0.6.1 *Curve additive analysis* (compactness of `K∖𝔸`, the covolume-one self-dual measure,
rational unipotent quotients and integration in stages);
AdelicAlgebraicGroups Layer 0;
ReductiveGroupsPartII Layer RG2.4 (parabolic subgroups and decompositions).

**Checks.**

- For a torus there is no proper parabolic, so every automorphic function is cuspidal; finiteness
  still needs the central quotient by `Ξ`.
- A nonzero constant function on `GL₂` has nonzero constant term along the Borel subgroup and is
  not cuspidal.
- If `p` is not invertible in `R` (e.g. `R = 𝔽_p`), the average over a quotient of order `p` is
  undefined, so the hypothesis cannot be dropped.
- Unequal weights already occur in a finite Heisenberg group `H(𝔽_p)` of order `p³`. Take
  `Γ = J = {(x,0,0)}` and `g_y = (0,y,0)`. The stabilizer `Γ ∩ g_y J g_y⁻¹` has order `p`
  for `y = 0` and `1` for `y ≠ 0`; the corresponding orbits in `Γ∖H` have probability
  `1/p²` and `1/p`. Treating a nonabelian double quotient as a group with uniform weights
  gives the wrong integral.

### 6.4 Compact support and finiteness of cusp forms

Prove **function-field reduction** for every connected reductive `G/K`, every compact
open `U ⊆ G(𝔸)`, and all characteristics, including nonsplit and anisotropic groups.
Choose a minimal rational parabolic `P₀ = M₀N₀`, its relative simple roots `Δ`, and
`H₀ : M₀(𝔸) → Hom(X_K^*(M₀), ℝ)` given by `⟨χ,H₀(m)⟩ = log_q |χ(m)|`.
Extend the relative roots to the corresponding rational linear forms on this space.
For `c ∈ ℝ`, put `P₀[c] = {nm : ⟨α,H₀(m)⟩ ≥ c for all α ∈ Δ}`.
There are `c₁ ∈ ℝ` and a finite `Σ ⊆ G(𝔸)` such that
`G(𝔸) = G(K) P₀[c₁] Σ U`. For `c₂ ≥ c₁`, impose also
`⟨α,H₀(m)⟩ ≤ c₂` for every `α`. The images of these bounded regions are relatively
compact in `G(K)∖G(𝔸)/Z(𝔸)`; every relatively compact subset is contained in such
an image for some `c₂`. For `Δ = ∅` this says that the entire quotient modulo the
centre is compact. Prove also finite invariant quotient volume modulo `Z(𝔸)`;
equivalently use the kernel of all adelic rational-character norms and its finite-index
central comparison. The reduction API is:

- Refining the compact open level gives a compatible reduction covering.
- Rationally conjugate choices of minimal parabolic give equivalent regions.
- Decreasing the lower bound or increasing the upper bound enlarges the region.

(Morris I, §§4.1–4.3, p. 101; §§4.4–4.7, pp. 102–103; Harder, §§1.1–1.2,
pp. 252–256, for the split specialization.) *Needs:* §6.1; §6.10 (the invariant measure modulo
`Z(𝔸)`); ArithmeticGaloisDuality
§R02.3.2 (compact degree-zero idele classes); ReductiveGroupsPartII RG2.3–RG2.4
(relative roots, rational parabolics and local Iwasawa decomposition).

**Checks for reduction.**

- For `G = 𝔾_m`, `Δ` is empty and the quotient by the full adelic centre has one point;
  before that quotient the degree takes every integer, so it is not compact.
- In the split `GL₂` Borel, `m = diag(π_v^a,1)` at a degree-one place has
  `⟨α,H₀(m)⟩ = −a`; the opposite choice of positive root reverses this number.
  Bounds `c₁ ≤ −a ≤ c₂` allow finitely many integral values of `a`.
- For an anisotropic semisimple group there are zero simple rational roots and the
  whole adelic quotient is compact. For split `SL₂` there is one root and the unbounded
  cusp is excluded by the upper bound, so the two cases cannot use the same empty test.

Prove cuspFunctions_compactSupport: for every connected reductive `G` and compact open `U` there
is a compact subset `C ⊆ G(K)∖G(𝔸)/Z(𝔸)` containing the support of every cusp form of level `U`;
with `Ξ` as in 6.2 the supports lie in a finite subset of `G(K)∖G(𝔸)/UΞ`. Consequently, for `R`
Noetherian with `p` invertible, `C_cusp(G,U,Ξ;R)` is a finitely generated `R`-module, and for a
field `R` it is finite-dimensional. For split `G` (Harder's setting) the support bound is explicit:
there is a constant `c′` with support inside `⋃_i G(K) · B_i(𝔸)[c, c′]⁻¹ · U` for finitely many Borel
subgroups `B_i` (the inverse of Harder's Siegel sets, since his quotient is on the right), and under bounded values of all rational characters the space is
finite-dimensional.

*Proof sketch.* Function-field reduction above gives `G(𝔸) = G(K)·P₀(c₁)·Σ·U` for a Siegel set and a finite
set `Σ`. If a point of a Siegel set lies far enough in the direction of a simple root, the
`U`-invariance and the compactness of the unipotent quotients force `f` to equal its constant
term along the corresponding maximal parabolic there, which vanishes for a cusp form; this bounds
the support, and the compactness criterion of reduction theory turns the bound into compactness
modulo the centre. Compactness modulo `Ξ` follows because `Ξ` covers the split central degree
directions. Finitely many double cosets meet a compact set, so cusp forms are supported on a
finite set and lie in a finite free `R`-module. (Harder, Theorem 1.2.1 and Lemma 1.2.2,
pp. 255–256, and Corollary 1.2.3, p. 256, for split groups; Morris I, §§4.1–4.3, p. 101 (the
reduction theory of Harder for connected reductive groups over global function fields) and
§§5.3–5.6, pp. 104–106 (compact support modulo `Z(𝔸)G(K)` of `K`-finite cuspidal functions, with a
bound depending only on the level), which is the source for connected reductive `G`, the
passage from `Z(𝔸)` to `Ξ` being the argument above; Böckle–Harris–Khare–Thorne, Proposition 8.2,
p. 35, for `G` split semisimple over `𝔽_q`, where no central quotient is needed.)

*Needs:* Layers 6.1–6.3; function-field reduction above; Layer 0.2; ReductiveGroupsPartII Layer RG2.4.

**Checks.**

- Without a central quotient even `G = 𝔾_m`, `U = ∏ O_vˣ` gives all functions on `Pic(X)`.
  The indicators of its infinitely many degree components are linearly independent cusp forms.
  This disproves finiteness without `Ξ`; central translations of a form with a fixed central
  character would instead be scalar multiples, so they are not such a counterexample.
- The support bound is uniform over all cusp forms of level `U`, not form by form.
- For `G = 𝔾_m` and `U = ∏_v O_vˣ`, `Ξ = ⟨a⟩` with `deg a = 1`: cuspFunctions is the free module of
  rank `h` on `C_K/(UΞ) ≅ Cl⁰(F)`.

For a Noetherian `ℤ[1/p]`-algebra `R` and a flat `R`-algebra `S`, prove
cusp-module base change: `C_cusp(…;R) ⊗_R S ≅ C_cusp(…;S)`.
The common finite support just proved puts both modules inside functions on one finite set;
the coefficient rows of the constant-term conditions generate a submodule of its finite
free dual. Noetherianity makes that submodule finitely generated, so finitely many of the
original rows suffice; flatness preserves their common kernel. *Needs:* the definitions in §6.3 and the uniform finite-support theorem
in §6.4. This statement is not an input to that support theorem.

**Checks for base change.**

- On a two-point quotient the equation `x−y=0` has kernel `R·(1,1)`; scalar extension
  gives `S·(1,1)`.
- Over `ℤ[1/3]`, the rows `2,4,8,…` are infinitely many distinct rows but generate
  the single row module `2ℤ[1/3]`; their common kernel is zero.
- Reducing the equation `2x=0` from `ℤ[1/3]` to `𝔽₂` changes its kernel from zero
  to all of `𝔽₂`; this coefficient change is not flat.

### 6.5 Integral coefficient models and algebraic Hecke eigenvalues

Prove cuspFunctions_integralModel: if `R` is a Noetherian `ℤ[1/p]`-algebra with an embedding into
an algebraically closed field `C` of characteristic zero, then
`C_cusp(G,U,Ξ;R) ⊗_R C ≅ C_cusp(G,U,Ξ;C)`. Prove heckeEigenvalue_algebraic: the
eigenvalues of the unramified Hecke algebra `H^S(G, U)` (places outside the finite set where `U` is
not hyperspecial) on `C_cusp(G,U,Ξ;C)` are algebraic numbers, and every irreducible cuspidal
automorphic representation (with central character trivial on `Ξ`) has a model over a number
field. Algebraicity is asserted for the model over `ℤ[1/p]` or a number field; it is not asserted for
a transcendental central character.

*Proof sketch.* By 6.4 the cusp module is cut out of a finite free `R`-module by finitely many
linear equations with coefficients in `ℤ[1/p]`; an embedding `R ⊆ C` factors through the fraction
field, so scalar extension is flat. The Hecke operators preserve the `ℚ`-structure, so their
characteristic polynomials have rational coefficients, and Cayley–Hamilton gives algebraic
eigenvalues. (Ciubotaru–Harris, §3, Proposition 3.1, p. 8, and Lemma 3.2, p. 9, for semisimple
`G`; Böckle–Harris–Khare–Thorne, Proposition 8.2, p. 35, for `G` split semisimple over `𝔽_q`.
For connected reductive `G` with central quotient `Ξ` the same argument runs on the uniform
finite support of §6.4, which rests on Morris I, §§5.3–5.6, pp. 104–106, and the passage from
`Z(𝔸)` to `Ξ` proved there.)

*Needs:* Layers 6.3–6.4.

**Checks.**

- A fixed-level cuspidal Hecke eigenvalue on the `ℤ[1/p]`-model is algebraic over `ℚ`.
- A central character with a transcendental value cannot be put on a number-field model by this
  argument; the theorem fixes `Ξ` and the character to be of finite order.
- For the non-flat map `ℤ[1/p] → 𝔽_ℓ` the base change of the cusp module need not equal the cusp
  module with `𝔽_ℓ`-coefficients (the cusp equations can acquire solutions modulo `ℓ` that do not
  lift), so flatness is a genuine hypothesis.

### 6.6 The global unramified Hecke action and the Satake normalization

At a place `v` where `U_v = G(O_v)` is hyperspecial, use SmoothRepresentationsOfLocalGroups §SR.4.1:
the spherical Hecke algebra `H(G(K_v), U_v)` with `vol(U_v) = 1` and its Satake isomorphism after
adjoining `q_v^(±1/2)`. Prove heckeAction_unramified_cusp: the global action of 6.2 at `v`
preserves cuspFunctions, and for a standard parabolic `P = MN`,
use right convolution `T_h f(g) = ∫ h(x) f(gx) dx`. Set
`S*_P h(m) = ∫_{N(K_v)} h(mn) dn`, with `N(O_v)` of volume one, and
`δ_P(m) = |det(Ad(m)|Lie N)|_v`. The raw constant term, restricted to `M(𝔸)`, satisfies
`CT_P(T_h f) = T_{S*_P h}(CT_P f)`.
Define `CTⁿ_P f(m) := δ_P(m)^(−1/2) CT_P f(m)` with the adelic
product modulus. Prove normalizedConstantTerm_hecke: it intertwines `T_h` with
`T_{S_P h}`, where `S_P h=δ_P^(1/2)S*_P h` is normalized Satake.
The normalized constant-term API is:

- Evaluation at `1` is unchanged by normalization.
- For `m,l∈M(𝔸)`, `CTⁿ_P(R_m f)(l)=δ_P(m)^(1/2)CTⁿ_P(f)(lm)`.
- For standard `Q⊆P`, `CTⁿ_Q=CTⁿ_{Q∩M}∘CTⁿ_P`, with compatible quotient measures
  and restriction to the Levi of `Q`.

These targets use coefficient rings containing the required square roots of the residue
cardinalities.
Prove satake_gl1_reciprocity: for
`G = GL₁` the Hecke operator of a uniformizer `π_v` acts by translation by the idele `π_v`, and for
an eigenfunction `f` with idele class character `χ` the eigenvalue is `χ(π_v)`; under the
reciprocity map of ArithmeticGaloisDuality this is the value of the corresponding Galois character
on `Art(π_v)`, which is arithmetic Frobenius. The geometric Frobenius used in Euler factors and in
the Satake parameter is its inverse, so exactly one inversion separates the two conventions.

*Proof sketch.* Constant terms commute with right translation; the relative Satake identity is
the computation of a constant term of a right convolution by integrating over `N(K_v)` first.
(Böckle–Harris–Khare–Thorne, §8.1, (8.1)–(8.3), p. 35, for `G` split semisimple over `𝔽_q`;
Yu, §§2.2–2.3, pp. 8–12, for `GLₙ`.)

*Needs:* Layers 6.2–6.3; SmoothRepresentationsOfLocalGroups §SR.4.1; ArithmeticGaloisDuality
§R02.3.2; Layer 0.1.

**Checks.**

- For `GL₁`, translation by a uniformizer at a place of degree `d` multiplies the eigenvalue of a
  degree character `χ = λ^deg` by `λ^d`.
- For `GL₂`, write `X_i` for translation by `π_v` in the `i`th diagonal coordinate. For
  `h = 1_{U_v diag(π_v,1) U_v}`, `S*_B h = q_v X₁ + X₂` and
  `S_B h = q_v^(1/2)(X₁ + X₂)`. The constant function has Hecke eigenvalue `q_v + 1`;
  applying normalized Satake to its raw constant term would instead give `2q_v^(1/2)`.
  On `CTⁿ_B(1) = δ_B^(−1/2)`, the two translates have factors
  `q_v^(1/2)` and `q_v^(−1/2)`, giving the correct `q_v + 1`.
- For `P = G`, the unipotent radical is trivial, `δ_P = 1`, and the normalized constant term
  is the identity. For the zero function every normalized constant term is zero.
- An operator at a ramified place is not covered by the Satake description.

### 6.7 Yu's degree-zero nonvanishing

Prove cuspForm_exists_degreeZero_ne_zero: let `π` be an irreducible cuspidal automorphic
representation of `GL_n(𝔸)`, `n ≥ 1`, unramified at every place, and `φ ∈ π` a nonzero
`GL_n(Ô)`-invariant vector. Then `φ(g) ≠ 0` for some `g ∈ GL_n(𝔸)` with `deg_Yu(det g) = 0`.

*Proof sketch.* Fix a nonzero rational differential `ω` with `n_v = ord_v(ω)` and the residue
character of §AL.0.6.1. Fourier reconstruction (§AL.3.4.1 *The `GL(n)` cuspidal Fourier expansion*, in its
function-field case) shows that some
Whittaker coefficient `W_φ` is nonzero; by the global Whittaker factorization and the spherical
normalization at nonzero conductor (§AL.3.14.1), `W_φ(t) ≠ 0` for `t = (t_v)` with
`t_v = diag(π_v^(−(n−1)n_v), …, π_v^(−n_v), 1)`. Its valuation degree is
`−(n(n−1)/2)·Σ_v n_v d_v = −n(n−1)(g − 1)`, so `deg_Yu(det t) = +n(n−1)(g − 1)`. Multiplying by the
scalar `a^(−(n−1)(g−1))` for an idele `a` with `deg_Yu a = 1` (Layer 0.2) changes `deg_Yu det` by
`−n(n−1)(g−1)` and multiplies values by a central character value, which is nonzero; a nonzero
Whittaker integral then yields a nonzero unipotent translate, of the same determinant degree.
(Yu, §5.3.1, Lemma 5.3.3 and proof, pp. 36–38.)

**Source corrections.** Yu's Lemma 5.3.3 (p. 36) quantifies over every vector of `π`; the zero
vector must be excluded, and in Yu's setting the vector is spherical. In the proof (pp. 37–38) the
determinant of `t` is assigned Yu degree `−n(n−1)(g − 1)` and a scalar power `(n−1)(g−1)` is used;
in Yu's own convention (`deg g = −Σ_v [κ(v):𝔽_q] v(g_v)`, §2.2.1, p. 8) the degree is
`+n(n−1)(g − 1)` and the scalar power must be `−(n−1)(g−1)`, as above.

*Needs:* Layers 0.1–0.2 and 6.2–6.3; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 *Curve
additive analysis* (the residue character), §AL.3.4.1 *The `GL(n)` cuspidal Fourier expansion*,
§AL.3.4.2 *Global Whittaker factorization* and §AL.3.14.1 *Spherical Whittaker normalization at
nonzero conductor*; Tau Ceti `degree_weilDifferentialDivisor`.

**Checks.**

- For `n = 1` the determinant shift is `0` and the statement is that an unramified idele class
  character is nonzero somewhere in degree zero.
- The zero vector fails the conclusion, so `φ ≠ 0` is a necessary hypothesis.
- With the uncorrected sign the scalar would double the degree to `2n(n−1)(g − 1)` instead of
  cancelling it (visible already for `n = 2`, `g = 2`).

### 6.8 Generation of `SL₂(𝔸)` by unipotent and rational elements

Let `N ⊆ GL₂` be the upper unipotent subgroup, `u(b) = (1 b; 0 1)`, `u⁻(c) = (1 0; c 1)` and
`w = (0 1; −1 0) ∈ SL₂(K)`, so that `w u(b) w⁻¹ = u⁻(−b)`. Prove sl2Adelic_unipotentGeneration:
every `g ∈ SL₂(𝔸)` is a product `g = u⁻(−s) u(x) u⁻(c) u(y)` with `s, x, c, y ∈ 𝔸`. Hence
`SL₂(𝔸)` is generated by `N(𝔸)` and `w`, and the subgroup of `GL₂(𝔸)` generated by `N(𝔸)` and
`GL₂(K)` is `SL₂(𝔸)·GL₂(K) = {g ∈ GL₂(𝔸) : det g ∈ Kˣ}`. In particular a function on `GL₂(𝔸)`
that is left-invariant under `GL₂(K)` and under `N(𝔸)` is left-invariant under `SL₂(𝔸)`. No
approximation theorem enters: the factorization is chosen place by place.

*Proof sketch.* Let `g_v = (a b; c d)` be the component of `g` at `v`. If `c` is a unit of `O_v`
(when `g_v ∈ SL₂(O_v)`) or nonzero (otherwise), put `s_v = 0`. If not, `a` is a unit (resp.
nonzero) because `ad − bc = 1`; put `s_v = 1`, so that the lower left entry `c + s_v a` of `u⁻(s_v) g_v`
is a unit (resp. nonzero). A matrix `(a′ b′; c′ d′)` of determinant one with `c′` invertible
equals `u((a′ − 1)/c′) u⁻(c′) u((d′ − 1)/c′)`, by multiplying out and using `a′d′ − b′c′ = 1`. At
almost all places `g_v ∈ SL₂(O_v)` (§6.1), and there the four parameters `s_v`, `(a′ − 1)/c′`, `c′`
and `(d′ − 1)/c′` lie in `O_v`; so they are the components of adeles, the `s`, `x`, `c` and `y` of
the statement, and multiplication in `GL₂(𝔸)` is coordinatewise. For the last assertions, `det` is
trivial on `N(𝔸)` and on `SL₂(𝔸)` and maps `GL₂(K)` onto `Kˣ`; conversely, if `det g = a ∈ Kˣ` then
`g·diag(a, 1)⁻¹ ∈ SL₂(𝔸)`, and `SL₂(𝔸)` is normal in `GL₂(𝔸)`.

*Needs:* Layer 6.1.

**Checks.**

- For `g = 1` every lower left entry is `0`, so `s_v = 1` at every place and
  `1 = u⁻(−1) u(0) u⁻(1) u(0)`; without the shift the parameter `(a − 1)/c` is undefined.
- The idele equal to `π_v` at `v` and `1` elsewhere has valuation degree `d_v ≠ 0`, so it is not
  principal (§0.1, Checks), and `diag(π_v, 1)` does not lie in the subgroup generated by `N(𝔸)`
  and `GL₂(K)`; that subgroup is not all of `GL₂(𝔸)`.
- `N(𝔸)` alone is commutative and `w` alone generates a finite group (`w² = −1`, so `w⁴ = 1`),
  so neither generates.
- The argument divides only by invertible lower left entries, so it holds for every `q`, including
  `q = 2` and `q = 3`.

### 6.9 Determinant fibres and pushforward for `GL₂`

Let `G = GL₂` and `G¹ = SL₂` over `K`, so that `G¹(𝔸)` is the kernel of `det : G(𝔸) → 𝔸ˣ`; let
`Γ = G(K)`, `Γ¹ = G¹(K) = Γ ∩ G¹(𝔸)` and `C_K = Kˣ∖𝔸ˣ`. Write `C_c^∞(Γ∖G(𝔸))` for the complex
functions on `G(𝔸)` that are left-invariant under `Γ`, right-invariant under some compact open
subgroup and supported on a set compact modulo `Γ`, and `C_c^∞(C_K)` for the locally constant
compactly supported complex functions on `C_K`. Prove the following.

1. **Fibres.** `det` is continuous, open and surjective. `ΓG¹(𝔸) = det⁻¹(Kˣ)` is closed in `G(𝔸)`,
   and `G¹(𝔸)` is open in it. For `g ∈ G(𝔸)`, `h ↦ Γhg` is a homeomorphism of `Γ¹∖G¹(𝔸)` onto the
   fibre over `Kˣ det g` of the map `Γ∖G(𝔸) → C_K` induced by `det`, and that fibre is closed.
2. **Measures.** `G(𝔸)` and `G¹(𝔸)` are unimodular, and conjugation by any element of `G(𝔸)`
   preserves Haar measure on `G¹(𝔸)`. For Haar measures `dg` on `G(𝔸)` and `dh` on `G¹(𝔸)` there is
   a unique Haar measure `d^×a` on `𝔸ˣ` with
   `∫_{G(𝔸)} φ(g) dg = ∫_{𝔸ˣ} ∫_{G¹(𝔸)} φ(h·diag(a, 1)) dh d^×a` for every compactly supported
   continuous `φ`. Let `dġ`, `dḣ` and `d^×ȧ` be the quotient measures on `Γ∖G(𝔸)`, `Γ¹∖G¹(𝔸)` and `C_K`
   obtained from `dg`, `dh`, `d^×a` and counting measure.
3. **Pushforward.** For `f ∈ C_c^∞(Γ∖G(𝔸))` and `a ∈ 𝔸ˣ` put `p(f)(a) = ∫_{Γ¹∖G¹(𝔸)} f(hg) dḣ` for
   any `g ∈ G(𝔸)` with `det g ∈ Kˣa`. The integrand is continuous with compact support, the value
   does not depend on `g`, and `p(f) ∈ C_c^∞(C_K)`: it is invariant under the open subgroup
   `det(U)` when `f` is right `U`-invariant, and its support lies in the image under `det` of the
   support of `f`. For `x ∈ G(𝔸)`, `p(f(·x))(a) = p(f)(a·det x)`.
4. **Disintegration.** For every locally constant function `φ` on `C_K`,
   `∫_{Γ∖G(𝔸)} f(g) φ(det g) dġ = ∫_{C_K} p(f)(a) φ(a) d^×ȧ`. In particular `∫ f dġ = ∫ p(f) d^×ȧ`, so
   `p(f) ≠ 0` whenever `f ≥ 0` and `f ≠ 0`.

*Proof sketch.* (1) The map `(h, a) ↦ h·diag(a, 1)` is a homeomorphism `G¹(𝔸) × 𝔸ˣ → G(𝔸)`, with
inverse `g ↦ (g·diag(det g, 1)⁻¹, det g)`, continuous because the point topology of §6.1 is
functorial for every map of coordinate algebras, and `det` corresponds to the second projection; so
`det` is open. `Kˣ` is closed and discrete in `𝔸ˣ` (§6.1 for `𝔾_m`), so `det⁻¹(Kˣ)` is closed, and
`G¹(𝔸) = det⁻¹(Kˣ) ∩ det⁻¹(V)` for an open `V ∋ 1` with `V ∩ Kˣ = {1}`. Thus every `γG¹(𝔸)` is open
in `ΓG¹(𝔸)`, the bijection `Γ¹∖G¹(𝔸) → Γ∖ΓG¹(𝔸)` is continuous and open, and the fibre over `Kˣ det g`
is the right translate by `g` of the closed `Γ`-saturated set `Γ∖ΓG¹(𝔸)`. (2) `G(𝔸)` is the
union of the open subgroups `G_S = ∏_{v∈S} G(K_v) × ∏_{v∉S} G(O_v)` over finite sets `S` of places
(§6.1). The modular character of `G(𝔸)` restricts on `G_S` to that of `G_S`, the product of the
trivial modular characters of the `G(K_v)` (ReductiveGroupsPartII §RG2.4.4) and of a compact group
(AdelicAlgebraicGroups §1.5). The same holds for `G¹`, and both adelic groups are second countable,
as countable unions of such open subgroups. The modulus of conjugation by `x ∈ G(𝔸)` on Haar
measure of `G¹(𝔸)` is a homomorphism `G(𝔸) → ℝ_{>0}`, trivial on `G¹(𝔸)` by unimodularity and on
the centre, so it factors through `G(𝔸)/(Z(𝔸)G¹(𝔸)) ≅ 𝔸ˣ/(𝔸ˣ)²`, a group of exponent two, and is
trivial. AnalyticNumberTheoryPartII §5.3k applies to `G¹(𝔸) ≤ G(𝔸)` and to the countable discrete
subgroups `Γ ≤ G(𝔸)`, `Γ¹ ≤ G¹(𝔸)` and `Kˣ ≤ 𝔸ˣ`. Its quotient measure on `G¹(𝔸)∖G(𝔸)`, carried to
`𝔸ˣ` by `det` through (1), is `d^×a`, because `G¹(𝔸)g = G¹(𝔸)·diag(det g, 1)`. (3) The integrand is
`f` composed with the embedding of (1). If `det g′ ∈ Kˣ det g`, then `g′ = h₁γg` with
`γ = diag(c, 1) ∈ Γ` and `h₁ ∈ G¹(𝔸)`, and left `Γ`-invariance gives `f(hg′) = f((γ⁻¹hγ)(γ⁻¹h₁γ)g)`;
conjugation by `γ` preserves `Γ¹` and `dh`, hence `dḣ` by the uniqueness in §5.3k, and right translation
by `γ⁻¹h₁γ ∈ G¹(𝔸)` preserves `dḣ`. Invariance under `det(U)` follows by taking `gu`, `u ∈ U`, as the
representative over `a·det u`, and `det(U)` is open by (1). The support statement and the
equivariance are immediate. (4) By §5.3k, `f(g) = Σ_{γ∈Γ} F(γg)` for a compactly supported
continuous `F` on `G(𝔸)`, and by (2) the left side equals
`∫_{G(𝔸)} F(g) φ(det g) dg = ∫_{𝔸ˣ} φ(a) ∫_{G¹(𝔸)} F(h·diag(a, 1)) dh d^×a`. Fold the outer integral
over `Kˣ` and the inner one over `Γ¹` (§5.3k). Conjugation invariance of `dh` moves `diag(c, 1)`,
`c ∈ Kˣ`, to the left of `h`, and `Γ = ⊔_{c∈Kˣ} diag(c, 1)Γ¹` turns the double sum into
`Σ_{γ∈Γ} F(γh·diag(a, 1)) = f(h·diag(a, 1))`, so the result is `∫_{C_K} φ(a) p(f)(a) d^×ȧ`. Sums and
integrals are interchanged for `F ≥ 0` by Tonelli and in general by linearity.

*Needs:* Layer 6.1; AnalyticNumberTheoryPartII §5.3k; AdelicAlgebraicGroups §1.5;
ReductiveGroupsPartII §RG2.4.4.

**Checks.**

- Integrating over `G¹(𝔸)` instead of `Γ¹∖G¹(𝔸)` counts every point of a fibre once for each
  element of the infinite group `Γ¹`: for `f ≥ 0` the integral `∫_{G¹(𝔸)} f(hg) dh` is `0` or `∞`.
- For a scalar `z = b·1₂`, `p(f(·z))(a) = p(f)(a b²)`, since `det z = b²`. For `a₁` with
  `deg a₁ = 1` (§6.2), translating `f` by `a₁·1₂` translates `p(f)` by the idele `a₁²`, of
  valuation degree `2`. No nonzero `f ∈ C_c^∞(Γ∖G(𝔸))` is invariant under `a₁·1₂`: the
  valuation degree of `det` is bounded on the support of `f`.
- Replacing `dh` by `c·dh` with `dg` fixed replaces `d^×a` by `c⁻¹d^×a`, `dḣ` by `c·dḣ` and `p`
  by `c·p`; the identity of (4) is unchanged.

### 6.10 The automorphic quotient and parabolic quotients

For an affine group scheme `G` of finite type over `K` (§6.1), the **automorphic quotient** is
`[G] := G(K)∖G(𝔸)` with the quotient topology, on which `G(𝔸)` acts continuously by right
translation; for a closed central subgroup `Ξ` of `G(𝔸)`, such as the discrete `Ξ` of §6.2 or
`Z(𝔸)`, `[G]_Ξ := G(K)∖G(𝔸)/Ξ` also carries the quotient topology. Now let `G` be connected
reductive, with group `X_K^*(G)` of `K`-rational characters `χ : G → 𝔾_m`. Put
`G(𝔸)^1 := ⋂_{χ ∈ X_K^*(G)} ker(deg ∘ χ)`, the common kernel of the valuation degrees (§0.1) of the
ideles `χ(g)`, equivalently of their absolute values `|χ(g)| = q^(−deg χ(g))`, and
`[G]^1 := G(K)∖G(𝔸)^1`. For a parabolic `K`-subgroup `P` with unipotent radical `U_P`, the
**parabolic quotient** is `X_P := P(K)U_P(𝔸)∖G(𝔸)`. Prove automorphicQuotient_basic:

- `[G]` is Hausdorff, because `G(K)` is closed (adelicPoints_diagonal_discrete);
- `G(𝔸)^1` is an open normal subgroup containing `G(K)` (product formula), so `[G]^1` is open and
  closed in `[G]`;
- `P(K)U_P(𝔸)` is a closed subgroup, equal to `M_P(K)U_P(𝔸)` for every Levi `K`-subgroup `M_P` of
  `P`, so `X_P = U_P(𝔸)M_P(K)∖G(𝔸)` is a Hausdorff right `G(𝔸)`-space, and `X_G = [G]`;
- `G(𝔸)` is unimodular, its modular character being trivial on each open subgroup
  `∏_{v ∈ S} G(K_v) × ∏_{v ∉ S} 𝒢(O_v)` of §6.1's restricted product (ReductiveGroupsPartII
  §RG2.4.4 at the places of `S`, AdelicAlgebraicGroups §1.5 on the compact factor, as in §6.9), so
  for every Haar measure `dg` on `G(𝔸)` the quotient of `dg` by counting measure on `G(K)`
  (AnalyticNumberTheoryPartII §5.3k) is a right `G(𝔸)`-invariant Radon measure on `[G]`, multiplied
  by `c` when `dg` is;
- `G(𝔸)` is second countable, a countable union of those open subgroups, so
  AnalyticNumberTheoryPartII §5.3k applies to its closed unimodular subgroups;
- `U_P(𝔸)` is unimodular and conjugation by every `γ ∈ P(K)` preserves its Haar measures:
  `U_P(K)` is a discrete (§6.1), hence countable, subgroup of the second countable group
  `U_P(𝔸) ⊆ G(𝔸)`, and `U_P(K)∖U_P(𝔸)` is compact (§6.3), so `U_P(𝔸)` is unimodular and `U_P(K)`
  has a Borel fundamental domain `D` of finite positive measure (AdelicAlgebraicGroups §2.3,
  *finite-covolume-unimodular*, with `T = U_P(𝔸)` and `Λ = U_P(K)`). As `γ` normalises `U_P(K)`,
  `γDγ⁻¹` is again a Borel fundamental domain; two fundamental domains of the countable group
  `U_P(K)` have the same measure, so the modulus of conjugation by `γ` is `1`;
- `U_P(𝔸)` is open and normal in `P(K)U_P(𝔸)`: it is the kernel of the projection
  `P(𝔸) → M_P(𝔸)`, which maps `P(K)U_P(𝔸)` onto the discrete `M_P(K)` (§6.1); so the modular
  character of `P(K)U_P(𝔸)` at `γu` is the modulus of conjugation by `γu` on `U_P(𝔸)`, which is
  `1`: `P(K)U_P(𝔸)` is unimodular. Let `du` be
  the Haar measure of `U_P(𝔸)` giving `U_P(K)∖U_P(𝔸)` mass one and `dh` the Haar measure of
  `P(K)U_P(𝔸)` restricting to `du`, so that `∫ f dh = Σ_{γ ∈ M_P(K)} ∫_{U_P(𝔸)} f(γu) du`. For every
  Haar measure `dg` on `G(𝔸)` the quotient `dx` of `dg` by `dh` is a right `G(𝔸)`-invariant Radon
  measure on `X_P`, multiplied by `c` when `dg` is; for `P = G` it is the measure on `[G]`;
- `G(K)Z(𝔸)` is the preimage, under the continuous homomorphism `G(𝔸) → (G/Z)(𝔸)` with kernel
  `Z(𝔸)` (ReductiveGroups §3.3 for the quotient `G/Z` of `G` by its centre `Z`, Tau Ceti's
  `centerDefiningIdeal`, a normal closed subgroup by `isNormal_centerDefiningIdeal`; `G/Z` is of
  finite type by `HopfIdeal.IsNormal.finiteType_coinvariants`, `G` being smooth; §6.1), of the
  image of `G(K)`, a subgroup of the discrete `(G/Z)(K)`; so it is a closed subgroup in which
  `Z(𝔸)` is open and central, hence unimodular, and for Haar measures `dg` on `G(𝔸)` and `dz` on
  `Z(𝔸)` the quotient of `dg` by the Haar measure of `G(K)Z(𝔸)` restricting to `dz` is a right
  `G(𝔸)`-invariant Radon measure on `[G]_{Z(𝔸)} = G(K)Z(𝔸)∖G(𝔸)`.

Over number fields these quotients, with `[G]^1` and its measure, are AdelicAlgebraicGroups §2.3,
and the parabolic quotients `M_P(F)N_P(𝔸)∖G(𝔸)` are those of AutomorphicSpectralTheoryPartII
§2.1; this section is the function-field case. For `G = GL_n` the quotient `GL_n(K)∖GL_n(𝔸)`, with
the Haar measure giving `∏_v GL_n(O_v)` volume one, and integration on it are
AutomorphicSpectralTheory §1.10a, which writes `deg` for Yu's degree; `G(𝔸)^1` is the same
subgroup for either sign. The quotient measures of `GL₂` and `SL₂` in §6.9 are cases of the
measure here. Sections 6.2–6.4 work on the quotients `G(K)∖G(𝔸)/U` and `G(K)∖G(𝔸)/Z(𝔸)` of
`[G]`; the invariant quotient volume modulo `Z(𝔸)` of §6.4 is that of the measure on `[G]_{Z(𝔸)}`
above.

*Needs:* §§0.1, 6.1 and 6.3; Tau Ceti `TauCeti.CommHopfAlgCat.centerDefiningIdeal`,
`TauCeti.CommHopfAlgCat.isNormal_centerDefiningIdeal` and
`TauCeti.HopfIdeal.IsNormal.finiteType_coinvariants` (the centre `Z`, its normality and the finite
type of `G/Z`); ArithmeticGaloisDuality §R02.3.2 (the product formula for the
degree); ReductiveGroups §§3.3 and 7.3 (the quotient `G/Z`, parabolic subgroups and Levi
decompositions); ReductiveGroupsPartII §RG2.4.4 (unimodularity of the local groups);
AdelicAlgebraicGroups §1.5 and §2.3 (*finite-covolume-unimodular*); AnalyticNumberTheoryPartII
§5.3k.

**Checks.**

- `G = 𝔾_a`: `[G] = K∖𝔸` is compact (§AL.0.6.1).
- `G = 𝔾_m`: `X_K^*(𝔾_m) = ℤ`, generated by the identity, so `G(𝔸)^1` is the group of degree-zero
  ideles; `[G] = C_K` is not compact, the degree mapping it onto `ℤ`, while `[G]^1 = ker(deg)/Kˣ` is
  compact (ArithmeticGaloisDuality §R02.3.2).
- `G = GL_n`: `X_K^*(GL_n) = ℤ · det`, so `G(𝔸)^1 = {g : deg det g = 0}`, and `[G]` is the disjoint
  union over `d ∈ ℤ` of the open and closed fibres of `g ↦ deg det g`, the fibre over `d` being the
  translate of `[G]^1` by `diag(a^d, 1, …, 1)` for an idele `a` of degree one (§0.2). The scalar
  `a · 1_n` moves `[G]^1` to the fibre over `n`, not over `1`.
- The measure on `X_P` transforms on the left by a modulus. For a Levi `K`-subgroup `M_P` with
  centre `Z_P` and `z ∈ Z_P(𝔸)`, `x ↦ zx` is well defined on `X_P` (`z` normalises `U_P(𝔸)` and
  commutes with `M_P(K)`), and `∫_{X_P} F(zx) dx = δ_P(z) ∫_{X_P} F(x) dx` for compactly
  supported continuous `F`, where `vol(zEz⁻¹) = δ_P(z) vol(E)` for Borel `E ⊆ U_P(𝔸)`: write
  `F(x) = ∫ f(hx) dh` (AnalyticNumberTheoryPartII §5.3k) and use `hz = z(z⁻¹hz)`. For `GL₂`, the
  upper Borel `B` and `z = diag(a, b)`, conjugation multiplies the upper right entry by `a/b`, so
  `δ_B(z) = |a/b| = q^(deg b − deg a)`; for `a` of degree one (§0.2) and `b = 1` the factor is
  `q^(−1)`, so the measure on `X_B` is not invariant under the left action of the diagonal torus.
  For `z ∈ Z_P(K)`, which acts trivially, the factor is `1`, conjugation by `P(K)` preserving the
  Haar measure of `U_P(𝔸)`; for `GL₂` this is the product formula `|a/b| = 1`.
- The normalisation is the one that makes averaging over the fibres of `P(K)∖G(𝔸) → X_P` exact:
  for `F ≥ 0` on `P(K)∖G(𝔸)`, with the quotient of `dg` by counting measure,
  `∫_{P(K)∖G(𝔸)} F = ∫_{X_P} ∫_{U_P(K)∖U_P(𝔸)} F(ux) du dx` (AnalyticNumberTheoryPartII §5.3k in
  stages along `P(K) ≤ P(K)U_P(𝔸)`, where `P(K)∖P(K)U_P(𝔸) = U_P(K)∖U_P(𝔸)` carries the mass-one
  measure). Replacing `dx` by the measure built from a Haar measure of `U_P(𝔸)` giving
  `U_P(K)∖U_P(𝔸)` mass `c` multiplies the right side by `c⁻¹`.

### 6.11 Relative constant terms and cuspidal functions on parabolic quotients

Let `G` be connected reductive over `K` and `R` a commutative ring in which `p` is invertible. A
function `φ : X_P → R` on a parabolic quotient (§6.10) is **smooth** when it is right invariant
under some compact open subgroup of `G(𝔸)`; no automorphy, central character, growth or support
condition is imposed. Let `Q ⊆ P` be parabolic `K`-subgroups and `M_P` a Levi `K`-subgroup of `P`.
Prove relativeParabolic_basic: `U_P ⊆ U_Q`; the image of `Q` under `P → P/U_P ≅ M_P` is
`Q ∩ M_P`, a parabolic `K`-subgroup of `M_P` with unipotent radical `U_Q ∩ M_P`; and
`U_Q = (U_Q ∩ M_P) ⋉ U_P`. (Morris I, §3.7, Lemma (i), p. 101, for the image of `Q` and its
unipotent radical.) *Route:* over an algebraic closure, `U_P` is a connected solvable
normal subgroup of `P`, so it lies in every Borel subgroup of `P`, hence in `Q`, and, being
connected, unipotent and normal in `Q`, in `U_Q`; `Q/U_P` is smooth and contains the image of a
Borel subgroup, so it is parabolic in `P/U_P` with unipotent radical `U_Q/U_P` (ReductiveGroups
§7.3); the Levi `K`-subgroups of `P` are conjugate under `U_P(K) ⊆ Q(K)`, so the statements hold
for each of them. Hence `U_Q(K)U_P(𝔸)∖U_Q(𝔸) = (U_Q ∩ M_P)(K)∖(U_Q ∩ M_P)(𝔸)`, compact by §6.3
applied to the parabolic `Q ∩ M_P` of `M_P`. Give it the invariant measure of total mass one and
define the **relative constant term**

```text
C_{P,Q} φ (g) := ∫_{U_Q(K)U_P(𝔸)∖U_Q(𝔸)} φ(ug) du,
```

well defined because `φ` is left invariant under `P(K)U_P(𝔸) ⊇ U_Q(K)U_P(𝔸)`, and a finite weighted
sum with weights in `ℤ[1/p]` summing to `1`, as in §6.3. The function `φ` is **cuspidal relative
to `P`** when `C_{P,Q} φ = 0` for every parabolic `K`-subgroup `Q ⊊ P`. Prove
relativeConstantTerm_basic:

- `C_{P,Q} φ` is a smooth function on `X_Q`, and `C_{P,Q}` is `R`-linear, commutes with right
  translation by `G(𝔸)`, and at `R = ℂ` is the ordinary integral;
- `C_{Q,Q′} ∘ C_{P,Q} = C_{P,Q′}` for parabolic `K`-subgroups `Q′ ⊆ Q ⊆ P`;
- the functions cuspidal relative to `P` form an `R`-submodule stable under right translation;
- for `P = G`, `X_G = [G]` and `C_{G,Q}` is the constant term `CT_Q` of §6.3, so an element of
  `𝒜(G,U,Ξ;R)` is cuspidal relative to `G` exactly when it lies in `C_cusp(G,U,Ξ;R)`.

Over number fields, constant terms and cusp forms on `[G]` are ArithmeticLocallySymmetricSpaces
§ALS.F.6, with their transitivity in AutomorphicFormsOnReductiveGroups §4.1, and holomorphic cusp
forms are AutomorphicBundles §11.2. AutomorphicSpectralTheoryPartII §2.16 has, for standard
parabolics `P ⊂ Q` of a group over a number field `F`, the constant term `CT_P^Q` from
`M_Q(F)N_Q(𝔸)∖G(𝔸)` to `M_P(F)N_P(𝔸)∖G(𝔸)`, extending that of AutomorphicFormsOnReductiveGroups
§§4.1–4.2, as a continuous map on its space `T₀` of measures of moderate growth and on its spaces
`T_N` of functions of uniform moderate growth. This section does not state the number-field case of
the composition law `C_{Q,Q′} ∘ C_{P,Q} = C_{P,Q′}` or of cuspidality relative to a parabolic, and
AutomorphicSpectralTheoryPartII §2.16 states neither. Cuspidality relative to `P` is the kernel
predicate `IsCuspidalFor(CT,v)` of AutomorphicFormsOnReductiveGroups §4.1, stated there over a
number field, for the family `(C_{P,Q})_{Q ⊊ P}`.

*Needs:* §§6.3 and 6.10; ReductiveGroups §7.3 (parabolic subgroups and Levi decompositions);
AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 *Curve additive analysis* (compact
rational unipotent quotients and integration in stages).

**Checks.**

- If `P` is minimal among the parabolic `K`-subgroups, there is no parabolic `K`-subgroup
  `Q ⊊ P`, so every smooth function on `X_P` is cuspidal relative to `P`; for anisotropic `G`,
  `P = G` and every smooth function on `[G]` is cuspidal.
- For `G = SL₂` and the upper Borel `B`, the constant function `1` on `[G]` has `C_{G,B} 1 = 1`, the
  total mass, so it is not cuspidal relative to `G`; its constant term, the constant function `1`
  on `X_B`, is cuspidal relative to `B` by the previous Check.
- For `G = GL₃` and the standard parabolic `P` of type `(2, 1)`, every parabolic `K`-subgroup
  `Q ⊊ P` is a Borel subgroup, and `C_{G,B} = C_{P,B} ∘ C_{G,P}` for the upper Borel `B ⊂ P`; on a
  constant function all three are the identity, each quotient having mass one.

### Examples

For `G = 𝔾_m`, `K = 𝔽_q(t)`, `U = ∏_v O_vˣ` and `Ξ` generated by the idele `t⁻¹` at `∞`: the
automorphic functions are the functions on a single point, every one is cuspidal, and the Hecke
operator at `∞` acts by `1`.

### Dependencies

Layers 0.1–0.2 and 2; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, §AL.R.3, §§AL.3.4.1–AL.3.4.2
and §AL.3.14.1; ArithmeticGaloisDuality §R02.3.2;
AdelicAlgebraicGroups Layer 0; ReductiveGroupsPartII Layer RG2.4; SmoothRepresentationsOfLocalGroups
§SR.4.1; Tau Ceti `AlgHom.convGroupOfSemiring`, `ReductiveAffineGroupSchemeCat`, the point-topology
declarations of §6.1 (the `TauCeti.PointTopology` instances and homeomorphism named in its
*Needs* line and `BialgHom.continuous_mapDomain`) and `degree_weilDifferentialDivisor`; Mathlib
`RestrictedProduct` and `RestrictedProduct.unitsEquiv`. Sections 6.9 and 6.10 also use
AnalyticNumberTheoryPartII §5.3k and AdelicAlgebraicGroups §1.5. Sections 6.10 and 6.11 also use
ReductiveGroups §7.3; Section 6.10 also uses ReductiveGroups §3.3, AdelicAlgebraicGroups §2.3 and
the Tau Ceti declarations for the centre and `G/Z` named in its *Needs* line.

## Layer 7: unitary Siegel–Eisenstein series and their nonsingular coefficients

For the global Eisenstein statements in §§7.1–7.3 and 7.5–7.6, `p ≠ 2`.
Sections 7.4–7.5 use `q` for the local residue cardinality; Section 7.4 has its own
local setting in every characteristic. Let `X/𝔽_q` be as before with `F = k(X)`, and `ν : X′ → X` is a finite étale double
cover (possibly the trivial cover `X ⊔ X`, or the constant cover `X ⊗ 𝔽_{q²}`) with
`F′ = k(X′)` the corresponding quadratic étale `F`-algebra and `σ` its involution. Let `W` be the
standard split skew-Hermitian `F′`-space of dimension `2n`, `H_n = U(W)`, and `P_n = M_n N_n` the
Siegel parabolic, `m(α) = diag(α, ᵗᾱ⁻¹)` for `α ∈ GL_n(𝔸_{F′})` and `n(b) = (1 b; 0 1)` for
`b ∈ Herm_n(𝔸_F)`. The unitary group, its Siegel parabolic and their local integral models are
ReductiveGroupsPartII Layers RG2.3–RG2.4 and SmoothRepresentationsOfLocalGroups §SR.4.4.

### 7.1 Inducing characters and the unramified obstruction

Let `η : C_F → {±1}` be the quadratic character of `F′/F` (§4.11), with arithmetic reciprocity
from ArithmeticGaloisDuality §R02.3.2 (trivial for `F′ = F × F`). For `n ≥ 0`, prove
**the unramified extension criterion**: an everywhere-unramified character
`χ : C_{F′} → ℂˣ` with `χ|_{C_F} = η^n` exists if and only if `η^n` is trivial on
`ker(ν^* : Pic(X) → Pic(X′))`. When this holds it can be chosen unitary, and the set
of choices is a torsor under the unramified characters trivial on `ν^* Pic(X)`.
For even `n`, the trivial character works. For a connected cover any such unramified
extension has finite order, since `ν^* Pic(X)` has finite index in `Pic(X′)`; for a
split cover the choices are `(χ₀,χ₀⁻¹)` and can have infinite order.

Prove **arithmetic evaluation of the obstruction**: for `D = Σ_v a_v[v]` in this
kernel, `η(D) = (−1)^(Σ_{v inert} a_v)`, with each closed point counted once with its
multiplicity, using its local splitting in `X′`; this evaluation is unchanged by a
principal divisor. Thus geometric cup-product alternation does not establish the
criterion. (Feng–Yun–Zhang, §2.1, Remark 2.1, pp. 8–9, for the extension criterion;
ArithmeticGaloisDuality §R02.3.2 for the arithmetic Artin evaluation.)

**Source correction.** The assertion in FYZ Remark 2.1 that the criterion always holds
for odd `n` is false. On `E/𝔽_3 : y² = x³+2x²+2x`, let `O` be the identity,
`P=(0,0)` and
`ν(x,y) = (x+2+2/x, y(1−2/x²))`. This extends to a separable degree-two isogeny
`E → E` with kernel `{O,P}`, hence an étale double cover. Its pullback satisfies
`ν^*(P−O) = div(y/x)`. The fibre at `O` is `{O,P}`, whereas the fibre at `P` is
the single degree-two point with `y=0` and `x²+2x+2=0`. Hence
`η(P−O) = (−1)/(+1) = −1`, and no unramified extension exists for odd `n`.

Prove **existence with finite ramification** for every such cover and every `n`:
there is a continuous unitary character `χ : C_{F′} → U(1)` restricting to `η^n`,
trivial on the integral units outside a finite set `S`. The idele-class embedding
`C_F → C_{F′}` has closed image: for a field cover, Hilbert 90 identifies its
image with the fixed subgroup `C_{F′}^σ`, a closed subgroup with the induced idele-class
topology; for the split cover it is the diagonal embedding. Choose a compact open subgroup `V`
of `C_{F′}` whose intersection with that image lies in `ker η^n`. Extend the resulting
character of the image in the discrete group `C_{F′}/V` into the divisible group
`U(1)` and pull back. This gives a continuous character with an open kernel and
therefore finite ramification. The inducing-character API is:

- Each local restriction has its finite least conductor exponent.
- Restriction to `C_F` is exactly `η^n`.
- The ratio of any two choices is a character trivial on `C_F`, and multiplication by
  such a character gives every other choice.

*Needs:* §4.11 (the quadratic character `η`); ArithmeticGaloisDuality §R02.3.2 (idele classes,
topology and reciprocity);
Layer 0.3; SchemeAndStackFoundations §§2.11 and 3.6 (Hilbert 90 and Picard objects); Tau Ceti
`Divisor.conorm`, `Divisor.conorm_principal` and `Divisor.conormClassGroup` (the pullback `ν^*`
on divisors and divisor classes);
divisibility of `U(1)` and extension of homomorphisms from subgroups of abelian groups.
The arithmetic obstruction is evaluated before any choice of inducing character.

**Checks.**

- For `n=0` or any even `n`, the criterion reads `1=1` and `χ=1` works with `S=∅`.
  For the split cover `ν^*` is diagonal and `(χ₀,χ₀⁻¹)` restricts to `1`.
- For the constant quadratic cover, `η(D)=(−1)^(deg D)`. The character
  `χ=(−1)^(deg_{𝔽_{q²}})` on `Pic(X′)` extends it: an inert degree-`d` point
  has degree `d` after extension and a split even-degree point gives two of degree `d/2`.
- In the displayed elliptic example `#E(𝔽_3)=2`, `ν^*(P−O)=0` in the Picard group,
  but `η(P−O)=−1`; for odd `n`, every inducing character must be ramified somewhere.
  The same character has no obstruction to a finite-ramification extension on idele classes.
- Two choices have ratio trivial on `C_F`; unitarity does not force an unramified
  choice. A character ramified at `v` has no nonzero hyperspecial-fixed inducing section
  there, since a Levi unit on which it is nontrivial acts through that character.

### 7.2 The unitary Siegel–Eisenstein series

Choose a continuous unitary `χ` from §7.1, allowing finite ramification `S`.
The split case also allows any continuous pair `(χ₀,χ₀⁻¹)`: its nonunitary
norm part extends through the determinant of `H_n ≅ GL_{2n}`, giving a twist of the
unitary family. For the spherical statements choose an everywhere-unramified `χ` and assume
explicitly that the obstruction in §7.1 vanishes. The general construction uses all
rational parabolics of `H_n`, not just its Siegel parabolic.

For every rational parabolic `P=MN` of `H_n`, put `⟨χ,H_M(m)⟩=log_q|χ(m)|` for `χ ∈ X_F^*(M)` and let `Λ_M` be its image,
and `𝒯_M = Hom(Λ_M,ℂˣ)` its complex torus. A point `z` defines an unramified
character `m ↦ z(H_M(m))`. When the central character is fixed, use the full closed
diagonalizable subgroup `𝒯_M^{H_n}` trivial on the image of `Z_{H_n}(𝔸)`. This group
need not be connected; retain every component and interpret rational continuation and
common-denominator identities on each component in its coordinate ring. For a cuspidal representation `π` of `M` with unitary
central character and a flat section `f_z` of normalized `Ind_P^{H_n}(π⊗z)`, prove
**cuspidal Eisenstein rational continuation**. At every fixed compact open level and
finite-dimensional space of inducing sections there is a nonzero Laurent polynomial
`D(z)` on each such component such that `D(z)E_P(g,f_z)` and `D(z)M(w,π,z)f_z` are Laurent-polynomial
families for every `g`. Here `M(w,π,z)` maps the induced space for `(M,π,z)` to that
for `(wM,wπ,wz)` and is initially the standard integral over the corresponding
rational-unipotent intersection quotient. There is a real `c(π)` such that the series
and integrals converge whenever `Re⟨λ,α∨⟩ > c(π)` for every simple root of `P`,
where `z=q^λ` means `z(H_M(m))=q^(⟨λ,H_M(m)⟩)`.
The pole locus is contained in `D(z)=0`; identities hold as rational families and hence
at every regular parameter. Prove the constant-term formula as the Weyl sum of these
intertwiners and their composition and functional-equation identities.
(Morris I, p. 134 and pp. 160–168.)

Prove **unitary Levi discrete decomposition**: for every rational parabolic `P=MN`
of `H_n` and unitary automorphic central character `ω` of `M(𝔸)`, the discrete part
of `L²(M(F)Z_M(𝔸)∖M(𝔸),ω)` is a Hilbert sum of irreducible representations with
finite multiplicities. Each summand is cuspidal or arises by iterated residues of
Eisenstein series from cuspidal representations of rational Levi subgroups of `M`.
Retain every compact open level, arbitrary finite ramification and the action of the
full unramified-character lattice; no spherical restriction is imposed.
Here the central-character notation means equivariant functions with the quotient norm,
not scalar-valued functions invariant under a nontrivial `ω`.
(Morris II, §5.5, Theorem, p. 1145, for the decomposition by residues of Eisenstein systems;
§6.5, Lemma and proof, pp. 1163–1164, for the discrete part and its finite-dimensional
`K`-type spaces, hence finite multiplicities; Morris I, §5.8, Theorem, p. 107, for the cuspidal
part as a discrete sum of irreducibles with finite multiplicities, applied to `M`.)

Prove **discrete-data Eisenstein continuation** with these same maps, level and
parameter conventions for every discrete `π`: realize residual `π` by the iterated
residues above, prove independence when presentations give the same inducing vector
in its specified L² realization, and commute residue operations
with induction, constant terms and intertwining. A nonzero common denominator in the
coordinate ring of each parameter component on each finite-dimensional level space gives the pole domain; no assertion of regularity
at a pole is made. The resulting rational identities include the Weyl functional
equations. (Morris II, §§6.5–6.6, Lemma, p. 1164.)
*Needs for these three targets:* §6.4 function-field reduction and compact-support
finiteness; §§6.1–6.3 complex automorphic modules and constant terms; ReductiveGroupsPartII
RG2.3–RG2.4 (parabolics, relative roots and Iwasawa integration);
SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3 (smooth induction and Whittaker functionals). Cuspidal continuation
precedes construction of residues, which precedes the discrete-data extension.
The Levi discrete decomposition uses that cuspidal continuation and its residues;
it is not an input to cuspidal continuation.

**Checks for continuation.**

- For `P=H_n`, the Eisenstein sum has one term, the intertwiner is the identity and
  `E(f)=f`; the denominator can be `1`. A torus Levi of a proper parabolic can have
  several ambient Weyl terms: the Borel of split `H₁=GL₂` has two.
- For split `H₁=GL₂` and `P=H₁`, the full fixed-centre parameter group is `μ₂`.
  Central scalar ideles have determinant degree `2d`, so both `z=1` and `z=−1` satisfy
  `z^(2d)=1`; keeping only the identity component would discard the degree-parity twist.
- For split `H₁=GL₂`, `π=1` on the torus and standard upper Borel, the constant term
  has two terms. At `m(π_v,1)`, the first section has value `q_v^(−s−1/2)`;
  its intertwining transform has exponent `−s` and cannot be replaced by that section.
- A one-dimensional unitary determinant character on `GL₂` is discrete modulo the centre
  but has nonzero Borel constant term: integrating its unipotent restriction gives `1`.
  It therefore tests the residual extension rather than cuspidal continuation alone.

Specialize SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.2 to define the degenerate principal series
`I_n(s, χ) := Ind_{P_n(𝔸)}^{H_n(𝔸)} (χ(det α) |det α|_{F′}^(s + n/2))` (unnormalized smooth
induction; `χ` extended trivially on `N_n(𝔸)`). For unramified `χ` define the spherical
section `Φ(·, s)`, the unique
`H_n(Ô)`-invariant section with `Φ(1, s) = 1`, factorized as `⊗_v Φ_v`.
For general `χ`, choose compact open `U_v` inside its conductor level and standard flat
sections `Φ_v` whose restriction to a maximal compact is independent of `s`, with the
spherical choice outside `S`; their tensor product defines `Φ`. More explicitly, use
sections supported on `P_n(F_v)kU_v` with value `1` at `k`, whenever `χ_v` is trivial
on the determinant of `P_n(F_v)∩kU_vk⁻¹`; this condition makes their transformation law
well defined, and these sections span the `U_v`-fixed induced space. Define the series

```text
E(g, s, Φ) := Σ_{γ ∈ P_n(F)∖H_n(F)} Φ(γg, s).
```

Prove siegelEisenstein_converges: the series converges absolutely and uniformly on compact sets
for `Re s > n/2` for unitary `χ` and for the split determinant twists just specified;
and siegelEisenstein_rational: for each `g`, `s ↦ E(g, s, Φ)` is a rational
function of `q^(−s)` (in particular meromorphic in `s` and periodic with period `2πi/log q`), left
`H_n(F)`-invariant wherever defined. The section and series API is:

- The spherical section satisfies `Φ(1,s)=1`.
- Every section satisfies `Φ(m(α)n(b)g,s)=χ(det α)|det α|_{F′}^(s+n/2)Φ(g,s)`.
- Every section satisfies `Φ(n(b),s)=Φ(1,s)`, equal to `1` in the spherical case.
- The Eisenstein series is left `H_n(F)`-invariant at every regular parameter.
- For every section, `Φ(m(α)g,s)=χ(det α)q^(deg_Yu,Fq(det α)(s+n/2))Φ(g,s)`.
  This degree uses the original `𝔽_q` on both components in the split case.

The homogeneity belongs to the inducing section; the Eisenstein constant term has several
exponents.

*Proof sketch.* Convergence is Godement's criterion for Eisenstein series in the positive cone,
applied to the degenerate parameter and every chosen flat section, using the Iwasawa decomposition `H_n(𝔸) = P_n(𝔸) H_n(Ô)`
(ReductiveGroupsPartII Layer RG2.4) and function-field reduction in 6.4. Prove
leviDetCharacter_discrete: the inducing datum
`χ ∘ det` is a one-dimensional discrete automorphic representation of the Levi after fixing its
unitary central character: for `n = 1` it is cuspidal on a torus, and for `n > 1` it lies in
the residual spectrum. The square-integrability follows from finite-volume reduction theory
for `GL_n` modulo its centre; the unitary Levi discrete decomposition above separates the cuspidal and residual
parts. For a nonunitary split character `(χ₀, χ₀⁻¹)`, first remove its absolute-value part:
it extends to a character of the split group `H_n ≅ GL_{2n}` through the determinant, so this
only twists the value at `g` and changes neither convergence nor rationality. Thus
cuspidal Eisenstein rational continuation and its discrete-data extension above give the
continuation. The discrete-datum assertion uses finite-volume reduction and the
Levi discrete decomposition; it does not assume Siegel rationality. (Feng–Yun–Zhang, §2.1,
p. 8, for the data and normalizations; Morris I, Lemma (Godement), p. 118, and the lemma on
`φ_λ`, p. 119, for convergence; Morris I, pp. 134 and 160–168, for the rationality of cuspidal
Eisenstein series; Morris, *Eisenstein series for reductive groups over global function fields II*,
§5.5, Theorem, p. 1145, for the spectral decomposition, and §§6.5–6.6, Lemma, p. 1164, for rational continuation
from discrete Levi data.)

*Needs:* Layers 6.1–6.4 and 7.1; unitary Levi discrete decomposition, cuspidal
Eisenstein rational continuation and discrete-data continuation above;
ReductiveGroupsPartII Layers RG2.3–RG2.4;
SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3, SR.4.1 and SR.4.4.

**Checks.**

- For the spherical section, scaling `Φ` by `c ≠ 1` violates `Φ(1, s) = 1`; the normalization fixes the section uniquely.
- For the spherical section, `Φ(n(b), s) = 1` for every `b ∈ Herm_n(𝔸_F)`;
  for any section the value is `Φ(1,s)`.
- Normalized induction of `χ|det|^s` and unnormalized induction of
  `χ|det|^(s+n/2)` give the same section and Eisenstein series, since
  `δ_{P_n}^(1/2) = |det|_{F′}^(n/2)`. In split rank one with trivial `χ`, both sections
  take value `q^(−s−1/2)` at `m(π,1)`. Keeping the exponent `s+n/2` while switching
  to normalized induction instead shifts the series parameter to `s+n/2`.
- On the split group with `n = 1`, the constant term is the sum of the section at `s` and
  its standard intertwining transform at `−s`. These have different Levi exponents for generic
  `s`; a single section homogeneity law cannot be imposed on `E`.

### 7.3 Hermitian Fourier coefficients

The dual of `N_n(𝔸) = Herm_n(𝔸_F)` is `Herm_n(𝔸_F, ω_F)`, the Hermitian forms valued in the rational
canonical line `ω_F`, through the residue pairing `⟨T, b⟩ = Res(−Tr(Tb))` and a fixed nontrivial
`ψ₀ : 𝔽_q → ℂˣ` (§AL.0.6.1's residue character, applied entrywise). Define

```text
E_T(g, s, Φ) := ∫_{N_n(F)∖N_n(𝔸)} E(n(b)g, s, Φ) ψ₀(⟨T, b⟩) db,
```

for **rational** `T ∈ Herm_n(F, ω_F)`, with `N_n(F)∖N_n(𝔸)` of volume one, and the local Whittaker functions
`W_{T,v}(g_v, s, Φ_v) := ∫_{N_n(F_v)} Φ_v(w_n⁻¹ n(b) g_v, s) ψ₀(⟨T, b⟩_v) db_v` with `N_n(O_v)` of
volume one and `w_n = (0 1; −1 0)`; a local index may be any
`T_v ∈ Herm_n(F_v, ω_{F_v})`. For the sections of §7.2, including the finite-ramification choices, prove fourierExpansion
(`E = Σ_{T ∈ Herm_n(F, ω_F)} E_T`) and fourierCoefficient_rationalLevi: for
`α ∈ GL_n(F′)`,

```text
E_T(m(α)g, s, Φ) = E_{ᵗᾱTα}(g, s, Φ).
```

The character and norm factors are `1` for rational `α`. Prove whittaker_levi: for every
local `α ∈ GL_n(F′_v)`,

```text
W_{T,v}(m(α)g_v, s, Φ_v) = χ_v(det ᾱ)⁻¹ |det α|_{F′_v}^(−s+n/2) W_{ᵗᾱTα,v}(g_v, s, Φ_v).
```

Finally prove fourierCoefficient_factor: for nonsingular rational `T` and factorizable `Φ`,

```text
E_T(g, s, Φ) = q^(−n²(g_X − 1)) ∏_v W_{T,v}(g_v, s, Φ_v),
```

where `q^(−n²(g_X − 1))` is the ratio of the volume-one quotient measure to the product of the local
integral-volume-one measures; each `W_{T,v}` continues analytically in `s`.

*Proof sketch.* The duality is the residue duality of §AL.0.6.1, with the local lattice duality
of §AL.0.3.1 for the trace pairing, on the `n²`-dimensional `F`-space
`Herm_n`; the trace pairing is unimodular on `Herm_n(O_{F′_v})` at every unramified
place, split or inert. Each diagonal coordinate pairs by ordinary multiplication; each
off-diagonal pair uses the unimodular trace form of the unramified quadratic étale
algebra. In the split case it is the matrix trace pairing on `M_n(O_v)`. This step uses
no restriction on `p`. Unfold the Eisenstein series in the convergence region: for nonsingular `T` only the big
Bruhat cell contributes, and the integral factorizes. The measure ratio is
`μ_int(N(F)∖N(𝔸)) = q^(n²(g_X−1))`: §AL.0.6.1's quotient volume `q^(g_X−1)` for local integral
volume one, for each of the `n` diagonal coordinates in `F`, and its square `q^(2(g_X−1))`, the
covolume of the unramified quadratic étale algebra `F′` in its adeles, for each of the
`n(n−1)/2` off-diagonal coordinates in `F′`. For
rational `α` use left automorphy and change variables on the compact quotient. For local `α`
use the section's transformation law in the Whittaker integral; its Jacobian contributes
`|det α|_{F′_v}^n`, giving exponent `−s+n/2`. Multiplying these local identities gives the
adelic-Levi formula for a nonsingular global coefficient as a product of transformed local
Whittaker functions. (Feng–Yun–Zhang, §2.2, equations (2.1)–(2.4),
pp. 9–10.)

**Source correction.** In FYZ (2.1), an adelic `α` makes `ᵗᾱTα` adelic, so it is not a global
Fourier index in general. The global rational covariance and the local Whittaker covariance
above have explicit domains. The latter is FYZ (2.3); together with (2.2) it supplies the
adelic nonsingular calculation needed in §7.6. The full, possibly singular global coefficient
is not assigned the local Whittaker transformation law.

*Needs:* Layer 7.2; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 *Curve additive
analysis* (residue duality, quotient volume and self-dual measures) and §AL.0.3.1 (local lattice
duality for the trace pairing).

**Checks.**

- For `g_X = 1` the measure factor is `1`; for `g_X = 0` it is `q^(n²)`.
- Over `𝔽₂`, the diagonal coordinate of `Herm_1` pairs as `tb`, with Gram matrix
  `[1]`. For an inert off-diagonal pair use `𝔽₄=𝔽₂[u]/(u²+u+1)`:
  `Tr(xȳ)` on the basis `1,u` has matrix `[[0,1],[1,0]]`, of determinant `1`.
  In the split matrix model the matrix units pair by `Tr(E_ij E_kl)=δ_jk δ_il`.
  Thus neither case introduces a factor `2` in the dual lattice.
- For `det T = 0` the factorization is not asserted: further Bruhat cells contribute.
- If the local integrals are taken with the local self-dual measures of §AL.0.3.1 instead of
  `N_n(O_v)` of volume one, the prefactor disappears, since the self-dual measure gives the
  quotient volume one (§AL.0.6.1); the factor `q^(−n²(g_X − 1))`
  belongs to the integral-volume-one normalization, and the two must not be mixed.
- With `n = 1`, `T = 0` and generic `s`, the full constant coefficient has both `s` and `−s`
  exponents. A single local Whittaker exponent gives a false adelic transformation law for it.
- Rational `α` preserves rational indices and has norm `1`; a general adelic `α` has neither
  property. In particular no global symbol `E_{ᵗᾱTα}` is formed in the latter case.

For each `v ∈ S`, nonsingular `T_v ∈ Herm_n(F_v,ω_{F_v})`, and a specified
`U_v`-fixed flat section, define the **ramified local Fourier factor**
`𝓦_v(T_v,g_v;z)`, `z=q_v^(−s)`, as the rational continuation of the local Whittaker
integral above from `Re s > n/2`. Prove rationality for every such section by the
local Bruhat integral, compatibility with linear combinations and refinement of `U_v`,
and the displayed local Levi covariance. Finite-dimensional level spaces admit a
nonzero common Laurent denominator; the factor is evaluated away from its zero locus,
or used as a rational function. A change of section scales the factor linearly; there
is no density-only formula independent of that section. The nonsingular global
factorization holds with these factors at `S` and the spherical factors elsewhere.
(Morris I, pp. 160–168, for rational section/intertwining families; FYZ §2.2,
equations (2.2)–(2.3), pp. 9–10, for the unfolded Whittaker integral and covariance.)
*Needs:* §7.2 continuation, §7.3 unfolding and local Levi covariance, SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3 (local induced spaces and functionals),
and ReductiveGroupsPartII RG2.4 and SmoothRepresentationsOfLocalGroups SR.4.4 (local unitary groups).

**Checks for ramified factors.**

- For `Φ_v=0`, the integral and its rational continuation are `0`; replacing the
  factor by an unqualified density polynomial would give a nonzero value in general.
- Replacing `Φ_v` by `2Φ_v` multiplies the factor by `2` at every regular parameter.
  Thus normalizing a global formula requires the local sections as data.
- For unramified `χ_v`, the spherical section, a self-dual rank-one lattice and `s=0`,
  the factor is `1−η_v(π_v)q_v⁻¹`; at a split place with `q_v=3` this is `2/3`.
  Section 7.5 proves this specialization from the density comparison.

### 7.4 Split Hermitian local densities

Let `F_v` be any nonarchimedean local field and `F′_v/F_v` an unramified quadratic
étale algebra, including `F_v × F_v`. There is no characteristic or residue-characteristic
restriction in this section. In its local formulas abbreviate `F=F_v` and `F′=F′_v`.
Fix a uniformizer `π`, put `q = #κ(F_v) ≥ 2`, and set
`η(π)=1` in the split case and `η(π)=−1` in the inert case. All lattices in the
polynomial statements are integral and nondegenerate. In the split case a Hermitian `O_{F′}`-lattice is a pair of
`O_F`-lattices `(L₁, L₂)` with an integral `O_F`-bilinear pairing perfect after `⊗ F`.
Define `L^∨ = (L₁^∨, L₂^∨)`, where `L₁^∨` is the lattice in `L₁ ⊗ F` pairing integrally with
`L₂`, and `L₂^∨` pairs integrally with `L₁`; these are cross-duals.
Define, for both cases, the representation density
`Den(M, L) := lim_N #Rep_{M,L}(O_F/π^N) / q^(N n(2m−n))` for ranks `m ≥ n`, with zero density
if no generic isometric embedding exists (and define it as zero for `m < n`). The expected
dimension `n(2m−n)` is used even when the generic fiber is empty. Put
`m(a; T) := ∏_{i=0}^{a−1} (1 − (η(π)q)^i T)`. For a finite-length torsion `O_{F′}`-module `T`, let
`ℓ′(T)` be its `O_{F′}`-length in the inert case, and half its underlying `O_F`-length
in the split case. Let `t′(T)` be `dim_{κ(F′)} T/πT` in the inert case and
`(dim_{κ(F)} T/πT)/2` in the split case. For arbitrary split
torsion modules these half-lengths may be half-integers. The Hermitian quotient `L^∨/L` has
equal lengths and types in its two components, so its half-length and half-type are integers.
For an integral lattice write `t′(L) := t′(L^∨/L)`; this is the type used in the overlattice sum.
Prove
hermitianDensity_split (Cho–Yamauchi formula, split and inert uniformly):

```text
(1)  Den(⟨1⟩^(n+j), ⟨1⟩^n) = ∏_{i=1}^{n} (1 − (η(π)q)^(−i) T)  at  T = (η(π)q)^(−j);
(2)  there is a unique Den(T, L) ∈ ℤ[T] with Den((η(π)q)^(−j), L) = Den(⟨1⟩^(n+j), L)/Den(⟨1⟩^(n+j), ⟨1⟩^n)
     for all j ≥ 0;
(3)  Den(T, L) = Σ_{L ⊆ L′ ⊆ L′^∨ ⊆ L^∨} T^(2ℓ′(L′/L)) m(t′(L′); T).
```

The auxiliary invariant API includes:

- Cross-duality is involutive on nondegenerate split lattices, and reverses lattice inclusion.
- Length is additive in short exact sequences; type is the residue dimension of the quotient
  by `π`. Both vanish on the zero torsion module, with the stated half-normalization in the
  split case.
- The weight polynomial satisfies `m(0;T)=1` and
  `m(a+1;T)=m(a;T)(1−(η(π)q)^aT)` for `a≥0`.

Every exponent `2ℓ′(L′/L)` is an integer, although `ℓ′(L′/L)` need not be. The denominator
in (2) is nonzero: each factor is `1 − (η(π)q)^(−i−j)` with `i+j ≥ 1` and `q > 1`.
The rank-zero products are `1`.

GeometryOfNumbersAndQuadraticArithmetic §3.2 supplies the inert case when the base field
has characteristic different from two, including dyadic residue fields. This section adds
the split case, the inert equal-characteristic-two case and their uniform comparison.
For the latter the primitive Gram differential is onto: matrix off-diagonal coordinates
are free and the diagonal uses the surjective trace of the unramified quadratic algebra,
including `𝔽_4 → 𝔽_2`. Saturation into finitely many integral overlattices then proves
stabilization and the same interpolation identity, without division by two. The normalized density polynomial has the following API:

- For self-dual `L`, `Den(T,L)=1`.
- The polynomial depends only on the Hermitian torsion module `L^∨/L`.
- It satisfies `Den(T,L) = (η(π)T)^(ℓ′(L^∨/L)) Den(1/T,L)` as a Laurent-polynomial
  identity; its degree is `ℓ′(L^∨/L)` and its constant term is `1`.

For the inert equal-characteristic-two branch, prove
finiteHermitianOverlattice_reciprocity. Let `Q=L^∨/L` with its nondegenerate
Hermitian linking pairing valued in `F′/O_{F′}`, and put `d=length_{O_{F′}} Q`.
For an isotropic submodule `N⊆N^⊥` write `a_N=dim_{κ(F′)}((N^⊥/N)/π(N^⊥/N))`.
Then the finite sum in (3), written on the discriminant module, satisfies

```text
Σ_{N⊆N^⊥⊆Q} T^(2 length N) m(a_N;T)
  = (−T)^d Σ_{N⊆N^⊥⊆Q} T^(−2 length N) m(a_N;1/T).
```

Its constant term is `1`: only `N=0` contributes to degree zero. This reciprocity
therefore gives exact degree `d` and leading coefficient `(−1)^d`.
This is an intermediate target here, proved by induction on the length filtration of
the linking module, counting isotropic subspaces in the residue Hermitian spaces and
using `length N + length N^⊥ = d`. The induction must compare coefficients of the
two finite sums, including submodules meeting successive filtration steps; invariance
under isomorphisms over one coefficient ring alone supplies no transfer between
characteristics. The residue counts are supplied by GeometryOfNumbersAndQuadraticArithmetic
§3.1, with its nontrivial quadratic involution and surjective trace, including at `q=2`.
Stabilization and interpolation above, followed
by this finite-sum identity, prove the functional equation in characteristic two.
The characteristic-different-from-two formula and functional equation are those of
Feng–Yun–Zhang, Theorem 2.3 and Remarks 2.4 and 2.6, pp. 11–13; the additional
finite-sum reciprocity target has the characteristic-two hypotheses just stated.

*Proof sketch.* As for quadratic forms, `Den(⟨1⟩^m, L)` is a sum over integral overlattices
`L′ ⊇ L` of `#(L′/L)^(−(m−n))` times the number of isometric embeddings of the reduction `L′ ⊗ k`
into `⟨1⟩^m ⊗ k`. In the split case the residue algebra is `k × k`, Hermitian spaces over it are
pairs of `k`-spaces with a pairing, and the embedding counts are products of counts of injective
linear maps, `q^(2mn−n²) ∏_{i=0}^{n+a−1} (1 − q^(i−m))` for a reduction with radical of rank `a`.
(Feng–Yun–Zhang, §§2.3–2.4, Definition 2.2 and Theorem 2.3 with proof, pp. 10–12; Remarks 2.4–2.6,
pp. 12–13; Li–Zhang, *Kudla–Rapoport cycles and derivatives of local densities*, §3.5,
Theorem 3.5.1, pp. 17–18, for the inert case.)

*Needs:* GeometryOfNumbersAndQuadraticArithmetic §§3.1–3.2 (finite-field embedding and
isotropic-frame counts, and the characteristic-different-from-two density theory);
Mathlib finite-field linear algebra; the finite-linking-module reciprocity target above.

**Checks.**

- For self-dual `L`, `Den(T, L) = 1`, `t′(L^∨/L) = 0` and
  `ℓ′(L^∨/L) = 0`; for the zero torsion module both invariants are zero.
- `m(0;T) = 1`, `m(1;T) = 1−T`, and
  `m(2;T) = (1−T)(1−η(π)qT)`. Thus the first two cases do not detect the inert
  sign, but the third does.
- For a rank-one lattice with Gram element `π^r`, `r > 0`, `t′(L^∨/L) = 1` and
  `ℓ′(L^∨/L) = r` in either case. A lattice with Gram element `π⁻¹`
  is not integral and has no quotient `L^∨/L`; it is excluded from these targets.
- In the split case `η(π) = 1`, so `m(a; T) = ∏_{i<a}(1 − q^i T)`, and the exponent `2ℓ′` equals the
  total `O_F`-length `ℓ(L′₁/L₁) + ℓ(L′₂/L₂)`, an integer.
- For `n = 1` and `L` of type `π^r` (split: `(O, π^r O)` with the product pairing; inert: `O_{F′}`
  with the form `π^r x ȳ`), formula (3) gives `Den(T, L) = Σ_{i=0}^{r} T^i` in the split case and
  `Σ_{i=0}^{r} (−T)^i` in the inert case; using the inert formula in the split case gives the
  wrong signs.
- In the split case `L = (O, πO)`, `L′ = (O,O)` is an integral self-dual overlattice.
  Here `ℓ(L′/L) = 1` and `ℓ′(L′/L) = 1/2`, so its term has exponent `1`, not `2`.
- With residue field `𝔽_2`, the split rank-one lattice `(O,πO)` has polynomial
  `1+T`, while the inert rank-one lattice with Gram element `π` has `1−T`.
  For the inert unit line the residue norm-one fibre has `3` elements and the trace
  takes values `Tr(0)=Tr(1)=0`, `Tr(u)=Tr(u+1)=1` for `u²+u+1=0`.
- For an inert cyclic linking module of length `1`, the reciprocity sum is `1−T`
  and `(−T)(1−T⁻¹)=1−T`. At length `2` it is `(1−T)+T²`, with reciprocal
  `T²(1−T⁻¹+T⁻²)=1−T+T²`; the extra term comes from the unique length-one
  isotropic submodule. The zero module gives `1` on both sides.
- For `Q=π⁻¹O_{F′}²/O_{F′}²` with linking form
  `(π⁻¹x,π⁻¹y)↦π⁻¹ x* y mod O_{F′}` over `𝔽₄/𝔽₂`, there are `3`
  isotropic lines. The sum is
  `(1−T)(1+2T)+3T²=1+T+T²`, equal to `T²(1+T⁻¹+T⁻²)`.
- For the rank-zero lattice the representation scheme has one point, and its density and
  normalized polynomial are both `1`; for `m < n` there is no generic embedding and density `0`.

### 7.5 Local Whittaker functions and densities

For odd-characteristic global data and an unramified `χ_v`, use the normalized spherical
section. Here `q=q_v`, `O_F=O_v` and `O_{F′}=O_{F′_v}` in the local formulas. Prove whittaker_eq_density: at that place, with `L` a Hermitian `O_{F′}`-lattice of rank
`n`, `T` the Gram matrix of an `O_{F′}`-basis of `L` and `θ` a generator of `ω_{O_F}`,

```text
W_{Tθ}(1, s, Φ_v) = L_{n,v}(s)⁻¹ · Den(q^(−2s), L),      L_{n,v}(s) = ∏_{i=1}^{n} (1 − η(π)^i q^(−i−2s))⁻¹.
```

Define the local Siegel–Weil adapter as follows. For `j≥0`, put `m=n+2j` and
`V_j=⟨1⟩^m` with self-dual lattice `O_{F′}^m`. Let `ψ_θ` be the conductor-zero
additive character `b↦ψ₀(Tr_{κ(v)/k} Res_v(bθ))`, so the character in the
Whittaker integral is `ψ_θ(−tr(Tb))`. Use the unitary oscillator of
MetaplecticAutomorphicForms §§2.5, 3.2a, 3.3 and 3.3b with splitting character
`χ_v|_{Fˣ}=η^m=η^n`; the other splitting character can be `1`, since the split
skew-Hermitian space has dimension `2n`. Define the map from the Schwartz space to local sections by
`φ↦(g↦(ω_{ψ_θ,χ_v}(g)φ)(0))`. Write localSiegelWeilSection for its value
`Φ_j(g)=(ω_{ψ_θ,χ_v}(g)1_{O_{F′}^{m×n}})(0)` on the integral lattice indicator.
Prove localSiegelWeilSection_spherical, with the following adapter API:

- Every image section has Levi covariance
  `Φ(m(a)g)=χ_v(det a)|det a|_{F′}^{m/2}Φ(g)` and is invariant under the
  Siegel unipotent on the left.
- The adapter is linear in `φ`, and evaluation at the identity is `φ(0)`.
- For the integral lattice indicator, `Φ_j` is hyperspecial-invariant on the right
  and `Φ_j(1)=1`.

Since `m/2=j+n/2`, these laws identify `Φ_j` with the normalized spherical
section in §7.2 at `s=j`. The operator for `w_n⁻¹` uses the positive Fourier kernel
for the trace pairing and fixes the self-dual lattice indicator, so no Weil scalar
remains in this unramified normalization. For a nonunitary unramified split character,
apply the unitary oscillator to its unitary part and twist this map by the absolute-value
character of `H_n≅GL_{2n}` extending the remaining Levi character; the same covariance
and spherical normalization follow. No nonunitary character is used as a unitary splitting.

Prove localSiegelWeilSection_gramLimit: for nonsingular integral `T`, inserting this
section into the Whittaker integral and integrating over
`π^(−N)Herm_n(O_F)` gives, for sufficiently large `N`,
`q^(N n²) vol{X∈O_{F′}^{m×n}: X*X≡T mod π^N}`. Here `X*` is conjugate transpose
and the matrix-coordinate lattice has volume `1`. This equals
`#Rep_{V_j,L}(O_F/π^N)/q^(N n(2m−n))`; its stabilized value is the density of §7.4.
(Feng–Yun–Zhang, §2.5, Lemma 2.7 and proof, pp. 13–14; Kudla–Rapoport,
§10, Proposition 10.1 and proof, pp. 37–38, for the characteristic-zero computation;
the local operator and finite Fourier calculation here retain their stated
odd-characteristic hypotheses.)

*Proof sketch.* Both sides are rational in `q^(−s)`, so it suffices to compare them at
`s = j ≥ 0`. There `L_{n,v}(j) = Den(⟨1⟩^(n+2j), ⟨1⟩^n)⁻¹` by 7.4(1), so the claim becomes
`W_{Tθ}(1, j, Φ_v) = Den(⟨1⟩^(n+2j), L)`. Apply the local Siegel–Weil adapter and
finite Fourier Gram-count limit above to the lattice indicator `1_{O_{F′}^{(n+2j)×n}}`.
The source rank is `n + 2j`, with `X = q^(−2j)`, not `n + j` with an
unchanged argument. (Feng–Yun–Zhang, §2.5, Lemma 2.7 and proof, pp. 13–14; Kudla–Rapoport,
*Special cycles on unitary Shimura varieties II: global theory*, §10, Proposition 10.1 and proof,
pp. 37–38 of arXiv:0912.3758v2, for the same computation over `ℚ_p`.)

*Needs:* Layers 7.2–7.4; MetaplecticAutomorphicForms §§2.5, 3.2a, 3.3 and 3.3b
(local operators, split comparison, unitary splittings and Hermitian normalizations);
the local Siegel–Weil adapter and Gram-count limit above;
SmoothRepresentationsOfLocalGroups §SR.4.4.

**Checks.**

- For self-dual `L`, `W_{Tθ}(1, s, Φ_v) = L_{n,v}(s)⁻¹`.
- At `s = 0` the identity reads `W_{Tθ}(1, 0) = Den(⟨1⟩^n, L)`, the classical representation
  density.
- In the split case, replacing `q^(−2s)` by `q^(−s)` would match the rank-`(n + j)` density at
  `s = j`, which is the wrong normalization for this section.
- For `n=1,j=0` in the split case and trivial `χ_v`, evaluation at `m(π,1)` gives
  `q^(-1/2)`, agreeing with the exponent `j+n/2=1/2`; at `j=1` it gives `q^(-3/2)`.
  In the inert case at `m(π)` the corresponding values are `χ_v(π)q⁻¹` and
  `χ_v(π)q⁻³`, since `|π|_{F′}=q⁻²`.
- The lattice indicator gives `Φ_j(1)=1`, the zero Schwartz function gives `0`,
  and twice the indicator gives `2`. Thus covariance alone does not normalize the section.
- For split `n=m=1`, `q=3` and `T=1`, the finite Gram count is
  `#(x,y∈O_F/π^N:xy=1)=2·3^(N−1)`; division by `3^N` gives `2/3`.
  For an inert unit line at `q=3`, the norm count is `4·3^(N−1)`, giving `4/3`.

### 7.6 The global coefficient formula of Feng–Yun–Zhang

For a chosen everywhere-unramified `χ` as in §7.1 and its normalized spherical section,
let `𝓔` be a vector bundle of rank `n` on `X′` and `a : 𝓔 → σ^*𝓔^∨` an injective Hermitian map,
with `𝓔^∨ = Hom(𝓔, ω_{X′})` (Serre duality, SchemeAndStackFoundations §3.3). Define
`Den(T, (𝓔, a)) := ∏_{v ∈ |X|} Den_v(T^(d_v), (𝓔_v, a_v))`, a finite product (almost every factor
is `1`), and `E_a(m(𝓔), s, Φ)` the coefficient of 7.3 attached to `(𝓔, a)` through a rational
trivialization of `𝓔` (independent of the choice). Prove fyz_globalCoefficient:

```text
E_a(m(𝓔), s, Φ) = χ(det 𝓔) · q^(−deg(𝓔)(s − n/2) − n² deg(ω_X)/2) · L_n(s)⁻¹ · Den(q^(−2s), (𝓔, a)),
```

with `L_n(s) = ∏_v L_{n,v}(s)` and `deg ω_X = 2g_X − 2`.

Degrees here are measured over the original `𝔽_q`, also for the constant or disconnected
double cover: `deg_{𝔽_q} ω_{X′} = 2 deg_{𝔽_q} ω_X`. If the local lattices are
`α_v O_{F′_v}^n`, the conventions are `deg_{𝔽_q} 𝓔 = −Σ_{v′} [κ(v′):𝔽_q] ord_{v′}(det α)`
and `χ(det 𝓔) = χ(det α)`, hence `|det α|_{F′} = q^(deg_{𝔽_q} 𝓔)`.

*Proof sketch.* Choose a rational trivialization of `𝓔`; then `a` becomes a nonsingular
`ω_F`-valued Hermitian matrix `T` and `𝓔` an element `m(α)` of the Levi. Apply the factorization
of 7.3, its local whittaker_levi at every place to extract `χ(det 𝓔)` and the degree factor,
and 7.5 at every place;
self-duality almost everywhere makes the product finite, and changes of trivialization cancel by
the product formula and the triviality of `χ` on `F′ˣ`. (Feng–Yun–Zhang, §2.6, equations
(2.10)–(2.12), Theorem 2.8 and proof, pp. 14–15.)

*Needs:* Layers 7.3–7.5; SchemeAndStackFoundations §3.3 (degrees of vector bundles and Serre
duality on curves); Layer 0.1.

**Checks.**

- At `g_X = 1` the canonical-degree factor is `1`.
- If every local lattice is self-dual, `Den(q^(−2s), (𝓔, a)) = 1`.
- The global substitution is `T^(d_v)` at a place of degree `d_v`; substituting `T` at every place
  gives the wrong `L`-factor and the wrong density.
- The dual uses `ω_{X′}`, of degree `n deg ω_{X′} − deg 𝓔` for `𝓔^∨`; the plain dual of degree
  `−deg 𝓔` would shift the exponent.
- For the constant cover, an `𝔽_{q²}`-degree-`d` line bundle has degree `2d` in this formula;
  its norm is `(q²)^d = q^(2d)`. The exact-constant degree used to describe `χ` in §7.1
  cannot replace this degree in the exponent.

For every finite-ramification inducing character, also prove the **general coefficient
formula with level data**. Keep a rational nonsingular index `T`, an adelic matrix
`α`, and the chosen local sections at `S` as part of the data; a vector bundle alone
forgets ramified-level information. Write `L_n^S(s)=∏_{v∉S}L_{n,v}(s)` and
`Den^S=∏_{v∉S}Den_v(q_v^(−2s),L_v)`, where the `L_v` have Gram matrix
`ᵗᾱ_vT_vα_v` after choosing a generator of `ω_{O_v}`. Then

```text
E_T(m(α),s,Φ) = q^(−n²(g_X−1)) χ(det ᾱ)⁻¹ |det α|_{F′}^(−s+n/2)
                · L_n^S(s)⁻¹ · Den^S · ∏_{v∈S} 𝓦_v(T′_v,1;q_v^(−s)),
T′_v = ᵗᾱ_v T_v α_v.
```

Prove this as an identity of rational functions, using §7.3 factorization and covariance,
§7.5 at `v∉S`, and the ramified factors at `S`. Enlarge `S` to include all nonintegral
or nonspherical local data. Products of the good density polynomials are finite, and
the good Euler product is continued by §§5.1–5.5: the quadratic-character
Euler product is `Z(X′,T)/Z(X,T)`, and the trivial character uses `Z(X,T)`.
At a ramified place changing the integral frame changes the section and its local factor
with it; the formula is invariant under this simultaneous change, and under rational
trivializations by automorphy and the product formula. No character value of an
unframed bundle is asserted in the ramified case. *Needs:* §§5.1–5.5, 7.1–7.3 and 7.5.

**Checks for the general coefficient formula.**

- If `S=∅`, `χ(det ᾱ)⁻¹=χ(det α)` since `χ` kills norms from `F′`; the formula
  becomes the displayed spherical formula with `deg 𝓔=log_q|det α|`.
- For `α=1` the character and determinant-norm factors are both `1`; scaling one
  bad local section by `2` multiplies both sides by `2`.
- Moving one unramified spherical place into `S` replaces its factor
  `L_{n,v}(s)⁻¹Den_v` by exactly that Whittaker integral, leaving the product unchanged.

### 7.7 Eisenstein constituents for split `GL₂`

As in §§7.1–7.3, `p ≠ 2`. Take the split cover `F′ = F × F` and `n = 1`, so that `H₁ ≅ GL₂` over
`F`; let `B = TN` be the upper triangular Borel subgroup with diagonal torus `T`, `Γ = GL₂(F)` and
`K = GL₂(Ô)`. Write `C^∞(Γ∖GL₂(𝔸))` for the `GL₂(𝔸)`-module, under right translation, of all
complex functions on `GL₂(𝔸)` that are left-invariant under `Γ` and right-invariant under some
compact open subgroup, with no condition on support or growth. Prove
eisensteinConstituent_automorphic: for every continuous character `μ = (μ₁, μ₂)` of
`T(F)∖T(𝔸) = C_F × C_F`, every irreducible subquotient of the smooth induced representation
`Ind_{B(𝔸)}^{GL₂(𝔸)} μ`, normalized or unnormalized, is isomorphic to a subquotient of
`C^∞(Γ∖GL₂(𝔸))`. Parameters at which the Eisenstein series has a pole, or at which the induced
representation is reducible, are included.

*Proof sketch.* Unnormalized induction of `μ` is normalized induction of `μδ_B^(−1/2)`, again a
character of `T(F)∖T(𝔸)` by the product formula, so let `I(μ)` denote normalized induction. Since
`C_F⁰ = ker(deg)` is compact (ArithmeticGaloisDuality §R02.3.2) and `deg` is surjective
(Layer 0.2), `|μ₁μ₂| = r^deg` for some `r > 0`. For `ν = r^(deg/2)`, `I(μ) = I(μ′) ⊗ (ν∘det)` with
`μ′ = (μ₁ν⁻¹, μ₂ν⁻¹)`, and multiplication by `ν∘det` is an isomorphism
`C^∞(Γ∖GL₂(𝔸)) ⊗ (ν∘det) ≅ C^∞(Γ∖GL₂(𝔸))`; so assume `μ₁μ₂` unitary. Then `|μ₁| = s^deg` and
`|μ₂| = s^(−deg)` for some `s > 0`, and `μ = μ⁰ζ₀` with `μ⁰ = (μ₁/|μ₁|, μ₂/|μ₂|)` unitary, where
`ζ ∈ ℂˣ` denotes the point of the fixed-centre parameter group `𝒯_T^{GL₂}` of §7.2 acting by
`diag(t₁, t₂) ↦ ζ^(deg t₂ − deg t₁)`, and `ζ₀ = s⁻¹`.

By the Iwasawa decomposition `GL₂(𝔸) = B(𝔸)K` (ReductiveGroupsPartII Layer RG2.4), restriction to
`K` identifies every `I(μ⁰ζ)` with one space `V_K`. The module `ℋ = ℂ[ζ^(±1)] ⊗ V_K` of
Laurent-polynomial families of sections is free over `ℂ[ζ^(±1)]` and stable under right
translation, and evaluation at `ζ₀` is an equivariant surjection `ℋ → I(μ)` with kernel
`(ζ − ζ₀)ℋ`. Let `π ≅ V₁/V₂` with `V₂ ⊂ V₁ ⊆ I(μ)` and choose `v ∈ V₁ ∖ V₂`, so that the
subrepresentation `⟨v⟩` generated by `v` maps onto `π`. Let `f ∈ V_K` be the flat section through
`v`, fixed with `v` by a compact open `U ⊆ K`, and `ℋ_f` the `ℂ[ζ^(±1)]`-span of its right
translates; evaluation at `ζ₀` maps `ℋ_f` onto `⟨v⟩` with kernel `ℋ_f ∩ (ζ − ζ₀)ℋ`. Cuspidal
Eisenstein rational continuation (§7.2, for `P = B`, the cuspidal datum `μ⁰` and the parameter
group `𝒯_T^{GL₂}`) gives a nonzero Laurent polynomial `D` with `D(ζ)E_B(x, f_ζ)` a Laurent
polynomial for every `x`; let `m` be its order at `ζ₀`. Since `E_B(x, (R_g h)_ζ) = E_B(xg, h_ζ)`,
for every `h ∈ ℋ_f` and every `x` the function `E_B(x, h_ζ)` has a pole of order at most `m` at
`ζ₀`.

Let `e_j(h)(x)` be the coefficient of `(ζ − ζ₀)^j` in the Laurent expansion of `E_B(x, h_ζ)` at
`ζ₀`. Each `e_j(h)` lies in `C^∞(Γ∖GL₂(𝔸))`, since left `Γ`-invariance holds as an identity of
rational functions and `h` is fixed by a compact open subgroup, and
`Ψ = (e_{−m}, …, e_1) : ℋ_f → C^∞(Γ∖GL₂(𝔸))^{m+2}` is equivariant. If `Ψ(h) = 0`, then
`E_B(x, h_ζ) = O((ζ − ζ₀)²)` for every `x`, hence so is its constant term along `B`, a finite
weighted sum of values as in §6.3. By the constant-term formula of §7.2 this constant term at `x`
is `a(ζ) + b(ζ)`, with `a(ζ) = h_ζ(x)` and `b(ζ) = (M(w, μ⁰, ζ)h_ζ)(x)`, and the two terms
transform on the left under `T(𝔸)` by `μ⁰ζδ_B^(1/2)` and by `w(μ⁰ζ)δ_B^(1/2)`. Choose
`t = diag(t₁, t₂) ∈ T(𝔸)` with `deg t₂ − deg t₁ = 1` (Layer 0.2) and put `α = μ⁰(t)` and
`β = (wμ⁰)(t)`. Evaluating at `x` and at `tx`, and dividing by `δ_B^(1/2)(t)`, gives
`a + b = O((ζ − ζ₀)²)` and `αζa + βζ⁻¹b = O((ζ − ζ₀)²)`, hence
`(βζ⁻¹ − αζ)a = O((ζ − ζ₀)²)`. The factor `βζ⁻¹ − αζ` vanishes at `ζ₀` to order at most one, its
derivative being `−2α` wherever it vanishes, so `h_ζ(x) = O(ζ − ζ₀)` for every `x`. On `K`, where
a basis of `V_K` does not depend on `ζ`, this gives `h ∈ (ζ − ζ₀)ℋ`. Hence
`ker Ψ ⊆ ℋ_f ∩ (ζ − ζ₀)ℋ`, and `⟨v⟩`, hence `π`, is a quotient of the submodule `Ψ(ℋ_f)` of
`X^{m+2}`, `X = C^∞(Γ∖GL₂(𝔸))`. If a submodule `A ⊆ X^{m+2}` maps onto the irreducible `π`, the
least `j` for which `A ∩ X^j` maps onto `π` exhibits `π` as a quotient of a submodule of
`X^j/X^{j−1} ≅ X`.

*Needs:* §7.2 (cuspidal Eisenstein rational continuation and the constant-term formula); §6.3;
Layer 0.2; ArithmeticGaloisDuality §R02.3.2; ReductiveGroupsPartII Layer RG2.4.

**Checks.**

- For `μ = (|·|^(−1/2), |·|^(1/2))`, `μδ_B^(1/2) = 1`, so the constant functions lie in `I(μ)`;
  the constituent `1∘det` is realized by the constant functions of `C^∞(Γ∖GL₂(𝔸))`, which are
  not cuspidal (§6.3, Checks), so cusp forms alone do not realize every constituent.
- For `μ⁰ = 1`, `βζ⁻¹ − αζ = ζ⁻¹ − ζ` vanishes at `ζ₀ = ±1` with derivative `−2`. There the
  exponents `μ⁰ζ` and `w(μ⁰ζ)` coincide, and the realization uses one Laurent coefficient more
  than at a point where they differ.
- For `μ₁ = μ₂ = |·|^σ` with `σ` real, the reduction takes `ν = |·|^σ` and `μ′ = (1, 1)`.
- The pole order `m` depends on the level `U` of `v`; no bound uniform in the level is used.

### Examples

For `n = 1`, `X = ℙ¹`, `F′ = F × F` and `(𝓔, a)` self-dual, the formula reads
`E_a = χ(det 𝓔) q^(−deg(𝓔)(s − 1/2) + 1) ∏_v (1 − q_v^(−1−2s))`.

### Dependencies

Layers 0, 5 (§§5.1–5.5) and 6; §4.11; ArithmeticGaloisDuality §R02.3.2;
AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1 and AL.0.6.1;
ReductiveGroupsPartII Layers RG2.3–RG2.4; SmoothRepresentationsOfLocalGroups
§§SR.2.1–SR.2.3, SR.4.1 and SR.4.4;
GeometryOfNumbersAndQuadraticArithmetic §§3.1–3.2; MetaplecticAutomorphicForms §§2.5, 3.2a, 3.3 and 3.3b; SchemeAndStackFoundations
§§2.11, 3.3 and 3.6; Tau Ceti `Divisor.conorm`, `Divisor.conorm_principal` and
`Divisor.conormClassGroup`.

## Worked examples

Each example fixes a convention or a hypothesis that a plausible wrong formalisation would get
wrong; each is a test of the layers cited.

1. **The rational function field** `F = 𝔽_q(t)` (Layers 0, 2, 5). `k̃ = 𝔽_q`, `g = 0`, `h = 1`;
   `N_r = q^r + 1` (the `q` places `t = a` and `∞`, plus higher-degree places counted with their
   degrees); `Z = 1/((1 − T)(1 − qT))`, `L = 1`; for `ω = dt`, `(ω) = −2∞` and
   `μ_ω(∏_v O_v) = q`; the finite-chart polynomial ring alone sees only `q` of the `q + 1` places of
   degree one. For `m ≥ 0`, `L(m∞)` has basis `1,t,…,t^m`; `L(−∞) = 0`. At infinity choose
   `u = t⁻¹`, giving completion `𝔽_q((u))` and `dt = −u⁻² du`. Its valuation degree is `1`
   on the uniformizer idele and Yu degree `−1`.
2. **An elliptic function field over `𝔽_5`** (Layers 1, 5). `y² = x³ + x + 1`: the discriminant is
   `−16·31 ≡ 4` modulo `5`, so the curve is smooth of genus one. The affine fibres over
   `x = 0, 1, 2, 3, 4` contain `2, 0, 2, 2, 2` points (`x³ + x + 1 = 1, 3, 1, 1, 4` and the squares
   modulo `5` are `0, 1, 4`); with the point at infinity, `N_1 = 9`. Hence `a_1 = 9 − 6 = 3`,
   `L = 1 + 3T + 5T²`, `h = 9`, and the Newton data of 5.6 with `N_1 = 9` have this unique solution.
   The invariants of `D = 0` relative to `k[x]` are `(0, −2)`;
   `L(2O) = span(1,x)` and `L(3O) = span(1,x,y)`. At `O` use `u = −x/y`, with
   `ord_O x = −2`, `ord_O y = −3`, so `F_O ≃ 𝔽_5((u))`. The invariant differential
   `dx/(2y)` has order zero; its self-dual integral volume is `1`. The place degree is `1`.
3. **Its constant extension to `𝔽_{25}`** (Layer 5.5). With `α + β = −3` and `αβ = 5`,
   `α² + β² = −1`, so `N_2 = 25 + 1 + 1 = 27` and `L_{F·𝔽_{25}} = 1 + T + 25T²`; equivalently
   `L(T)L(−T) = (1 + 5T²)² − 9T² = 1 + T² + 25T⁴`.
   Independently enumerate `x,y ∈ 𝔽_5[u]/(u²−2)`: thirteen `x` values have two solutions
   and twelve have none, giving `26` affine points and `O`, hence `27`. Base change preserves
   the displayed RR bases; `O` has completion `𝔽_{25}((−x/y))` and degree `1` over
   `𝔽_{25}`, or degree `2` over the original `𝔽_5`. Counts use the former exact constants.
4. **A wild cover over `𝔽_3`** (Layers 3, 5). `y³ − y = t^(−2)` over `𝔽_3(t)`: one totally ramified
   place over `t = 0` with conductor `3·[0]` and different `6·[0]`; at `t = 1` and `t = 2` the
   right side is `1` and `y³ − y − 1` has no root in `𝔽_3`, so no rational point lies there; over
   `∞` the residue equation `y³ − y = 0` splits, giving three rational places. Hence `N_1 = 4`,
   `g = 1`, `a_1 = 4 − 4 = 0` and `L = 1 + 3T²`. A tame Riemann–Hurwitz count (different exponent
   `e − 1 = 2`) would give `2g − 2 = 3(−2) + 2 = −4`, which is impossible; the wild exponent `6`
   gives `2g − 2 = −6 + 6 = 0`. Write `z = t⁻¹` and `O` for the place over `t = 0`.
   The equation is `z² = y³−y`, so `ord_O y = −2`, `ord_O z = −3` and
   `L(3O) = span(1,y,z)`. Relative to `𝔽_3[z]` the invariants of `D = 0` are `(0,−1,−2)`.
   Choose `π = y/z = ty` at `O`, giving completion `𝔽_3((π))` and place degree `1`.
   At each of the three places over infinity, `t⁻¹` is a uniformizer and the residue of `y`
   is respectively `0,1,2`. These are distinct projective places, each of degree `1`.

## Downstream consumers

- **GlobalShtukasAndFunctionFieldLanglands**: divisor classes and Picard points (§0.3), the
  divisor-lattice volumes for the self-dual measure (§2.2), the zeta function (§§5.1 and 5.3),
  degree-sensitive Chebotarev (§5.8), and the adelic points, automorphic function modules,
  constant terms, cusp modules and Harder's finiteness theorem (§§6.1–6.4), for V. Lafforgue's
  excursion construction.
- **GlobalShtukasAndFunctionFieldLanglandsPartII**: degree-sensitive Chebotarev (§5.8) and the
  cusp modules, Harder finiteness, integral coefficient models and the unramified Hecke action
  with its Satake normalization (§§6.2–6.6).
- **FunctionFieldArithmeticPartII**: the conventions of §0.1, the completed adelic divisor
  lattices of §2.1, the equal-characteristic local Artin and norm-quotient comparisons of
  §§4.1–4.2 and 4.5, the ray characters, rigidified Picard objects and finite covers of
  §§4.5–4.10, and the quadratic character `η_{E/F}` of §4.11, which its §10.14 takes at the
  function field of a double cover.
- **ExoticMonoidalStructuresAndAbstractAutomorphicity**: §§0.1–0.3 and 2.1–2.3, the ray
  geometry of §§4.8–4.10, degree-sensitive Chebotarev (§5.8) and the adelic points and
  automorphic function modules of §§6.1–6.4. Its §8.5 uses the generation of `SL₂(𝔸)` (§6.8)
  and the determinant pushforward (§6.9), its §10.5 the automorphy of Eisenstein constituents
  (§7.7), and its §11.1 the rational theta characteristic (§0.4).
- **DrinfeldModulesAndTModulesPartII**: the global function fields and curve arithmetic of
  Layers 0–5, which its scope section takes from this roadmap.
- **CountingBundlesAndHallAlgebrasOfCurves**: degree-one divisors and Picard points (§§0.2–0.3)
  and the zeta functions and `L`-polynomials of §§5.1–5.4.
- **CurvesOverFiniteFields**: Layer 5 (§§5.1 and 5.3–5.6), including the predicate
  `IsLPolynomialData` and the uniqueness lemma IsLPolynomialData.unique of §5.6 for virtual
  point counts.
- **AbelianVarietiesOverFiniteFields** (§§5.3–5.4) and **HyperellipticCurves** (§§5.1, 5.3 and
  5.6): the zeta functions, point counts and `L`-polynomials of Layer 5.
- **GlobalGaloisDeformationsPartII**: degree-sensitive Chebotarev (§5.8).

## Scope and ownership

AlgebraicCurves owns places, divisors, `L(D)`, Weil differentials and Riemann–Roch, completions
and local expansions at a place, extensions of function fields with their ramification, the
different and Riemann–Hurwitz, constant-field extensions, Kummer and Artin–Schreier covers with
their genus formulas, and the curve/function-field dictionary. Its scope section names zeta
functions and the arithmetic of finite constant fields as the subject of a separate roadmap that
consumes it; this is that roadmap. The divisor-degree formula and product formula are
consumed from `TauCeti.Divisor.degree` and `TauCeti.Divisor.degree_principal`; the
chosen-generator comparison with Mathlib's `FunctionField` is AlgebraicCurves Layer 0.
Neither is a separate target here.
It starts from AlgebraicCurves Layers 0–12 and the finiteness of `Cl⁰(F)` over a finite constant
field (AlgebraicCurves Layer 5; Stichtenoth, §5.1, Definition 5.1.2 and Proposition 5.1.3,
p. 186), and plans nothing those layers state. In particular, finite
exact constants are supplied by `TauCeti.IsFunctionField.finiteDimensional_algebraicClosure`,
`TauCeti.isIntegrallyClosedIn_algebraicClosure` and `TauCeti.IsFunctionField.algebraicClosure`
in `TauCeti/FieldTheory/FunctionField/ConstantField.lean`. For example, the exact constants of
`𝔽_q(t)` are `𝔽_q`, whereas `𝔽_{q²}(t)` viewed over `𝔽_q` has `dim_{𝔽_q} L(0) = 2` and must
be viewed over `𝔽_{q²}` for the geometrically connected curve dictionary. Constant extensions,
including the perfect-field hypotheses and the inseparable genus-drop warning, are consumed from
AlgebraicCurves Layer 8. The one-pole Artin–Schreier genus and different are also supplied there
(Layer 10), implemented by
`TauCeti.two_mul_genus_eq_of_exists_reduced_artinSchreier_pole_ratFunc` in
`TauCeti/FieldTheory/FunctionField/ArtinSchreier/Genus.lean`; §3.3 adds the comparison with Witt
classes and their localization maps.

This roadmap owns:

- the conventions for finite exact constants, valuation and idele degrees, and arithmetic
  versus geometric Frobenius (Layer 0);
- the reduced-basis description of `L(D)` relative to a polynomial subring `k[x] ⊆ F`, and CM
  fields and generalized CM types relative to the place at infinity of `k(x)` (Layer 1);
- divisor lattices in the completed adeles, their volumes for the self-dual measure of
  AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 and the Fourier transforms of their indicators
  (Layer 2);
- Artin–Schreier–Witt theory of fields of characteristic `p` and reduced representatives over
  `k((T))` (Layer 3);
- the torsion of Lubin–Tate formal modules in equal characteristic, its ramification and the
  action of the local Artin map on it, `p`-primary local existence, local
  Kronecker–Weber and injectivity of the local Artin map in equal characteristic, the
  Schmid–Witt symbol and the Artin–Schreier–Witt conductor formula; affineness over the
  ordinary Picard scheme and the additional structure assertions for rigidified Picard
  spaces, Rosenlicht's perfect-field universal property at a fixed modulus, and the extension
  of the supplied rank-one Lang-cover dictionary to arbitrary finite abelian groups; Hecke
  characters of a function field and the quadratic character of a quadratic étale algebra over it
  (Layer 4);
- the zeta function and `L`-polynomial of a function field over `𝔽_q`, their Riemann–Roch
  properties, their comparison with the scheme-theoretic zeta function, recovery from `g` point
  counts, finite-coefficient `L`-functions of local systems, Hecke `L`-series of function fields
  with the Dirichlet `L`-series of `𝔽_q[t]`, and quantitative degree-sensitive Chebotarev with an
  explicit error term (Layer 5);
- adelic points of affine groups over a function field, the automorphic and parabolic quotients
  with the invariant measures on `G(K)∖G(𝔸)`, `G(K)∖G(𝔸)/Z(𝔸)` and `X_P`, relative constant terms
  and cuspidality on parabolic quotients, automorphic function modules with coefficients in a
  `ℤ[1/p]`-algebra, constant terms, cusp modules, Harder's finiteness theorem, integral
  coefficient models, the global unramified Hecke action and Yu's degree-zero nonvanishing
  (Layer 6);
- inducing characters with their unramified obstruction and finite ramification, unitary
  Eisenstein continuation from all parabolics and discrete data, the Siegel series and its
  Hermitian Fourier coefficients, split Hermitian local densities, the local Whittaker–density
  identity and the Feng–Yun–Zhang global coefficient formula (Layer 7).

It leaves the following to the roadmaps that state them, and states none of them again:

- **ArithmeticGaloisDuality**, §R02.3.2, *Function-field places, ideles and `S`-units*: the
  idele group `J_F`, the idele class group `C_F`, the
  valuation degree `deg`, F. K. Schmidt's degree-surjectivity theorem, compactness of the
  degree-zero idele classes and the splitting `C_F ≅ ker(deg) × ℤ`, `S`-units and
  `S`-class groups; *The class formation of a global function field*: the Brauer sequence, the
  class formation, the reciprocity isomorphisms `C_F/N_{L/F}C_L ≅ Gal(L/F)^ab` compatible with
  local reciprocity, the description of norm groups as the open subgroups of finite index, and the
  `S`-version with cokernel `Ẑ/ℤ`.
- **AutomorphicLFunctionsAndLocalFactors**, Layer AL.0, §AL.0.6.1 *Curve additive analysis* (the
  completion-valued adeles `𝔸_K` with their topology, the identification of `𝔸_Kˣ` with the
  ideles above, the valuation-divisor map with kernel `∏_v O_vˣ` and quotient `Pic(X)`, the
  discrete cocompact diagonal with quotient volume `q^(g−1)` for local integral volume one,
  compact rational unipotent quotients with integration in stages, the residue character of a
  differential with its conductor, self-dual measures and Poisson summation, the comparison of the
  self-dual measures with the integral ones and quotient volume, and their compatibility with
  `ω ↦ fω`); §AL.0.3.1 *The local Schwartz–Bruhat space `S(F)`, its `F^×`-action and tempered
  distributions* (in positive characteristic: the conductor `ν(ψ)` with `ν(ψ_b) = ν(ψ) + ord b`,
  the lattice duality `(P^m)^∨ = P^(−ν−m)` and the self-dual volume `vol(O) = q^(−ν/2)`);
  §§AL.0.1.7–AL.0.1.8 *Fourier transform of a subgroup indicator* and *Fourier transform of a
  coset indicator*; §AL.R.3 *Restricted tensor realizations* (the complex `GLₙ` automorphic spaces compared in §6.2);
  Layer AL.3: §AL.3.10.2 *Rank-one unramified reciprocity* (the zero-modulus Picard and
  Lang-cover comparison, including the constant-field direction); §AL.3.10.4 *Ramified rank-one
  curve reciprocity* (the finite-field generalized Picard objects for every effective modulus,
  ray-class comparison, Abel and Lang maps, finite-cover comparison and rank-one character
  dictionary with least conductor); §AL.3.4.1 *The `GL(n)` cuspidal Fourier expansion*,
  §AL.3.4.2 *Global Whittaker factorization* and §AL.3.14.1 *Spherical Whittaker normalization
  at nonzero conductor*; and §AL.3.10.3 *Function-field local factors, multiplicity one and
  converse theorem*.
- **ArithmeticGaloisRepresentations**: §2.5 *Local factors* (`GaloisRep.localEulerFactor` on
  inertia invariants, for any coefficient field); §3.7 *Computations and Artin–Schreier characters* (break `m`,
  Swan conductor `m`, Artin conductor `m + 1`, different exponent `(p − 1)(m + 1)`); §5.13
  *Function fields over finite fields* (restricted-ramification groups and Frobenius, the curve
  point-counting input, Chebotarev for function fields including enlarged constant fields, with
  the degree-`n` Frobenius count `π_B(n)` and its vanishing outside the compatible degrees,
  profinite Frobenius density and recognition of semisimple representations by Frobenius
  characteristic polynomials); §1.8 Brauer–Nesbitt.
- **DeligneWeightsAndPurity**: §1.6 (the Weil estimate for curves through the Jacobian and
  `Z(C, t) = P^rev_{π_J}(t)/((1 − t)(1 − qt))`) and §1.9 (base extension).
  Its §3.7 supplies the Haar-null density-zero consequence of the degree-refined
  Chebotarev theorem in ArithmeticGaloisRepresentations §5.13; §5.8 here adds an explicit
  error estimate with the same constant-field Frobenius congruence and main term.
- **WeilConjectures**: §1.16 *A curve numerator before root bounds* and §5.20
  *Recurrences and Newton recovery*.
- **SchemeAndStackFoundations**: §2.16 *Tsen's theorem, `𝔾_m` on curves and proper
  hypercoverings*, §3.3 *Degrees of vector bundles, Riemann–Roch and Serre duality on curves*,
  §3.6 *Picard torsors of a curve without a rational point and rational divisor classes*, and
  §5.11 *The Weil bound via surfaces*.
- **AutomorphicSpectralTheory**: §§1.11–1.13 (function-field `GLₙ` character tori, spherical
  sections and induction normalization), §§2.15–2.16 (intertwiners), §§4.11–4.17
  (discrete and residual data). These are its everywhere-unramified `GLₙ` branch; they do not
  supply the unitary-group Eisenstein theory of Layer 7.
- **LubinTateFormalModulesAndQuasiCanonicalLifts**: §§0.1–0.2 (formal modules with their
  tangent-compatible coefficient actions, and their adic points), §§1.1–1.4 (Lubin–Tate
  series, interpolation, the Lubin–Tate formal module and its coordinate independence, over
  every discrete valuation ring with finite residue field, so in equal characteristic too)
  and §§2.1–2.5 (torsion, division fields, the Lubin–Tate character and its comparison with
  local reciprocity, over finite extensions of `ℚ_p`). Section 4.1 adds the
  equal-characteristic torsion, ramification and reciprocity on these same carriers.
- **ClassFieldTheory** (Tau Ceti): class formations and Tate's theorem (Layers 1–4), local
  invariants (Layer 5), the local class formation, finite and absolute reciprocity and
  conductors (Layers 6–7) and the prime-to-`p` local existence theorem of Layer 8. Its scope
  section excludes Lubin–Tate theory, Artin–Schreier–Witt theory and `p`-primary existence in
  equal characteristic; those are Layers 3–4 here. Its §7.2 supplies the norm character of a
  quadratic étale algebra over a local field, from which §4.11 builds the quadratic character of
  a function field.
- **Already in the library**: the lower and upper ramification groups, Herbrand functions,
  Herbrand's theorem for quotients, Hasse–Arf and the upper-numbering form of the norm-group
  conductor are proved in the pinned Tau Ceti for every nonarchimedean local field, equal
  characteristic included (exact names under *From Tau Ceti*). Unit-filtration reciprocity
  follows from these and ClassFieldTheory Layers 6–7 (§4.2) and is not a target here. So
  are the absolute local Artin map, norm subgroups of abelian layers with their uniqueness and
  index, and the conductor exponent of a finite separable extension as an attained minimum,
  in every characteristic, and local existence and injectivity of the Artin map in
  characteristic zero. The conductor of the class field of an open subgroup `H` of finite
  index is therefore the least `n` with `U^(n) ⊆ H` once §4.2 supplies that class field, and
  is not a target here. Homomorphisms and isomorphisms of one-dimensional formal group laws
  and their points in topologically nilpotent elements are also in the pinned Tau Ceti.
- **ReductiveGroups**: §7.3 parabolic subgroups over a field and their Levi decompositions.
  **ReductiveGroupsPartII**: §RG2.3.7 Lang's theorem, Layer RG2.4 Iwasawa and Cartan
  decompositions. **SmoothRepresentationsOfLocalGroups**: §SR.4.1 the Satake transform and
  isomorphism, §SR.4.4 unramified unitary groups. **AdelicAlgebraicGroups** Layer 0
  restricted products of Haar measures (stated for countable families of second countable
  locally compact groups, so it applies to function fields unchanged).
- **GeometryOfNumbersAndQuadraticArithmetic**, §3.2: Hermitian local densities, the normalized
  Siegel polynomial and the Cho–Yamauchi overlattice formula over an unramified quadratic field
  extension of a nonarchimedean local field of characteristic other than two; §3.1 supplies
  finite-field Hermitian embedding and isotropic-frame counts, including in characteristic two.

The adelic points of an affine group over a function field (§6.1) are built here because
AdelicAlgebraicGroups Layer 1 is written for number fields only, and so are the automorphic and
parabolic quotients of §6.10, which AdelicAlgebraicGroups §2.3 states over number fields. The
split and inert equal-characteristic-two cases of Hermitian
local density (§7.4) are built here because GeometryOfNumbersAndQuadraticArithmetic §3.2
supplies the inert case over base fields of characteristic different from two, including
dyadic residue fields.

RelativeJacobiansAndIntegralCurveModels §§1.3–1.5 supplies the finite-flat rigidified
Picard sheaf, unit sequence, smooth representing algebraic space and universal rigidified
family, and its §1.8 the theorem that a separated smooth locally finite-type group algebraic
space over a Dedekind base, a field included, is a scheme. Section 4.6 specializes these
objects to perfect-field curves and proves what they do not state: the forgetful map to the
ordinary Picard scheme is affine (which gives the separatedness that §1.8 requires),
geometric connectedness of the components, the torsor structure, the dimension and the
forgetful-map compatibilities; §4.7 proves Rosenlicht's fixed-modulus
universal property over every perfect field. AutomorphicLFunctionsAndLocalFactors §AL.3.10.4
*Ramified rank-one curve reciprocity* supplies the finite-field generalized Picard objects,
ray-class comparison, Abel and Lang maps and finite-character dictionary with least modulus.
Sections 4.5 and 4.8–4.10 consume those constructions, specify coordinate conventions and
extend the rank-one dictionary to arbitrary finite abelian groups. ArithmeticGaloisDuality
§R02.3.2 supplies the compatible finite Artin maps and constant-field projection.

## Exact supplier contracts

### From Mathlib

`WittVector`, `WittVector.frobenius`, `WittVector.verschiebung`, `WittVector.truncate`,
`WittVector.teichmuller`, `WittVector.map`, `TruncatedWittVector`, `TruncatedWittVector.out`;
`Algebra.trace`; `PowerSeries`, `Polynomial`, `Polynomial.reverse`; `RestrictedProduct`
and `RestrictedProduct.unitsEquiv`; `Valuation.Completion`; `LaurentSeries` and
`LaurentSeries.ratfuncAdicComplRingEquiv`; `FormalGroup` (one-dimensional formal group laws;
commutativity is a separate hypothesis); `Field.absoluteGaloisGroup`; `IsIntegrallyClosedIn`,
`algebraicClosure`; `MeasureTheory.Measure.haar`; `Algebra.trace_surjective`
(`Mathlib/RingTheory/Trace/Basic.lean`, for a finite-dimensional separable field extension);
`AlgebraicClosure`, `spectralNorm` and `spectralNorm_unique_field_norm_ext`
(`Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`, §1.3) and `ContinuousMonoidHom` (§4.11).

### From Tau Ceti

`TauCeti.IsFunctionField` (an explicit proposition, not a class);
`TauCeti.IsFunctionField.finiteDimensional_algebraicClosure`,
`TauCeti.isIntegrallyClosedIn_algebraicClosure`, `TauCeti.IsFunctionField.algebraicClosure` and
`TauCeti.IsFunctionField.exists_intermediateField_isIntegrallyClosedIn` (passage to finite exact
constants); `TauCeti.Place`, `TauCeti.Place.degree`, `TauCeti.Place.one_le_degree_of_isFunctionField`;
`TauCeti.Divisor := WeilDivisor (Place k F)`, `TauCeti.Divisor.degree`,
`TauCeti.Divisor.principal`, `TauCeti.Divisor.degree_principal`, `TauCeti.Divisor.dim`;
`TauCeti.Divisor.degree_eq_zero_iff` (`TauCeti/FieldTheory/FunctionField/Divisor/Basic.lean`,
for an effective divisor and an explicit function-field hypothesis);
`TauCeti.riemannRochSpace`; `TauCeti.genus`; `TauCeti.Divisor.finite_setOf_nonneg_degree_le`,
`TauCeti.Divisor.finite_ker_degreeClass`, `TauCeti.Divisor.classNumber`,
`TauCeti.Divisor.classNumber_pos`; `TauCeti.weilDifferentialSpace`,
`TauCeti.degree_weilDifferentialDivisor` (a nonzero Weil differential over exact constants has
divisor degree `2g − 2`); `TauCeti.ReductiveAffineGroupSchemeCat`; and `AlgHom.convGroupOfSemiring`
(`TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`: for a Hopf algebra `H` over `R` and a
commutative `R`-algebra `A`, the convolution points `WithConv (H →ₐ[R] A)` form a group).
Tau Ceti also has `TauCeti.Place.Completion := P.valuation.Completion` with
`completionEmbedding`, the AlgebraicCurves Layer 5 completion target, and the AlgebraicCurves
Layer 9 expansions at a place `P` of any degree: in
`TauCeti/FieldTheory/FunctionField/Place/Expansion/Laurent/CoefficientField.lean`,
`TauCeti.Place.completionEquivLaurentSeriesOfSection`, the ring isomorphism
`P.Completion ≃+* LaurentSeries P.ResidueField` determined by a coefficient-field section of the
completed valuation ring lifting the residue map and a uniformizer sent to `T`, which preserves
the valuation (`TauCeti.Place.valuation_completionEquivLaurentSeriesOfSection`), and
`TauCeti.Place.completionEquivLaurentSeriesResidueField`, a `k`-algebra isomorphism under
`[Algebra.IsSeparable k P.ResidueField]`, which holds over a finite (perfect) `k`; in
`TauCeti/FieldTheory/FunctionField/Place/Expansion/CoefficientField.lean`, their integral forms
`TauCeti.Place.completionIntegersEquivPowerSeriesOfSection` and
`TauCeti.Place.completionIntegersEquivPowerSeriesResidueField` onto
`PowerSeries P.ResidueField`. The older `TauCeti.Place.completionIntegersEquivPowerSeries` is the
rational-place case, onto `PowerSeries k`. This roadmap uses those names.

The point topology on adelic and local points is pinned in
`TauCeti/Topology/Algebra/PointTopology/`, for every topological coefficient algebra `R`:
`TauCeti.PointTopology.instTopologicalSpaceWithConv` (`Basic.lean`), the coarsest topology on
`WithConv (A →ₐ[k] R)` making every evaluation continuous;
`TauCeti.PointTopology.isTopologicalGroup` (`Group.lean`), the convolution points of a Hopf
algebra form a topological group when `R` is a topological semiring;
`BialgHom.continuous_mapDomain` (`Group.lean`), a bialgebra map induces a continuous
homomorphism of points; `TauCeti.PointTopology.instLocallyCompactSpaceWithConv`
(`Separation.lean`), the points of a finite-type algebra over a locally compact `T1`
topological ring are locally compact; and `TauCeti.PointTopology.tensorProductHomeomorph`
(`Functoriality.lean`), the points of `A ⊗[k] B` are homeomorphic to the product of the point
spaces.

Repartitions are pinned in `TauCeti/FieldTheory/FunctionField/Repartition/`, the implementation
of AlgebraicCurves Layers 4–5 consumed by §2.1. In `Basic.lean`: `TauCeti.repartitionSpace k F`,
the repartitions `A_F` inside `Place k F → F`; `TauCeti.adeleFiltration D`, the subspace
`A_F(D)` cut out by `P.valuation (a P) ≤ exp (D P)` at every place (so `0 ∈ A_F(D)` for every
`D`); and `TauCeti.diagonalRepartitions k F`, the constant families. In `IndexOfSpecialty.lean`:
`TauCeti.finrank_quotient_repartitionSpace`, for a function field with
`IsIntegrallyClosedIn k F`, the `k`-dimension of `A_F ⧸ (A_F(D) + F)` is
`TauCeti.Divisor.indexOfSpecialty D = ℓ(D) − deg D − 1 + g` (defined in `RiemannRoch/Genus.lean`).
In `FiniteAdele.lean`, for a Dedekind `k`-algebra `R` with fraction field `F`:
`TauCeti.repartitionToFiniteAdeles`, the additive map from repartitions to the finite adeles of
`R`, and `TauCeti.denseRange_repartitionToFiniteAdeles`, its range is dense. In `Quotient.lean`:
`TauCeti.adeleFiltrationQuotientEquiv`, for divisors `D`, `E` agreeing away from a place `P`, the
`k`-linear isomorphism of `A_F(E) ⧸ A_F(D)` with the local quotient
`𝔪_P^(−E P) ⧸ 𝔪_P^(−D P)`. In `Place/Filtration.lean`: `TauCeti.Place.finrank_quotient_filtration`,
`dim_k(𝔪_P^a ⧸ 𝔪_P^b) = (b − a) deg P` for `a ≤ b`.

Extensions of places are pinned in `TauCeti/FieldTheory/FunctionField/Place/Extension/`, for an
integral extension `M/F` of fields over `k`. In `Basic.lean`: `TauCeti.Place.restrict k F P`, the
place of `F` below a place `P` of `M`, and `TauCeti.Place.ramificationIdx F P`, the ramification
index `e(P ∣ P ∩ F)`. In `Inertia.lean`: `TauCeti.Place.residueAut F P`, the homomorphism from
the decomposition group (Mathlib's `ValuationSubring.decompositionSubgroup` of the valuation ring
of `P`) to the automorphisms of the residue field of `P` over that of the place below; its kernel
is Mathlib's `ValuationSubring.inertiaSubgroup` (`TauCeti.Place.ker_residueAut`), and for `M/F`
finite Galois it is surjective (`TauCeti.Place.residueAut_surjective`). The decomposition group
acts on the valuation ring of `P` (Mathlib's `ValuationSubring.decompositionSubgroupMulSemiringAction`)
over the valuation ring of the place below (`TauCeti.Place.instAlgebraIntegers`,
`TauCeti.Place.instSMulCommClassIntegers`), so Mathlib's `IsArithFrobAt`
(`Mathlib/RingTheory/Frobenius.lean`: `σ • x ≡ x^(#(R ⧸ Q ∩ R))` modulo the ideal `Q`, for a
monoid acting on a ring) applies at the maximal ideal of that valuation ring; §5.8's
`IsArithFrobAtPlace` is this specialization. In
`TauCeti/FieldTheory/FunctionField/Divisor/Conorm.lean`, for an algebraic extension with finite
restriction fibres: `TauCeti.Divisor.conorm`, the pullback of divisors
`P ↦ Σ_{P′ ∣ P} e(P′ ∣ P) P′`; `TauCeti.Divisor.conorm_principal`, the conorm of `div z` is the
divisor of `z` upstairs; and `TauCeti.Divisor.conormClassGroup`, the induced map of divisor class
groups. This is the pullback `ν^* : Pic(X) → Pic(X′)` of §7.1.

Local ramification is consumed from Tau Ceti directly, for finite extensions of any
`IsNonarchimedeanLocalField`, equal characteristic included. In
`TauCeti/NumberTheory/LocalField/`: `TauCeti.LocalFieldsRamification.lowerRamificationGroup`
(`RamificationGroup.lean`); `TauCeti.LocalFieldsRamification.herbrand` and
`TauCeti.LocalFieldsRamification.upperRamificationGroup`, with `G^v = G_{ψ(v)}`
(`Herbrand/Basic.lean`); Herbrand's theorem in the upper numbering,
`TauCeti.LocalFieldsRamification.map_restrictNormalHom_upperRamificationGroup`: for a tower
`M/L/K` with `L/K` and `M/K` finite Galois, restriction carries `Gal(M/K)^v` onto `Gal(L/K)^v`
(`Herbrand/UpperQuotient.lean`); and Hasse–Arf, `TauCeti.LocalFieldsRamification.hasseArf`:
every upper break of a finite abelian extension is an integer (`Herbrand/HasseArf/Abelian.lean`).
In `TauCeti/NumberTheory/ClassFieldTheory/Local/Conductor/UpperNumbering.lean`,
`TauCeti.ClassFieldTheory.unitFiltration_le_normGroup_iff_upperRamificationGroup_eq_bot`
states, for a finite abelian `M/K` and `v : ℕ`, that `U(K,v) ⊆ N_{M/K}(Mˣ)` exactly when
`Gal(M/K)^v = 1`, in either characteristic. Here
`TauCeti.unitFiltration K v` is `O_Kˣ` at `v = 0` and `1 + 𝔭_K^v` for `v ≥ 1`, and
`TauCeti.normGroup K M` is the image of the norm on units.

Local reciprocity is consumed from Tau Ceti in `TauCeti/NumberTheory/ClassFieldTheory/`, for
every `IsNonarchimedeanLocalField K` unless a characteristic is named. In
`Local/ArtinMap.lean`: the absolute local Artin map
`TauCeti.ClassFieldTheory.artinMap K : Kˣ →* G_K^ab`, arithmetically normalized, into the
topological abelianization `Field.absoluteGaloisGroupAbelianization K`; its finite restrictions
`TauCeti.ClassFieldTheory.artinMap_restrict`; and `TauCeti.ClassFieldTheory.ker_artinMap_eq_iInf`
(its kernel is the intersection of the norm subgroups). In `Formation/AbelianLayer.lean`:
`OpenNormalSubgroup.IsAbelianClassFieldLayer` (an open normal subgroup of
`TauCeti.AbsoluteGaloisGroup K = Gal(Kˢ/K)` containing the closed commutator subgroup, that is,
a finite abelian extension inside `Kˢ`). In `LocalExistence/`:
`TauCeti.ClassFieldTheory.localNormSubgroup K V`, the norm group of the class field of `V`, open
and of finite index (`NormSubgroup.lean`); `TauCeti.ClassFieldTheory.index_localNormSubgroup`,
index equal to degree for an abelian layer (`AbelianLayer.lean`);
`TauCeti.ClassFieldTheory.localClassField_unique`, two abelian layers with the same norm subgroup
are equal (`Correspondence.lean`); and, under `[CharZero K]` only,
`TauCeti.ClassFieldTheory.localAbelianExistence` (`Existence.lean`),
`TauCeti.ClassFieldTheory.injective_artinMap` and
`TauCeti.ClassFieldTheory.profiniteCompletionArtinEquiv`, the isomorphism of topological groups
from the profinite completion of `Kˣ` onto `G_K^ab` extending `artinMap K` (`ArtinMap.lean`, whose
module docstring claims neither injectivity nor this isomorphism in characteristic `p`), and
`TauCeti.ClassFieldTheory.localClassFieldCorrespondence`, the order isomorphism from the open
subgroups of finite index of `Kˣ` (`TauCeti.ClassFieldTheory.LocalNormSubgroups K`) onto the
abelian layers of `TauCeti.AbsoluteGaloisGroup K` (`Correspondence.lean`). In every characteristic `Existence.lean` gives only
`TauCeti.ClassFieldTheory.localAbelianExistence_primeToResidueCharacteristic`, for index prime
to `p`. `TauCeti.ClassFieldTheory.profiniteCompletionArtinMap` (`LocalExistence/ArtinMap.lean`)
extends `artinMap K` to Mathlib's profinite completion
`ProfiniteGrp.ProfiniteCompletion.completion (GrpCat.of Kˣ)`, the completion for all subgroups
of finite index; it is surjective in every characteristic. In `Local/Conductor/Basic.lean`, for
a finite separable `L/K`: `TauCeti.ClassFieldTheory.conductorExponent K L`, the least `n` with
`U(K,n) ⊆ N_{L/K}(Lˣ)`, attained (`TauCeti.ClassFieldTheory.unitFiltration_conductorExponent_le_normGroup`)
and characterized by `TauCeti.ClassFieldTheory.conductorExponent_le_iff`. In
`TauCeti/RingTheory/LaurentSeries/LocalField.lean`,
`TauCeti.LaurentSeries.isNonarchimedeanLocalField` makes `k((T))` a nonarchimedean local field for
finite `k`.

Formal group laws are consumed from Tau Ceti in `TauCeti/RingTheory/FormalGroup/`:
`TauCeti.FormalGroupHom` and `TauCeti.FormalGroupIso` (homomorphisms as power series without
constant term, composition by substitution, base change; `Hom.lean`) and
`FormalGroup.TopNilpotentPoint` (the group of points in the topologically nilpotent elements of
a complete Hausdorff linearly topologized algebra, with continuous functoriality;
`TopNilpotentPoint/Basic.lean`).

Descent of schemes and morphisms is consumed from Tau Ceti and Mathlib. A descent datum
`TauCeti.DescentDatum p X` on `X` over `S'` relative to `p : S' ⟶ S` is an action
`S' ×_S X ⟶ X` satisfying the normalization and cocycle laws
(`TauCeti/CategoryTheory/Limits/Shapes/Pullback/DescentDatum.lean`). In
`TauCeti/AlgebraicGeometry/Descent/AffineMorphism.lean`, for `p` affine (`[IsAffineHom p]`) and `X`
affine over `S'` (`[IsAffineHom X.hom]`), over an arbitrary base `S`:
`TauCeti.DescentDatum.descended`, the descended scheme, affine over `S`;
`TauCeti.DescentDatum.isIso_toBaseChangeDescended_hom`, for `[Flat p]`, the comparison of `D`
with the canonical datum on the base change of `D.descended` is an isomorphism; and
`TauCeti.DescentDatum.isPullback_toDescended`, for `[Flat p]`, `X` is the base change of
`D.descended` along `p`. A morphism `Y ⟶ Z` over `S` descends from its base change along `p` by
`TauCeti.homDescentEquiv` (`TauCeti/CategoryTheory/EffectiveEpi/Descent.lean`) when
`Y ×_S S' ⟶ Y` is an effective epimorphism; Mathlib's `AlgebraicGeometry/Sites/Fpqc.lean`
proves this for every flat surjective morphism that is quasi-compact or locally of finite
presentation, from the subcanonicity of `AlgebraicGeometry.Scheme.fpqcTopology` and
`AlgebraicGeometry.Scheme.fppfTopology`. Section 4.6 uses the affine forms for
`p : Pic_X ⊗_k k′ → Pic_X`, the base change of a finite separable `Spec k′ → Spec k`, which is
affine, flat and surjective, and identifies the descended scheme with the supplied algebraic
space through the fppf sheaf property of that space. Section 4.7 uses `TauCeti.homDescentEquiv`
along the smooth surjective high-degree Abel map and along `Spec k̄ → Spec k`.

Section 4.11 uses the semilocal decomposition `K_v ⊗_K L ≅ ∏_{w ∣ v} L_w` of a finite extension of
Dedekind domains, `IsDedekindDomain.HeightOneSpectrum.adicCompletionSemilocalEquiv`
(`TauCeti/RingTheory/DedekindDomain/AdicValuation/Semilocal.lean`), at the places of an affine
model of the curve. For a complex Hecke character it reads `c_v(χ)` as
`TauCeti.ClassFieldTheory.characterConductorExp`
(`TauCeti/NumberTheory/ClassFieldTheory/Local/Conductor/Basic.lean`), the least `n` with a
continuous character `Kˣ → ℂˣ` of a nonarchimedean local field `K` trivial on `U(K,n)`, applied to
`χ_v` on `F_v`, which `TauCeti.Place.instIsNonarchimedeanLocalFieldCompletion`
(`TauCeti/FieldTheory/FunctionField/Place/Completion/LocalField.lean`) makes a nonarchimedean
local field.

Section 6.10 uses the centre of an affine group scheme over a field, in
`TauCeti/Algebra/AlgebraicGroup/`: `TauCeti.CommHopfAlgCat.centerDefiningIdeal`
(`Center/Basic.lean`), the Hopf ideal cutting out the centre `Z`, whose points are the universally
central points; `TauCeti.CommHopfAlgCat.isNormal_centerDefiningIdeal` (`Center/Quotient.lean`), its
normality; and `TauCeti.HopfIdeal.IsNormal.finiteType_coinvariants`
(`HopfIdeal/Coinvariants/FiniteType.lean`), the coinvariants of a normal Hopf ideal of a
geometrically reduced Hopf algebra of finite type are of finite type, so that the quotient `G/Z` of
a smooth `G` is an affine group scheme of finite type.

### From TauCetiRoadmap.AlgebraicCurves

AlgebraicCurves Layers 0–12 provide intrinsic function fields and the chosen-generator
comparison, finite normalization over both rational charts, divisors and Riemann–Roch,
finite degree-zero classes, completion and expansion maps, ramification and the different,
constant extensions, one-pole Artin–Schreier genus and the curve/function-field dictionary.
Layer 1 uses finite normalization without a separability assumption; all geometrically
connected finite-field statements use exact constants.

### From TauCetiRoadmap.ArithmeticGaloisDuality

ArithmeticGaloisDuality §R02.3.2 states its function-field results for Mathlib's
`FunctionField 𝔽_q F` with `𝔽_q` algebraically closed in `F`. AlgebraicCurves Layer 0's
chosen-generator comparison transports this contract to the intrinsic
`TauCeti.IsFunctionField` setting.
Its compatible finite Artin quotients give the dense reciprocity map
`C_F → Gal(F^ab/F)` and the isomorphism from the profinite completion of `C_F` onto that
Galois group. Its *Function-field places, ideles and `S`-units* degree-surjectivity API
supplies a degree-one idele under these same finite exact-constant hypotheses.
The constant-field projection is arithmetic Frobenius to the valuation degree;
equivalently it is inverse Frobenius to Yu's degree. The discrete `ℤ` degree direction is
completed to `ℤ̂`, so the uncompleted idele class group is not itself profinite.
Section 4.11 uses its idele classes with their topology, the degree, the compactness of the
degree-zero classes, the idele-class norms and the finite reciprocity maps compatible with local
reciprocity.

### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors

AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 *Curve additive analysis* constructs the
completed adeles `𝔸_K`, the residue
character `ψ_ω(a) = ψ₀(Σ_v Tr_{κ(v)/k} res_v(a_v ω))` of a nonzero rational differential `ω`
and a nontrivial `ψ₀ : 𝔽_q → ℂˣ`, the conductor exponent `n_v = ord_v(ω)` (triviality on
`π_v^(−n_v) O_v`, nontriviality on `π_v^(−n_v−1) O_v`), self-dual measures and Poisson
summation, together with the compact rational unipotent quotients and integration in stages;
it compares the self-dual measures with the integral local Haar measures and the quotient
volume `q^(g−1)`, and makes the self-dual measures compatible with `ω ↦ fω`. Its §AL.0.3.1
*The local Schwartz–Bruhat space `S(F)`, its `F^×`-action and tempered distributions* gives, on
every nonarchimedean local field of positive characteristic with a nontrivial continuous additive
character `ψ`, the conductor `ν(ψ)` (`ψ` trivial on `P^(−ν)`, nontrivial on `P^(−ν−1)`) with
`ν(ψ_b) = ν(ψ) + ord b` for `ψ_b(x) = ψ(bx)`, the dual lattice `(P^m)^∨ = P^(−ν−m)` for the
pairing `ψ(xy)` and the self-dual Haar measure, with `vol(O) = q^(−ν/2)`. At `K_v` with
`ψ = ψ_{ω,v}` the conductor is `ν = n_v`, so the local self-dual measure `μ_{ω,v}` gives `O_v`
volume `q_v^(−n_v/2)` and `O_v` has annihilator `π_v^(−n_v) O_v`. Its §§AL.0.1.7–AL.0.1.8
*Fourier transform of a subgroup indicator* and *Fourier transform of a coset indicator* give, for
any bilinear character pairing `L` and a translation-invariant measure `μ`,
`F(1_U) = μ(U) · 1_(U⊥)` and `F(1_(a+U))(w) = ψ(−L(a,w)) · μ(U) · 1_(U⊥)(w)`, in the
negative-kernel convention of Mathlib's `VectorFourier.fourierIntegral`.
Layers 0, 2, 4, 6 and 7 use exactly these objects. Its §AL.3.10.4 *Ramified rank-one curve
reciprocity* supplies the finite-field objects and comparisons consumed in §§4.5 and 4.8–4.10,
including every positive modulus. Its convention is `χ(a)=ρ(Art_ar(a)⁻¹)` for a
rank-one local system; the deck action on a Lang torsor above instead records
arithmetic Artin itself, so passing to that local system inverts the character. Layer 6
consumes §AL.R.3 *Restricted tensor realizations* (the complex `GLₙ` automorphic spaces with
fixed unitary central character, in §6.2) and, in §6.7, §AL.3.4.1 *The `GL(n)` cuspidal Fourier
expansion* in its function-field case, §AL.3.4.2 *Global Whittaker factorization* and
§AL.3.14.1 *Spherical Whittaker normalization at nonzero conductor* (`W(t_v) ≠ 0` for a nonzero
spherical `W`, with `t_v` built from `ϖ_v^(−n_v)`).

### From TauCetiRoadmap.ArithmeticGaloisRepresentations

ArithmeticGaloisRepresentations §2.5 defines `GaloisRep.localEulerFactor` as
`det(1 − X ρ(Fr) | V^{ρ(I)})` for any coefficient field, independent of the lift of `Fr`;
Layer 5.7 substitutes `X = T^(d_v)`. Section 5.13, *Chebotarev for function fields*,
supplies degree-refined counts for connected finite étale Galois covers, with the
prescribed constant-field Frobenius coset and main coefficient `|C|/|G_geom|`: the count `π_B(n)`
of degree-`n` closed points with Frobenius in a class `B`, its vanishing for `n ≢ b mod a`, and
its asymptotic. Section 5.8 here takes that count, realized on the pinned place carriers as
`frobeniusPlaceCount`, and proves an explicit error estimate in the compatible degrees.

### From TauCetiRoadmap.ClassFieldTheory

ClassFieldTheory Layers 1–4 provide class formations and Tate's theorem; Layers 5–7
provide local invariants, unramified extensions and arithmetic local reciprocity.
Layer 8 supplies local existence for finite extensions of `ℚ_p` and the prime-to-residue-
characteristic existence theorem in equal characteristic. These are the domains used here.
Layer 7's conductors are minima of unit-kernel depths. Two of these statements carry the
unit-filtration argument of §4.2: Layer 6's finite reciprocity map has kernel the norm group,
and Layer 7's `artinMap_restrict` makes each finite map the restriction of the absolute one.
Together with the Tau Ceti conductor criterion above they give unit-filtration reciprocity in
both characteristics, consumed by §4.4. Section 7.2 supplies the norm character of a quadratic
étale algebra over a local field, of either characteristic, with kernel the norm group, its
reading through the local Artin map, its conductor and its unramified values; §4.11 builds the
quadratic character of a function field from it.

### From TauCetiRoadmap.LubinTateFormalModulesAndQuasiCanonicalLifts

LubinTateFormalModulesAndQuasiCanonicalLifts precedes this roadmap in the dependency order;
Layer 4 uses the following of its sections.

- §0.1, *One-dimensional formal modules*: a formal `A`-module over an `A`-algebra `R` is a
  commutative Mathlib `FormalGroup R` with a unital ring map `a ↦ [a]_F` into its endomorphisms
  whose linear coefficient is the image of `a` in `R`, for any commutative ring `A`. The
  endomorphisms are formal-group homomorphisms, the pinned `TauCeti.FormalGroupHom`.
- §0.2, *The module of adic points*: the `A`-module of points `F(I)` for an ideal `I` of
  topologically nilpotent elements of a complete Hausdorff linearly topologized algebra, with
  continuous coefficient maps, and `F(𝔪_(K̄))` as the union of the `F(𝔪_L)` over finite
  subextensions with its Galois action.
- §§1.1–1.4, *The Lubin–Tate construction*: Lubin–Tate series for an irreducible `π` and the
  residue cardinality `q`, Lubin–Tate interpolation, the Lubin–Tate formal module `F_f` with
  `[π]_f = f` as the unique formal group law of which `f` is an endomorphism, and the unique strict
  `O`-linear comparison `F_g → F_f` for two series for the same `π`. That layer works over every
  discrete valuation ring with finite residue field, of either characteristic and complete or
  not; in equal characteristic `πX + X^q` gives the additive law.
- §§2.1–2.5, *Torsion, Tate modules and the Artin comparison*: torsion, division fields, the
  Lubin–Tate character and its comparison with `TauCeti.ClassFieldTheory.artinMap`, for finite
  extensions of `ℚ_p` only. This is the mixed-characteristic case that §4.1 parallels.

Sections 4.1–4.2 use `A = R = O` and maximal ideals of rings of integers of finite separable
extensions, taking their union for algebraic torsion points, and add the torsion, ramification
and reciprocity statements in characteristic `p`.

### From TauCetiRoadmap.DeligneWeightsAndPurity

DeligneWeightsAndPurity §§1.6 and 1.9 provide the Jacobian numerator, the Weil bound and
base extension. Section 3.7 supplies the Haar-null density-zero consequence, using
ArithmeticGaloisRepresentations §5.13 for degree-refined finite-cover Chebotarev.

### From TauCetiRoadmap.WeilConjectures

WeilConjectures §1.16, *A curve numerator before root bounds*, supplies the
scheme-theoretic curve numerator. Section 5.20, *Recurrences and Newton recovery*,
supplies the recurrence and Newton identities for a known-degree polynomial; §5.6 here
uses reciprocal symmetry to recover the numerator from only `g` point counts.

### From TauCetiRoadmap.SchemeAndStackFoundations

SchemeAndStackFoundations §3.6 (`picardComponent`, `picardComponent_torsor`,
`picardComponent_point_iff`) supplies ordinary Picard components and torsors, using
JacobianChallenge Layer D for representability and the Picard–Brauer obstruction.
SchemeAndStackFoundations §3.7 `abelMaps_highDegree` supplies ordinary high-degree Abel
maps with Brauer–Severi descent. JacobianChallenge Layers A–C supply line bundles,
coherent curve cohomology and pushforward vanishing and base change. Section 4.6 adds
affineness over the ordinary Picard scheme and the torsor, dimension and connectedness
structure to the rigidified algebraic space supplied by
RelativeJacobiansAndIntegralCurveModels §§1.3–1.5, whose scheme structure is that roadmap's
§1.8; §4.7 adds the perfect-field modulus universal property.
SchemeAndStackFoundations §1.1 supplies quasi-coherent module descent. Effective descent of
schemes affine over the base and descent of morphisms are the pinned Tau Ceti declarations
listed under *From Tau Ceti*.

### From TauCetiRoadmap.JacobianChallenge

JacobianChallenge Layers A–C supply line bundles, coherent curve cohomology, pushforward
vanishing and base change. Layer D supplies ordinary Picard representability and its
Picard–Brauer comparison, through SchemeAndStackFoundations §3.6.

### From TauCetiRoadmap.RelativeJacobiansAndIntegralCurveModels

RelativeJacobiansAndIntegralCurveModels §§1.3–1.5 supplies the rigidified sheaf for a
finite-flat rigidificator, its unit sequence, smooth algebraic-space representability
for curves and universal family. Its §1.8, *Quotients and scheme structure for group algebraic
spaces*, supplies scheme structure for a separated smooth locally finite-type group algebraic
space over a Dedekind scheme, together with its identity open subgroup and base change; §4.6
applies it over `Spec k` to `⨆_d Pic_m^d` once separatedness is proved. A nonzero effective
divisor on the geometrically connected smooth projective curve is a rigidificator because
universal global functions are the base functions and its finite positive length is
faithfully flat. The supplier's
rigidification `O_m ≅ L|_m` is the convention used here; no inversion is required.
A presentation using `L|_m ≅ O_m` must invert its trivialization before comparison.

### From TauCetiRoadmap.ReductiveGroups

ReductiveGroups §7.3 supplies the parabolic subgroups of a connected reductive group over any
field, their unipotent radicals and their Levi decompositions `P = L ⋉ U`; §§6.10 and 6.11 use
them over the global field `K`. Its §3.3 supplies the affine quotient of a group scheme of finite
type over a field by a normal closed subgroup, with that subgroup as scheme kernel; §6.10 uses it
for `G → G/Z`.

### From TauCetiRoadmap.ReductiveGroupsPartII

ReductiveGroupsPartII §RG2.3.7 states Lang's theorem for a smooth connected group over `𝔽_q`.
Section 4.9 uses its commutative form `Frob_q − id` on a generalized Jacobian, including its
unipotent part. RG2.0a supplies affine restriction of scalars along finite locally free
maps, so `Res_{m/k} 𝔾_m` includes nonreduced finite `m`. Its §RG2.4.4 supplies the unimodularity
of the local groups `G(K_v)`, used by §§6.9 and 6.10.

ReductiveGroupsPartII RG2.0 plans affine point topologies, their functoriality and the
topological group of points over every topological base algebra; the pinned declarations it
names are listed under *From Tau Ceti*. Section 6.1 uses them at the adeles and adds the
function-field restricted-product comparison.

### From TauCetiRoadmap.SmoothRepresentationsOfLocalGroups

SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3 supply smooth/parabolic induction,
its finite-level double-coset description and Whittaker functionals. Section SR.4.1 gives the Satake isomorphism of the spherical Hecke
algebra with `Z[q_v^(±1/2)]`-coefficients and its compatibility with parabolic restriction.

### From TauCetiRoadmap.AdelicAlgebraicGroups

AdelicAlgebraicGroups Layer 0 supplies restricted products of Haar measures for
countable families of second countable locally compact groups. The places of a finite-
constant-field function field satisfy these hypotheses. AdelicAlgebraicGroups §1.5 states, for
every locally compact group, the triviality of the modular character on compact subgroups;
§§6.9 and 6.10 use it. Its §2.3 gives a countable discrete subgroup of a second countable locally
compact Hausdorff group a Borel fundamental domain, of finite positive measure when the quotient is
compact, and then makes the group unimodular (*finite-covolume-unimodular*); §6.10 applies it to
`U_P(K) ≤ U_P(𝔸)`.

### From TauCetiRoadmap.GeometryOfNumbersAndQuadraticArithmetic

GeometryOfNumbersAndQuadraticArithmetic §3.2 supplies Hermitian local densities,
normalized Siegel polynomials and the Cho–Yamauchi overlattice formula for an unramified
quadratic field extension when the base field has characteristic different from two,
including dyadic residue fields. Section 3.1 supplies `hermitianEmbeddingCount`,
`finite_hermitian_isometry_formula` and `finite_hermitian_norm_fiber` over `𝔽_{q²}/𝔽_q`
with its nontrivial involution, for every prime power `q≥2`; these residue counts are
also used in the equal-characteristic-two reciprocity argument of §7.4.

### From TauCetiRoadmap.AutomorphicSpectralTheory

AutomorphicSpectralTheory §§1.11–1.13 supply function-field `GL_n` unramified character
parameters, including every component of the fixed-centre diagonalizable group, spherical
sections and induction normalization. Sections 2.15–2.16 and 4.11–4.17 provide the
corresponding intertwiner and discrete/residual interfaces for comparison.

### From TauCetiRoadmap.EtaleCohomologyFoundations

EtaleCohomologyFoundations §§F.2.5 and F.3 give the actual compact-support functor and
perfectness for bounded constructible finite-Tor-amplitude coefficients; §§F.10.2–F.10.3
give Frobenius comparison and finite-projective trace/determinant algebra. These are roadmap contracts, rather than implementation declarations at the pins. Section 5.7 adds the finite-coefficient Euler-product
identity; equality of power traces alone is not its supplier.

### From TauCetiRoadmap.PadicMeasuresIwasawaAlgebras

PadicMeasuresIwasawaAlgebras §5.1 supplies `detLine`, `detLine_quasiIso`,
`detLine_shortExact`, `detLine_baseChange`, `detLine_shift` and `detLine_acyclic` for
perfect complexes over commutative rings. Section 5.7 forms the characteristic series
from this functor; EtaleCohomologyFoundations §F.10.3 supplies traces and determinants
of finite projective modules, not this derived determinant construction.

### From TauCetiRoadmap.MetaplecticAutomorphicForms

MetaplecticAutomorphicForms §§2.5, 3.2a, 3.3 and 3.3b supply the local Schrödinger
operators, split étale comparison, unitary dual-pair splittings and Hermitian oscillator
normalizations. Section 7.5 constructs the local Siegel–Weil section and its density
comparison from these interfaces, for the odd-characteristic global branch of Layer 7.

### From TauCetiRoadmap.AnalyticNumberTheoryPartII

AnalyticNumberTheoryPartII §5.3k supplies, for a second countable locally compact Hausdorff group
and a closed subgroup with the same modular character, the right-invariant quotient measure with
its integration formula, its extension to nonnegative Borel and to integrable functions, its
scaling and its composition in stages, and the description of the compactly supported continuous
functions on the quotient as fibre averages. Section 6.9 applies it to `SL₂(𝔸) ≤ GL₂(𝔸)` and to
the countable discrete subgroups `GL₂(K)`, `SL₂(K)` and `Kˣ`; §6.10 applies it to `G(K) ≤ G(𝔸)` for
connected reductive `G`, and to the closed unimodular subgroups `P(K)U_P(𝔸)` and `G(K)Z(𝔸)` of
`G(𝔸)`.

## References

- **Rosen**: M. Rosen, *Number Theory in Function Fields*, Graduate Texts in Mathematics 210,
  Springer, 2002, Chapter 5, pp. 45–46 (function fields and exact constants),
  [publisher preview](https://page-one.springer.com/pdf/preview/10.1007/978-1-4757-6046-0_5).
- **Goss**: D. Goss, *Basic Structures of Function Field Arithmetic*, Ergebnisse der Mathematik
  und ihrer Grenzgebiete 35, Springer, 1998 printing, §1.1, Example 1.1.1 and Proposition 1.1.2,
  p. 1 (additive polynomials),
  [publisher preview](https://page-one.springer.com/pdf/preview/10.1007/978-3-642-61480-4_1).
- **Stichtenoth**: H. Stichtenoth, *Algebraic Function Fields and Codes*, 2nd ed., Graduate Texts
  in Mathematics 254, Springer, 2009, §5.1, Lemma 5.1.1, p. 185, Definition 5.1.2 and
  Proposition 5.1.3, p. 186 (finite divisor counts and the class number),
  [publisher preview](https://page-one.springer.com/pdf/preview/10.1007/978-3-540-76878-4_5).
- **Yu**: H. Yu, *Comptage des systèmes locaux ℓ-adiques sur une courbe*, Ann. of Math. 197 (2023);
  [arXiv:1807.04659v5](https://arxiv.org/abs/1807.04659v5). §§2.1–2.3, pp. 6–12; §5.3.1, Lemma 5.3.3,
  pp. 36–38.
- **Kosters–Wan**: M. Kosters and D. Wan, *On the arithmetic of `ℤ_p`-extensions*,
  [arXiv:1607.00523v1](https://arxiv.org/abs/1607.00523v1). §§3.1–3.2, pp. 6–10; §§4.1–4.4,
  pp. 14–19; Theorem 4.12 and Proposition 4.14, pp. 21–23.
- **Kosters**: M. Kosters, *A short proof of a Chebotarev density theorem for function fields*,
  [arXiv:1404.6345v1](https://arxiv.org/abs/1404.6345v1). Theorem 1.1 and Corollary 1.2, p. 2;
  Lemmas 1.3–1.4 and proofs, pp. 3–5.
- **Yoshida**: T. Yoshida, *Local class field theory via Lubin–Tate theory*, Ann. Fac. Sci.
  Toulouse Math. 17 (2008), 411–438, [Numdam](https://www.numdam.org/item/10.5802/afst.1188.pdf).
- **Hess**: F. Hess, *Computing Riemann–Roch spaces in algebraic function fields and related
  topics*, J. Symbolic Comput. 33 (2002); author manuscript (21 pp.) used for the page numbers.
- **Brownawell–Chang–Papanikolas–Wei**: W. D. Brownawell, C.-Y. Chang, M. A. Papanikolas and
  F.-T. Wei, *Function field analogue of Shimura's conjecture on period symbols*,
  [arXiv:2203.09131v2](https://arxiv.org/abs/2203.09131v2). §3.1, Definition 3.1.1 and
  Remark 3.1.2, pp. 18–19; §3.3, Definition 3.3.2, p. 21; Appendix A, Definition A.2.1,
  pp. 55–56.
- **Parshin**: A. N. Parshin, *Notes on the Poisson formula*,
  [arXiv:1011.3392v1](https://arxiv.org/abs/1011.3392v1). §2.1, p. 7; §2.2, pp. 9–10.
- **Roquette**: P. Roquette, *Class field theory in characteristic p, its origin and development*,
  [author PDF](https://www.mathi.uni-heidelberg.de/~roquette/klkall.pdf). §4.3.3, pp. 25–28.
- **Milne ADT**: J. S. Milne, *Arithmetic Duality Theorems*, 2nd ed., 2006,
  [author PDF](https://www.jmilne.org/math/Books/ADTnot.pdf). Appendix A, A.8–A.9,
  pp. 132–133, and A.10–A.12, pp. 134–136.
- **Conrad (geometric)**: B. Conrad, *Geometric global class field theory*,
  [handout](https://math.stanford.edu/~conrad/249BW09Page/handouts/geomcft.pdf), §2, pp. 1–3,
  Theorems 3.1–3.2, pp. 3–4.
- **Guignard**: Q. Guignard, *On the ramified class field theory of relative curves*,
  Algebra & Number Theory 13 (2019), 1299–1326,
  [publisher PDF](https://msp.org/ant/2019/13-6/ant-v13-n6-p03-s.pdf).
  §4.7, Proposition 4.8 and Lemma 4.9, pp. 1317–1319; Propositions 4.11–4.14 and proofs,
  pp. 1319–1321. Section 4.6 uses the rigidified-Picard construction, and §4.7 uses the
  Abel-bundle argument.
- **Russell**: H. Russell, *Albanese varieties with modulus over a perfect field*,
  [arXiv:0902.2533v3](https://arxiv.org/abs/0902.2533v3), §3.3, Theorems 3.24–3.25,
  p. 34, for the principal-congruence formulation and linear part of a generalized
  Jacobian. The fixed-modulus universal property in §4.7 is deduced from the Abel bundle.
- **Harder**: G. Harder, *Chevalley groups over function fields and automorphic forms*, Ann. of
  Math. 100 (1974), 249–306. §§1.1–1.2, pp. 252–256.
- **Morris I, II**: L. E. Morris, *Eisenstein series for reductive groups over global function
  fields I. The cusp form case*, Canad. J. Math. 34 (1982), 91–168; *II. The general case*, ibid.,
  1112–1182 (both free on Cambridge Core).
- **Conrad**: B. Conrad, *Weil and Grothendieck approaches to adelic points*, Enseign. Math. 58
  (2012), 61–97, [author PDF](https://math.stanford.edu/~conrad/papers/adelictop.pdf).
- **BHKT**: G. Böckle, M. Harris, C. Khare and J. A. Thorne, *Ĝ-local systems on smooth projective
  curves are potentially automorphic*, Acta Math. 223 (2019);
  [arXiv:1609.03491v2](https://arxiv.org/abs/1609.03491v2). §8.1, pp. 34–35.
- **Ciubotaru–Harris**: D. Ciubotaru and M. Harris, *On the generalized Ramanujan and Arthur
  conjectures over function fields*, [arXiv:2311.15300v1](https://arxiv.org/abs/2311.15300v1). §3,
  pp. 8–9.
- **Abdurrahman–Venkatesh**: A. Abdurrahman and A. Venkatesh, *Symplectic L-functions and symplectic
  Reidemeister torsion (mod squares)*, [arXiv:2303.13436v1](https://arxiv.org/abs/2303.13436v1).
  §3.2, p. 27.
- **Stacks**: The Stacks Project, Chapter 64 *The Trace Formula*, Section 64.20,
  [Tag 03UZ](https://stacks.math.columbia.edu/tag/03UZ) (Theorem 64.20.1), with Remark 64.20.3
  (Tag 03V1) and Theorem 64.20.4 (Tag 03V3).
- **SGA 4½**: P. Deligne, *Fonctions L modulo ℓⁿ et modulo p*, in *Cohomologie étale (SGA 4½)*,
  Lecture Notes in Math. 569, Springer, 1977; Théorème 2.2.
- **Feng–Yun–Zhang**: T. Feng, Z. Yun and W. Zhang, *Higher Siegel–Weil formula for unitary groups:
  the non-singular terms*, [arXiv:2103.11514v4](https://arxiv.org/abs/2103.11514v4). §§2.1–2.6,
  pp. 8–15.
- **Li–Zhang**: C. Li and W. Zhang, *Kudla–Rapoport cycles and derivatives of local densities*,
  [arXiv:1908.01701v3](https://arxiv.org/abs/1908.01701v3). §3.5, pp. 17–18.
- **Kudla–Rapoport**: S. Kudla and M. Rapoport, *Special cycles on unitary Shimura varieties II:
  global theory*, J. reine angew. Math. 697 (2014);
  [arXiv:0912.3758v2](https://arxiv.org/abs/0912.3758v2). §10, Proposition 10.1, pp. 37–38.

- **SGA 3**: M. Demazure and A. Grothendieck (eds.), *Schémas en groupes*, Tome III,
  Exposé XXVI, Proposition 2.1; Gille–Polo re-edition, May 2009 version,
  [Exposé XXVI](https://wstein.org/sga/SGA3/Expo26.pdf).
- **Borel–Tits**: A. Borel and J. Tits, *Groupes réductifs*, Publ. Math. IHÉS 27 (1965),
  Théorème 3.17, [publisher archive](https://www.numdam.org/item/PMIHES_1965__27__55_0/).
- **Dor23**: Gal Dor, [Exotic Monoidal Structures and Abstractly Automorphic Representations for
  GL(2)](https://doi.org/10.1017/fmp.2023.18), Forum of Mathematics, Pi 11 (2023), e20,
  pp. 1–52, version of record.
- **Arm67**: J. V. Armitage, [On a theorem of Hecke in number fields and function
  fields](https://doi.org/10.1007/BF01425516), Inventiones mathematicae 2 (1967), pp. 238–246.
  Cited by Dor23 Remark A.2, p. 50, for existence of a rational theta characteristic; the text is
  uncertified and cited by locator alone.
