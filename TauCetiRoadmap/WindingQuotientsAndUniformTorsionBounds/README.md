# Roadmap: winding quotients and uniform bounds for torsion of elliptic curves

**Summary.** For every integer `d ≥ 1` there is a number `B(d)` such that every elliptic curve over
every number field of degree at most `d` has at most `B(d)` torsion points. This is Merel's
theorem. The roadmap proves it by Mazur's method on symmetric powers of modular curves, in the
form given to it by Kamienny, Merel, Oesterlé and Parent, and it proves the quantitative
statements on which the theorem rests.

A point of prime order `p` on an elliptic curve over a field of degree `d` gives a rational point
of the `d`-th symmetric power of the modular curve `X₁(p)`. The first headline theorem is
Oesterlé's bound: if `d ≥ 3` and `p > (3^{d/2} + 1)²`, every rational point of that symmetric power
is a sum of rational cusps, so no elliptic curve over a number field of degree at most `d` has a
point of order `p`. Merel's bound `p < d^{3d²}` for `d > 1` follows, and so does the bound
`p ≤ 37` in degrees one and two. The second is the Kamienny–Mazur theorem: for each prime `p` and
each `d`, the orders `pⁿ` of points of `p`-power order over fields of degree at most `d` are
bounded. The third is Parent's explicit form of it: such a point has order at most
`65(3^d − 1)(2d)⁶` if `p ≥ 5`, at most `65(5^d − 1)(2d)⁶` if `p = 3`, and at most
`129(3^d − 1)(3d)⁶` if `p = 2`. Together they give `B(d)`, with an explicit value.

The proofs run through one object. The winding element `e` of `X₀(N)` is the rational homology
class whose period against a cusp form `f` is `L(f, 1)`. Its annihilator in the Hecke algebra `𝕋`
cuts out the winding quotient `J_e` of the Jacobian `J₀(N)`, the largest quotient on which
analytic rank zero is visible, and `J_e(ℚ)` is finite. Kamienny's criterion says that the map
from the `d`-th symmetric power of `X₀(N)` to `J_e` is a formal immersion along `d` times the cusp
`∞` in odd characteristic `ℓ ∤ N` exactly when `T₁e, …, T_d e` are linearly independent modulo `ℓ`
in the lattice `𝕋e`. A formal immersion to a group with finitely many rational points separates
the rational points of a residue class, and the reduction of an elliptic curve with a point of
large order puts the corresponding point of the symmetric power in the residue class of a sum of
cusps. The independence of the `T_i e` is proved with Manin symbols: the intersection numbers of
`T_i e` with the symbols `{0, 1/k}` are given by closed formulas, and an estimate for the number
of solutions of `yz ≡ −1` in two intervals modulo `N` produces symbols that isolate each `T_i e`.

The roadmap builds on ModularCurves and ModularCurvesPartII for the integral modular curves,
their cusps, Jacobians and Hecke operators; on RelativeJacobiansAndIntegralCurveModels for
relative symmetric powers and for the reduction of torsion; on EllipticCurveModularityPartII and
KatoEulerSystems for the finiteness of the rational points of modular abelian varieties with
nonvanishing `L`-value; and on CanonicalModelsAndGonality for Abramovich's gonality bound and
Frey's criterion. EisensteinIdealAndRationalTorsion treats the case `d = 1` at prime level, and
AdelicImagesAndModularCurves states Mazur's theorem over `ℚ`; this roadmap treats every degree.

Layer 0 is the local geometry: formal immersions, and the symmetric powers of a smooth relative
curve along sums of sections. Layer 1 relates torsion points to points of modular curves and
their reductions. Layer 2 defines winding elements and winding quotients and proves that they
have finitely many rational points. Layer 3 proves Kamienny's criterion and its consequences for
rational points of symmetric powers. Layer 4 is the calculus of Manin symbols and the
independence theorems. Layer 5 proves Oesterlé's bound, and Layer 6 passes from prime orders to
all torsion.

## How to read the build

Layers 0 and 4 use no modular curve over a ring other than `ℂ`: Layer 0 is commutative algebra and
relative curves, and Layer 4 is combinatorics of `ℙ¹(ℤ/N)` with one estimate from analytic number
theory. Layers 1 to 3 are the arithmetic geometry. Layer 3 has two tracks. The first is on
`X₀(N)` for every level `N`, at the cusp `∞`, with the winding quotient and an odd residue
characteristic; it serves Oesterlé's bound at `ℓ = 3` and Parent's bounds at levels `pⁿ`. The
second is on the curves `X_H` between `X₁(p)` and `X₀(p)` for a prime `p ≥ 5`, with an
endomorphism of the Jacobian in place of the winding quotient and with every residue
characteristic `ℓ ≠ p`; Layer 5 uses it at `ℓ = 2` for the two pairs `(d, p) = (3, 43)` and
`(3, 73)`, where the first track cannot succeed.

`Suggested.lean` states the theorems on elliptic curves, which need only Mathlib's Weierstrass
curves and number fields: `oesterle_bound`, `merel_prime_bound` and `prime_le_thirtySeven`
(§5.5), `primePower_torsion_bounded` (§6.2), `parent_bound` (§6.3), `torsion_card_le` (§6.4) and
`merel_uniform_boundedness` (§6.5), together with `exists_mul_eq_neg_one_of_intervals` (§4.4) and
the matrix of §4.6. The statements about modular curves and their Jacobians are specified in this
README only.

## Conventions

`d ≥ 1` is the bound on the degree of a number field `K` over `ℚ`. `p` is the prime whose powers
are orders of torsion points, `N` is a level, `ℓ` is the residue characteristic at which a
reduction is taken, and `r`, `i`, `n` index Hecke operators. `σ₁(r)` is the sum of the positive
divisors of `r`. For a prime power `ℓ^f`, `𝔽_{ℓ^f}` is the field with `ℓ^f` elements.

**Modular curves.** `X₀(N)` is the compactified coarse curve of ModularCurvesPartII §5.2 with its
cusps `0` and `∞`, smooth over `ℤ[1/N]` (its §5.3); a noncuspidal point over a field `k` in which
`N` is invertible is represented over the algebraic closure of `k` by a pair `(E, C)` of an
elliptic curve and a cyclic subgroup of order `N`. The cusp `∞` has width one, and `0` has width
`N`. For a prime `p ≥ 5` and a subgroup `H` of `Δ = (ℤ/p)^×/{±1}`, `X_H` is the curve of
ModularCurves Layer 10 over `ℤ[1/p]`, in the model whose noncuspidal points are pairs `(E, P)`
with `P` of exact order `p`, taken up to the action of `H`; `X₁(p) = X_{1}` and `X₀(p) = X_Δ`.
For `a ∈ Δ`, `I_a` is the automorphism `(E, P) ↦ (E, aP)` of `X_H`. In this model the cusps of
`X₁(p)` above the cusp `0` of `X₀(p)` are `ℚ`-rational, there are `(p − 1)/2` of them, and they
form one orbit under the `I_a`; the cusps above `∞` are conjugate over `ℚ` and defined over the
maximal real subfield of `ℚ(ζ_p)` (§1.3). The *rational cusps* of `X_H` are the images of the
rational cusps of `X₁(p)`, that is the cusps above `0`. The cusp `c₀` of `X_H` is the image of the
Tate pair `(𝔾_m/q^{pℤ}, q)` over `ℤ[1/p]((q))`, and `q` is a formal parameter of `X_H` along
`c₀`.

**Jacobians and Hecke operators.** `J₀(N)` and `J_H` are the Jacobians, abelian schemes over
`ℤ[1/N]` and `ℤ[1/p]`. On `J₀(N)` the operators `T_r`, `r ≥ 1`, are the lower (Albanese) operators
of ModularCurvesPartII §13.2, including the operators at the primes dividing `N`; they act on
homology by push-forward of cycles and on `Cot₀ J₀(N) = H⁰(X₀(N), Ω¹)` by the classical operators
on weight-two cusp forms, a cusp form `f` being the differential `f(q) dq/q` in the Tate parameter
at `∞`. `𝕋 = 𝕋(N)` is the subring of `End J₀(N)` they generate. On `J_H` the operators `T_r` and
the diamond operators are those of the upper convention of ModularCurvesPartII §13.3, and `𝕋_H`
is the ring they generate in `End J_H`; `δ_a ∈ 𝕋_H` is the endomorphism `(I_a)_*`, which is the
upper diamond operator of `a⁻¹` and acts on differentials by `I_a^*`. At prime level the two
conventions give the same ring and the same operators on `J₀(p) = J_Δ` (§2.4).

**Homology and the winding element.** `H₁(X₀(N)(ℂ), ℤ)` is a subgroup of the relative homology
`H₁(X₀(N)(ℂ), cusps; ℤ)`, in which `{α, β}`, for `α, β ∈ ℙ¹(ℚ)`, is the class of a path from `α`
to `β` in the completed upper half-plane. The winding element is the image of `{∞, 0}` under the
Drinfeld–Manin retraction, so that `∫_e f(q) dq/q = L(f, 1)` (§2.1). This is the sign of Merel and
of Derickx–Kamienny–Stein–Stoll; Parent and EllipticCurveModularityPartII §6.0d use the opposite
path, and the annihilator of `e` does not depend on the sign.

**Symmetric powers and divisors.** For a smooth proper relative curve `X/S`, `X^{(d)}` is the
relative symmetric power `Sym^d_S X` of RelativeJacobiansAndIntegralCurveModels §1.6; its points
over an `S`-scheme `T` are the relative effective Cartier divisors of degree `d` on `X_T`. For a
section `s`, `d·s` or `s^{(d)}` is the point given by the divisor `d[s]`. For a prime `ℓ`,
`ℤ_(ℓ)` is the localization of `ℤ` at `ℓ`, and `red_ℓ : Y(ℤ_(ℓ)) → Y(𝔽_ℓ)` is reduction; the
*residue class* of `ȳ ∈ Y(𝔽_ℓ)` is `red_ℓ⁻¹(ȳ)`. If `Y` is proper over `ℤ_(ℓ)`, then
`Y(ℤ_(ℓ)) = Y(ℚ)`.

**Statements about elliptic curves.** An elliptic curve over a field `K` is a Weierstrass curve
with invertible discriminant, and its points are Mathlib's `WeierstrassCurve.Affine.Point`, which
includes the point at infinity. The order of a point is its additive order. For `d ≥ 1` and a
prime `p`, `S(d)` is the set of primes `p` for which there are a number field `K` of degree
exactly `d`, an elliptic curve `E` over `K` and a point of order `p` in `E(K)`.

**Sources.** DKSS is Derickx–Kamienny–Stein–Stoll in the numbering of arXiv:1707.00364v2. Parent
is Parent's 1999 paper in the numbering of arXiv:alg-geom/9611022, which differs from the printed
version: Théorème 1.6, Proposition 1.7 and Théorème 4.17 there are Théorème 1.8, Proposition 1.9
and Théorème 4.18 in print.

## Layer 0: formal immersions and symmetric powers

### 0.1 Formal immersions

Let `φ : X → Y` be a morphism of locally noetherian schemes, `x` a point of `X` and `y = φ(x)`.
Say that `φ` is a *formal immersion at `x`* if the induced homomorphism of completed local rings
`Ô_{Y,y} → Ô_{X,x}` is surjective. Prove:

- *Criterion.* `φ` is a formal immersion at `x` if and only if `κ(y) → κ(x)` is an isomorphism and
  the cotangent map `𝔪_y/𝔪_y² → 𝔪_x/𝔪_x²` is surjective.
- *Fibre criterion.* If `φ` is a morphism of schemes over a locally noetherian scheme `S` and `s`
  is the image of `x` in `S`, then `φ` is a formal immersion at `x` if and only if the map of
  fibres `φ_s : X_s → Y_s` is.
- A closed immersion is a formal immersion at every point; a composite of formal immersions at
  `x` and at `φ(x)` is one; if `ψ ∘ φ` is a formal immersion at `x`, so is `φ`; an étale morphism
  is a formal immersion at `x` exactly when `κ(φ(x)) = κ(x)`.
- *Rigidity.* Let `R` be a noetherian local ring, `X` and `Y` locally noetherian `R`-schemes,
  `φ : X → Y` an `R`-morphism and `s₁, s₂ ∈ X(R)` two sections with the same image `x` of the
  closed point. If `φ` is a formal immersion at `x` and `φ ∘ s₁ = φ ∘ s₂`, then `s₁ = s₂`. In
  particular, for `R = ℤ_(ℓ)`, `φ` is injective on the residue class of every `x̄ ∈ X(𝔽_ℓ)` at
  which it is a formal immersion.

For the criterion, the hypotheses give `𝔪_y Ô_{X,x} = 𝔪_x Ô_{X,x}` by Nakayama's lemma, so
`Ô_{X,x}` is a quotient of `Ô_{Y,y}` modulo `𝔪_y`, and a homomorphism of complete noetherian local
rings that is surjective modulo the maximal ideal of the source and for which the target is
separated is surjective. For rigidity, each `s_i` factors through `Spec O_{X,x}` and induces
`Ô_{X,x} → R̂`; the two homomorphisms agree on the image of `Ô_{Y,y}`, which is everything, and
`R → R̂` is injective.

*Source:* DKSS, Definition 4.1 and Lemma 4.2; Parent, Lemme 4.13; Rebolledo, §2.2.

*Needs:* Mathlib `AdicCompletion`, `IsLocalRing.CotangentSpace`,
`Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `AlgebraicGeometry.Scheme`.

**Checks.**

- `t ↦ t²` on the affine line over a field is not a formal immersion at `0`: the cotangent map is
  zero. It is a formal immersion at `1` when the characteristic is not `2`.
- `Spec 𝔽_{ℓ²} → Spec 𝔽_ℓ` is étale and is not a formal immersion: the residue fields differ.
  The criterion needs both conditions.
- Rigidity fails without the hypothesis on `φ`: for `φ : t ↦ t²` over `ℤ_(3)`, the sections
  `t = 3` and `t = −3` reduce to `0` and have the same image.
- The Frobenius of the affine line over `𝔽_ℓ` is injective on points and is not a formal
  immersion anywhere, so injectivity on points of the closed fibre does not give rigidity.

### 0.2 Symmetric powers along sections

Let `S` be a locally noetherian scheme and `X/S` a smooth proper relative curve of pure relative
dimension one. Prove that `X^{(d)}` is smooth over `S` of relative dimension `d`, and describe it
formally along sums of sections:

- Let `s ∈ X(S)` and let `t` be a generator of the ideal of `s` on an open neighbourhood `U` of
  `s`, so that the completion of `X` along `s` is `Spf O_S[[t]]` over the open set of `S` where
  `t` is defined. The completion of `X^{(d)}` along `d·s` is `Spf O_S[[σ₁, …, σ_d]]`, where the
  pullback of `σ_i` to the completion `Spf O_S[[t₁, …, t_d]]` of `X^d` along `(s, …, s)` is the
  `i`-th elementary symmetric polynomial in `t₁, …, t_d`.
- Let `s₁, …, s_m` be sections with pairwise disjoint images and `n₁ + ⋯ + n_m = d`. The addition
  map `X^{(n₁)} ×_S ⋯ ×_S X^{(n_m)} → X^{(d)}` is étale along `(n₁s₁, …, n_m s_m)`, and the
  completion of `X^{(d)}` along `n₁s₁ + ⋯ + n_m s_m` is the completed product of the completions
  of the `X^{(n_j)}` along `n_j s_j`. Hence the cotangent space of `X^{(d)}` along that section
  relative to `S` is free with basis `dσ_i^{(j)}`, `1 ≤ j ≤ m`, `1 ≤ i ≤ n_j`.
- These descriptions commute with base change in `S`.

The first statement is the theorem on symmetric functions over the ring `O_S`, with no hypothesis
on residue characteristics: the invariants of the symmetric group in `A[[t₁, …, t_d]]` are
`A[[σ₁, …, σ_d]]` for every ring `A`, and the quotient property of §1.6 of the supplier
identifies the completion of the quotient with the invariants.

*Source:* Milne, *Jacobian varieties*, §3, for symmetric powers of a smooth curve over a field;
Bosch–Lütkebohmert–Raynaud, §9.3, for the relative statement; Parent, §4.12, and Rebolledo, §2.3,
for the coordinates `σ_i`.

*Needs:* RelativeJacobiansAndIntegralCurveModels §1.6, Mathlib `MvPolynomial.esymm`,
`MvPolynomial.esymmAlgEquiv`, `MvPowerSeries`.

**Checks.**

- `d = 1`: `X^{(1)} = X` and `σ₁ = t`.
- `d = 2` over `𝔽₂`: the completion at `2s` is `𝔽₂[[t₁ + t₂, t₁t₂]]`, a power series ring in two
  variables. The quotient map `X² → X^{(2)}` is not étale at `(s, s)` in any characteristic.
- For two disjoint sections and `d = 2`, the completion at `s₁ + s₂` is `O_S[[t, t′]]` with `t`
  and `t′` the parameters at `s₁` and `s₂`; using `σ₁, σ₂` of a single parameter there would be
  wrong.

### 0.3 The Abel–Jacobi map of a symmetric power and its cotangent map

Let `X/S` be as in §0.2 with geometrically connected fibres, `J = Pic⁰_{X/S}` its relative
Jacobian, an abelian scheme over `S`, and `D₀` a relative effective Cartier divisor of degree `d`.
The map `ι_{D₀} : X^{(d)} → J`, `D ↦ [O(D − D₀)]`, is a morphism over `S`. For `S` affine,
`Cot₀(J/S) = H⁰(X, Ω¹_{X/S})`: the pullback of an invariant differential along `ι_{s}`, for a
section `s` and `d = 1`, is the corresponding differential on `X`.

Prove the cotangent formula. Let `s`, `t` be as in §0.2 and let `ω ∈ H⁰(X, Ω¹_{X/S})` have the
expansion `ω = Σ_{r ≥ 1} a_r(ω; s) t^{r−1} dt` along `s`. Then, in the cotangent space of
`X^{(d)}` along `d·s`,

`ι^* ω = Σ_{r=1}^{d} (−1)^{r−1} a_r(ω; s) dσ_r`,

and along `n₁s₁ + ⋯ + n_m s_m` as in §0.2,

`ι^* ω = Σ_{j=1}^{m} Σ_{r=1}^{n_j} (−1)^{r−1} a_r(ω; s_j) dσ_r^{(j)}`.

The formula does not depend on `D₀`. The proof pulls back to `X^d`, where `ι^*ω` is
`Σ_i ω(t_i) = Σ_r a_r Σ_i t_i^{r−1} dt_i`, and uses the identity
`Σ_i t_i^{r−1} dt_i ≡ (−1)^{r−1} dσ_r` modulo `(σ₁, …, σ_d)·Ω`, with `dσ_r = 0` for `r > d`,
which holds over `ℤ` (it is Newton's identity for the power sum `Σ_i t_i^r` divided by `r`).

Consequently, for a homomorphism `u : J → A` of abelian schemes over `S`, the map `u ∘ ι` is a
formal immersion at a point `x̄ = Σ_j n_j s̄_j` of a fibre over a point of `S` with residue field
`k`, the `s̄_j` being distinct `k`-points, if and only if the `k`-linear map
`Cot₀(A_k) → k^d`, `η ↦ (a_r(u^*η; s̄_j))_{j, r ≤ n_j}`, is surjective.

*Source:* Rebolledo, Lemma 1; Parent, Lemme 4.15 and Corollaire 4.16; DKSS, §4.

*Needs:* §§0.1–0.2, RelativeJacobiansAndIntegralCurveModels §§1.7 and 2.2,
JacobianChallengePartII §§1.2 and 2.2.

**Checks.**

- `d = 2`: `t₁ dt₁ + t₂ dt₂ = σ₁ dσ₁ − dσ₂`, so the coefficient of `a₂` at the origin is
  `−dσ₂`; the identity holds in characteristic two, where `d(t₁² + t₂²) = 0` could not be divided
  by `2`.
- `d = 1`: the formula is `ι^*ω = a₁(ω; s) dt`, the value of `ω` at `s`.
- For an elliptic curve `X = J` with `s = 0` and `d = 2`, the invariant differential has
  `a₁ ≠ 0` and the map `X^{(2)} → J` has one-dimensional fibres: the criterion fails because
  `Cot₀ J` has rank one, not two.

### 0.4 Points of degree `d` and rational points of the symmetric power

Let `X` be a smooth proper curve over `ℤ_(ℓ)`, `K` a number field of degree `d′` and `x ∈ X(K)`.
Define `x^{(K)} ∈ X^{(d′)}(ℚ)` as the divisor `Σ_τ τ(x)`, the sum over the `d′` embeddings `τ` of
`K` in an algebraic closure of `ℚ`; it is `[K : ℚ(x)]` times the closed point of `X_ℚ` that is
the image of `x`. Prove:

- `X^{(d′)}(ℚ) = X^{(d′)}(ℤ_(ℓ))`, and the section corresponding to `x^{(K)}` is the push-forward
  of the section `Spec O_{K,(ℓ)} → X` extending `x`, where `O_{K,(ℓ)}` is the semilocal ring of
  `K` at `ℓ`.
- *Fibre formula.* `red_ℓ(x^{(K)}) = Σ_{𝔏 ∣ ℓ} e_𝔏 Σ_ρ ρ(x̄_𝔏)`, where `𝔏` runs over the primes
  of `K` above `ℓ`, `e_𝔏` is the ramification index, `x̄_𝔏 ∈ X(κ(𝔏))` is the reduction of `x`, and
  `ρ` runs over the embeddings of `κ(𝔏)` in an algebraic closure of `𝔽_ℓ`.
- In particular, if `c ∈ X(ℤ_(ℓ))` and `x̄_𝔏 = c̄` for every `𝔏 ∣ ℓ`, then `x^{(K)}` lies in the
  residue class of `d′·c̄`.
- For a `ℚ`-rational effective divisor `D` of degree `d′ ≤ d` and a point `c ∈ X(ℚ)`,
  `D + (d − d′)c ∈ X^{(d)}(ℚ)`, and `red_ℓ` is additive.

*Source:* DKSS, §1 (the discussion before Lemma 1.5); Rebolledo, §2.1.

*Needs:* §0.2, RelativeJacobiansAndIntegralCurveModels §1.6, ModularCurvesPartII §13.2,
Mathlib `NumberField`, `Ideal.sum_ramification_inertia`.

**Checks.**

- For `K = ℚ(i)`, `ℓ = 5 = (2 + i)(2 − i)` and a point reducing to two different `𝔽₅`-points, the
  reduction is the sum of the two; for `ℓ = 2`, ramified, it is twice an `𝔽₂`-point; for `ℓ = 3`,
  inert, it is a closed point of degree two or twice an `𝔽₃`-point. In every case the degree is
  `Σ e_𝔏 f_𝔏 = 2`.
- If `x ∈ X(ℚ)` is regarded as a `K`-point, `x^{(K)} = d′·x`.

## Layer 1: torsion points and points of modular curves

### 1.1 The cuspidal property

Let `p ≥ 5` be a prime and `d ≥ 1`. Say that `C(d, p)` holds if every `ℚ`-rational effective
divisor of degree `d` on `X₁(p)_ℚ` is a sum of `d` rational cusps, equivalently if the map
`(rational cusps)^d → X₁(p)^{(d)}(ℚ)` is surjective. Prove:

- `C(d, p)` implies `C(d′, p)` for every `d′ ≤ d`.
- If `C(d, p)` holds, then no elliptic curve over a number field of degree at most `d` has a
  point of order `p`; in particular `p ∉ S(d′)` for `d′ ≤ d`.
- Conversely, if `p > 2d + 1` and `p ∉ S(d′)` for every `d′ ≤ d`, then `C(d, p)` holds.

For the first, add `(d − d′)` times a rational cusp. For the second, a point `P` of order `p` on
`E/K` gives a noncuspidal point `x = (E, P)` of `X₁(p)(K)` and `x^{(K)}` is a rational effective
divisor of degree `[K:ℚ] ≤ d` with noncuspidal support. For the third, the cusps that are not
rational form one Galois orbit of `(p − 1)/2 > d` points, so a rational effective divisor of
degree `d` that is not a sum of rational cusps contains a noncuspidal closed point of degree at
most `d`.

*Source:* DKSS, Definition 1.1 and Lemma 1.5.

*Needs:* §§0.4 and 1.3, ModularCurves Layer 10, AdelicImagesAndModularCurves §6.3.

**Checks.**

- `C(1, p)` says that `X₁(p)(ℚ)` consists of the `(p − 1)/2` rational cusps. It holds for every
  prime `p ≥ 11` (EisensteinIdealAndRationalTorsion §8.8) and fails for `p = 5` and `p = 7`,
  where `X₁(p)` has genus zero.
- `C(d, p)` is stronger than `p ∉ S(d)`: it excludes every degree `d′ ≤ d`, which is what makes
  it monotone in `d`.

### 1.2 Reduction of a point of prime-power order

Let `K` be a number field, `E` an elliptic curve over `K`, `P ∈ E(K)` a point of order `pⁿ` with
`n ≥ 1`, and `𝔏` a prime of `K` with residue field of `ℓ^f` elements, `ℓ ≠ p`. Let `𝓔` be the
Néron model of `E` at `𝔏`, `𝓔⁰_k` the identity component of its closed fibre and `P̄` the reduction
of `P`. Reduction is injective on the points of order prime to `ℓ`, so `P̄` has order `pⁿ`. Prove:

1. if `E` has good reduction at `𝔏`, then `pⁿ ≤ (1 + ℓ^{f/2})²`;
2. if `E` has additive reduction, then `pⁿ ≤ 4`;
3. if `E` has nonsplit multiplicative reduction, then `pⁿ` divides `2(ℓ^f + 1)`;
4. if `E` has split multiplicative reduction and `P̄ ∈ 𝓔⁰_k`, then `pⁿ` divides `ℓ^f − 1`.

Hence if `pⁿ > 2(1 + ℓ^f)`, then `E` has split multiplicative reduction at `𝔏` and `P̄` does not
lie in the identity component. If `n = 1` and `p > (1 + ℓ^{f/2})²`, the same conclusion holds: in
case 2 a prime `p` is at most `3`, and in case 3 a prime `p ≠ 2` divides `ℓ^f + 1`, while
`(1 + ℓ^{f/2})² > max(5, ℓ^f + 1)`.

In case 2 the identity component is the additive group, whose points have order a power of `ℓ`,
and the group of components has order at most `4`. In case 3 the identity component has
`ℓ^f + 1` rational points and the rational components form a group of order at most `2`. In case
1 the bound is Hasse's.

*Source:* Parent, Proposition 1.3 and the remark after it; Rebolledo, §2.1; DKSS, proof of
Lemma 1.9.

*Needs:* EllipticCurves Layer 3, EllipticCurves Layer 4,
NeronModelsAndSemistableAbelianVarieties §§2.2 and 6.5–6.6,
RelativeJacobiansAndIntegralCurveModels §4.2, Tau Ceti
`TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean`.

**Checks.**

- `ℓ = 3`, `f = 1`: the four bounds are `7`, `4`, a divisor of `8`, and a divisor of `2`. An
  elliptic curve over `ℚ` with a rational point of order `7` therefore has, at `3`, either split
  multiplicative reduction with the point outside the identity component, or good reduction with
  exactly seven points, the largest number Hasse's bound allows.
- In case 2 the points of order prime to `ℓ` inject into the group of components. A point of
  order `4` requires a fibre of type `I_n^*` with `n` odd, whose group of components is `ℤ/4`; for
  type `I₀^*` the group is `(ℤ/2)²` and the order is at most `2`.
- For `ℓ = 2`, `f = 1` and `n = 1`: `(1 + √2)² ≈ 5.83`, so a point of prime order `p ≥ 7` over a
  field with a prime of degree one above `2` reduces outside the identity component of a split
  multiplicative fibre there.

### 1.3 The closed fibre of `X₁(p)^{(d)}` for large `p`

Let `p ≥ 5` be a prime. Prove the description of the cusps of `X₁(p)` over `ℤ[1/p]` in the model
of the Conventions: the reduced cusp scheme is the disjoint union of `(p − 1)/2` copies of
`Spec ℤ[1/p]`, which are the cusps above `0` and have width `p`, and of
`Spec ℤ[1/p][ζ_p + ζ_p⁻¹]`, the cusps above `∞`, of width one. The `I_a`, `a ∈ Δ`, permute the
rational cusps simply transitively. A closed point of the fibre `X₁(p)_{𝔽_ℓ}`, `ℓ ≠ p`, of
residue degree `f` is either the reduction of a rational cusp (and then `f = 1`), or a cusp above
`∞`, in which case `ℓ^f ≡ ±1` modulo `p`, or a noncuspidal point, represented by a pair `(E, P)`
over `𝔽_{ℓ^f}` with `P` of order `p`.

Deduce: if `ℓ ≠ p` is a prime and `p > (ℓ^{d/2} + 1)²`, then every point of
`X₁(p)^{(d)}(𝔽_ℓ)` is a sum of `d` reductions of rational cusps. Indeed a noncuspidal closed point
of degree `f ≤ d` would give `p ≤ #E(𝔽_{ℓ^f}) ≤ (ℓ^{f/2} + 1)²`, and a cusp above `∞` of degree
`f ≤ d` would give `p ≤ ℓ^f + 1`.

Consequently, for such `ℓ` and `p`, every point of `X₁(p)^{(d)}(ℚ)` lies in the residue class of
a sum of rational cusps, and its image in `X₀(p)^{(d)}(ℚ)` lies in the residue class of `d·0̄`.

*Source:* DKSS, Lemmas 1.7 and 1.9 and the discussion between them (in the model with the roles
of `0` and `∞` exchanged).

*Needs:* §0.4, ModularCurves §§10.1–10.3 and 10.5, ModularCurvesPartII §6.3, EllipticCurves
Layer 3.

**Checks.**

- The widths add up to the degree of `j`: `p·(p − 1)/2 + (p − 1)/2 = (p² − 1)/2`.
- `ℓ = 3`: the condition is `p ≥ 41` for `d = 3`, `p ≥ 101` for `d = 4` (the bound is `100`) and
  `p ≥ 277` for `d = 5`. `ℓ = 2`, `d = 3`: `p ≥ 17`.
- `p = 7`, `ℓ = 2`, `d = 1`: `7 > (√2 + 1)²`, and indeed `X₁(7)(𝔽₂)` consists of the three
  reductions of rational cusps: no elliptic curve over `𝔽₂` has seven points, and
  `2 ≢ ±1` modulo `7`.
- `p = 7`, `ℓ = 2`, `d = 3`: `2³ ≡ 1` modulo `7`, and the three cusps above `∞` form one closed
  point of degree three of `X₁(7)_{𝔽₂}`, which is a point of `X₁(7)^{(3)}(𝔽₂)` and not a sum of
  reductions of rational cusps. Here `7 < (2^{3/2} + 1)²`.

### 1.4 The cusps `0` and `∞` at general level, and isogenous curves

Let `R` be a discrete valuation ring with fraction field `F` and residue characteristic not
dividing `N`, `E` an elliptic curve over `F` with split multiplicative reduction, and `C ⊂ E` a
cyclic subgroup of order `N` defined over `F`. Let `Φ` be the group of components of the Néron
model of `E`. Prove: the section of `X₀(N)` over `R` defined by `(E, C)` meets the cusp `0` if and
only if `C(F̄) → Φ` is injective, and meets the cusp `∞` if and only if `C` reduces into the
identity component. At prime level this is EisensteinIdealAndRationalTorsion §7.1; the proof at
level `N` is the same, with the contraction of the Néron polygon on which `C` is ample.

Prove Parent's quotient lemma. Let `K` be a number field, `E/K` an elliptic curve, `P ∈ E(K)` of
order `pⁿ`, `1 ≤ k ≤ n`, and `𝔏` a prime of `K` not above `p` at which `E` has split multiplicative
reduction and `p^{k−1}P` does not reduce into the identity component. Put `E′ = E/⟨p^k P⟩` and
let `P′` be the image of `P`, of order `p^k`. Then `E′` has split multiplicative reduction at `𝔏`
and the reduction of `P′` has order exactly `p^k` in the group of components of the Néron model of
`E′`. Hence the point `(E′, ⟨P′⟩)` of `X₀(p^k)(K)` reduces to the cusp `0` at `𝔏`.

The proof shows that the quotient of the Néron model of `E` by the étale group generated by
`p^k P` is smooth and separated, so it is an open subgroup scheme of the Néron model of `E′`, and
its formation commutes with passage to the closed fibre because the order of the group is
invertible.

*Source:* Parent, Lemme 1.4 and Proposition 2.1; Deligne–Rapoport, VII §§1–2, for the cusps.

*Needs:* ModularCurvesPartII §§2.1–2.7, 3.1–3.7, 4.1 and 5.2–5.3,
EisensteinIdealAndRationalTorsion §7.1, NeronModelsAndSemistableAbelianVarieties §§1.2–1.3 and
2.2, ModularCurves §0.10.

**Checks.**

- For a Tate curve `𝔾_m/q^ℤ` over `F` with `v(q) = m`, `Φ = ℤ/m`. The subgroup `μ_N` gives the
  cusp `∞`. If `F` contains an `N`-th root `u` of `q`, then `N ∣ m`, the subgroup generated by `u`
  maps isomorphically onto the subgroup of order `N` of `Φ`, and it gives the cusp `0`.
- `N = p²` and `C` generated by a point whose multiple by `p` lies in the identity component
  and which does not itself: the section meets a cusp other than `0` and `∞`. Parent's lemma
  replaces `(E, C)` by `(E/⟨pP⟩, ⟨P′⟩)` at level `p`, which meets `0`.
- If `p^{k−1}P` reduces into the identity component the conclusion fails: with `k = n = 1` and
  `P` reducing into `𝔾_m`, the pair `(E, ⟨P⟩)` meets `∞`.

### 1.5 Torsion of one curve over extensions of bounded degree

Let `E₀` be an elliptic curve over a number field `K₀`, `𝔮` a prime of `K₀` of good reduction with
residue field of `Q` elements and residue characteristic `ℓ`, and `D ≥ 1`. Prove: for every
extension `K′/K₀` of degree at most `D`, the subgroup of `E₀(K′)` of points of order prime to `ℓ`
has at most `(1 + Q^{D/2})²` elements. In particular, for a prime `p ≠ ℓ`, the orders of the
points of `p`-power order of `E₀` over all extensions of `K₀` of degree at most `D` are bounded.

*Source:* Kamienny–Mazur 1995, §1, the lemma in the proof of the proposition (p. 84), which bounds
the whole torsion subgroup and omits its proof. The bound here is derived from the sections the
*Needs:* line cites: a prime of `K′` above `𝔮` has a residue field of `Q^f` elements with
`f ≤ D`, `E₀` has good reduction there, the points of order prime to `ℓ` inject into the points
of the reduction, and the Hasse bound counts at most `(1 + Q^{f/2})²` of them.

*Needs:* EllipticCurves Layer 3, RelativeJacobiansAndIntegralCurveModels §4.2,
NeronModelsAndSemistableAbelianVarieties §6.5.

**Checks.**

- Without the bound on the degree the statement is false: over `K₀(E₀[pⁿ])` there are `p^{2n}`
  points.
- `D = 1`, `K₀ = ℚ`, `ℓ = 3`: at most `7` points of order prime to `3`, the bound of §1.2.

## Layer 2: winding elements and winding quotients

### 2.1 The winding element of `X₀(N)`

Let `N ≥ 1` and `X = X₀(N)`. The ring `𝕋` acts on `H₁(X(ℂ), ℤ)` and on `H₁(X(ℂ), cusps; ℤ)` by
push-forward along the Hecke correspondences, compatibly with the inclusion and with the boundary
map to the divisors of degree zero on the cusps, and `∫_{tγ} ω = ∫_γ tω` for `t ∈ 𝕋`, a relative
class `γ` and `ω ∈ H⁰(X_ℂ, Ω¹)`. Integration identifies `H₁(X(ℂ), ℝ)` with the real dual of
`H⁰(X_ℂ, Ω¹)`. The *Drinfeld–Manin retraction* is the map
`π : H₁(X(ℂ), cusps; ℚ) → H₁(X(ℂ), ℚ)` characterized by `∫_{π(ξ)} ω = ∫_ξ ω` for all `ω`; the
class `π(ξ)`, a priori real, is rational. It is `𝕋`-linear and is the identity on `H₁(X(ℂ), ℚ)`.

Define the *winding element* `e = π({∞, 0}) ∈ H₁(X(ℂ), ℚ)`. Prove:

- `∫_e f(q) dq/q = L(f, 1)` for every `f ∈ S₂(Γ₀(N))`, where `L(f, s)` is the analytic
  continuation of `Σ a_n(f) n^{−s}`.
- `e` is fixed by the involution of `H₁` induced by complex conjugation of `X(ℂ)`, and
  `w_N e = −e` for the Fricke involution `w_N`.
- For `r ≥ 1` prime to `N`, `T_r` multiplies the cusps `0` and `∞` by `σ₁(r)` in the group of
  divisors on the cusps. Hence `(T_r − σ₁(r)){∞, 0}` lies in `H₁(X(ℂ), ℤ)` and equals
  `(T_r − σ₁(r)) e`, and `(T_r − σ₁(r)) 𝕋e ⊂ H₁(X(ℂ), ℤ)`.
- At a prime level `p`, `n_p e ∈ H₁(X(ℂ), ℤ)` for `n_p` the numerator of `(p − 1)/12`, and no
  smaller positive multiple of `e` is integral.

For the last statement, `e` is the winding element of EisensteinIdealAndRationalTorsion §4.1
(the same path from `∞` to `0`): the class of `e` in `J₀(p)(ℂ) = H₁(X(ℂ), ℝ)/H₁(X(ℂ), ℤ)` is the
cuspidal class `c = [0] − [∞]`, so for an integer `m` the class `me` is integral exactly when
`mc = 0`, and `c` has exact order `n_p` by its §1.4.

*Source:* Mazur 1977, II §18, for the winding element at prime level; Merel 1996, §1; Parent,
§1.2; DKSS, §2 and Definition 2.1.

*Needs:* ModularSymbolsPadicLFunctions §§0.2, 0.6–0.8, 1.1 and 1.2, ModularCurvesPartII §§6.1, 7.2,
13.2 and 14.12, EisensteinIdealAndRationalTorsion §§1.4 and 4.1, Tau Ceti
`TauCeti.ModularSymbols.periodMap_injective`.

**Checks.**

- For the formal expansion `f = q + 2q²`, the path from `∞` to `0` is `q` from `0` to `1`, and
  `∫_0^1 (1 + 2q) dq = 2 = Σ a_n/n`; with the path `{0, ∞}` the value is `−2`, as in
  EllipticCurveModularityPartII §6.0d.
- `N = 13`: `X₀(13)` has genus zero and `e = 0`.
- `N = 11`: `e • ξ(3) = 1/5` in the notation of §4.3, and `5e` is integral; `n₁₁ = 5`.
- `r = 2`, `N` odd: the boundary of `(T₂ − 3){∞, 0}` is `(3 − 3)([0] − [∞]) = 0`.

### 2.2 The winding ideal and the winding quotient

The *winding ideal* is `I_e = {t ∈ 𝕋 : te = 0}`. Prove:

- `t ↦ te` induces an isomorphism of `𝕋`-modules `𝕋/I_e ≅ 𝕋e`, and `𝕋e` is a free `ℤ`-module of
  finite rank, so `I_e` is saturated in `𝕋`.
- `𝕋 ⊗ ℚ` is the product of the rings `R_f`, one for each Galois orbit of newforms `f` of a level
  `M` dividing `N`, where `R_f` is the image of `𝕋 ⊗ ℚ` in the endomorphisms of the span of the
  forms `g(δz)`, `g` in the orbit of `f` and `δ ∣ N/M`. If `L(f, 1) ≠ 0`, then
  `I_e ∩ R_f = 0`; if `L(f, 1) = 0`, then `R_f ⊂ I_e ⊗ ℚ`. Hence `I_e ⊗ ℚ` is the product of
  the `R_f` with `L(f, 1) = 0`. Nonvanishing of `L(f, 1)` depends only on the orbit.
- The *winding quotient* `J_e = J₀(N)/I_e J₀(N)` is the quotient by the abelian subvariety
  generated by the images `t J₀(N)`, `t ∈ I_e`. It is an abelian variety over `ℚ` with good
  reduction outside `N`; a homomorphism from `J₀(N)` that vanishes on those images factors
  uniquely through `J_e`; `𝕋` acts on `J_e` through `𝕋/I_e`; and
  `Cot₀(J_e) = S₂(Γ₀(N), ℚ)[I_e]`, of dimension `rank_ℤ 𝕋e`.
- `w_N` preserves `I_e J₀(N)` and induces an automorphism of `J_e`.
- For a prime level, `J_e` is the quotient `A_e` of EllipticCurveModularityPartII §6.0d.

For the second statement, `∫_e g(δz) dz = δ⁻¹ ∫_e g(z) dz`, and the operators at the primes
dividing `N` act on the span of the `g(δz)` through a ring of the form
`K_f[X₁, …, X_k]/(monomial relations)`, in which the translates by `δ` are the monomials; an
element of `R_f` killing `e` is then zero coefficient by coefficient. For the fourth, `I_e J₀(N)`
is the sum of the isotypic abelian subvarieties, for the operators prime to `N`, of the orbits
with `L(f, 1) = 0`, and `w_N` commutes with those operators.

*Source:* Parent, §1.2 and §3.8, Lemme 3.10; Merel 1996, §1; DKSS, Definition 2.1.

*Needs:* §2.1, ModularCurvesPartII §§7.5–7.6, 9.4, 13.3, 13.6 and 16.2,
HeightsRationalPointsAndObstructions §1.0, EllipticCurveModularityPartII §§6.0d–6.0e,
ModularForms Layer 3, ModularForms Layer 5.

**Checks.**

- `N = 11`: `S₂` is spanned by one newform with `L(f, 1) ≠ 0`; `I_e = 0` and `J_e = J₀(11)`.
- `N = 37`: `J₀(37)` is isogenous to a product of two elliptic curves, one of rank one with
  `L(f, 1) = 0` and one of rank zero; `𝕋e` has rank one and `J_e` is the second curve.
- `N = 43`: `𝕋e` has rank two and `J_e` has dimension two; the elliptic curve of conductor `43`
  has rank one and is killed.
- `N = 22`: both forms are old, from level `11`; `U₂` has characteristic polynomial
  `X² + 2X + 2` on them, `𝕋 ⊗ ℚ = ℚ(i)`, and `I_e = 0`. A definition of `J_e` through the new
  quotient alone would give zero here.

### 2.3 Finiteness of the rational points of the winding quotient

Prove: for every `N ≥ 1`, `J_e` is isogenous over `ℚ` to the product, over the Galois orbits of
newforms `f` of level `M ∣ N` with trivial character and `L(f, 1) ≠ 0`, of `σ₀(N/M)` copies of
the abelian variety `A_f`, where `σ₀` counts divisors. Consequently `J_e(ℚ)` is finite.

The isogeny decomposition of `J₀(N)` into the `A_f` with these multiplicities is the
decomposition of the supplier; §2.2 selects the factors. Finiteness of `A_f(ℚ)` for
`L(f, 1) ≠ 0` is the rank-zero theorem of the supplier, and finiteness passes through isogenies
over `ℚ`.

*Source:* Parent, Théorème 1.5 and §3.8 (Théorème 3.9); Merel 1996, §1, at prime level; the
rank-zero input is the theorem of Kolyvagin and Logachev.

*Needs:* §2.2, EllipticCurveModularityPartII §6.0e, ModularCurvesPartII §§16.2 and 16.5–16.6,
HeightsRationalPointsAndObstructions §1.7.

**Checks.**

- `N = 37`: `J_e(ℚ)` is the group of rational points of an elliptic curve of rank zero, finite,
  while `J₀(37)(ℚ)` is infinite. The whole Jacobian cannot replace `J_e` in Layer 3.
- For `N` with `X₀(N)` of genus zero, `J_e = 0`.
- `N = 22`: `J_e = J₀(22)` is isogenous to the square of the curve of conductor `11`:
  `σ₀(22/11) = 2`.

### 2.4 Intermediate curves at prime level

Let `p ≥ 5` be a prime and `H ≤ Δ`. Under the uniformization `τ ↦ (ℂ/(ℤ + τℤ), 1/p)`,
`X_H(ℂ)` is the quotient of the completed upper half-plane by the group `Γ_H` of matrices of
`Γ₀(p)` whose lower right entry lies in `±H` modulo `p`; the cusp `0` is the rational cusp `c₀`
and `q = exp(−2πi/(pτ))`. Define `e_H = π_H({∞, 0}) ∈ H₁(X_H(ℂ), ℚ)` with the Drinfeld–Manin
retraction of `X_H`, the winding ideal `I_{e,H} = Ann_{𝕋_H}(e_H)` and the winding quotient
`J_H^e = J_H/I_{e,H} J_H`. Prove:

- For `H = Δ` these are `e`, `I_e` and `J_e` of level `p`: on `J₀(p)` the upper and lower
  operators coincide, because `T_r` is its own Rosati transpose for `p ∤ r` and
  `U_p = −w_p` commutes with `w_p`.
- `𝕋_H ⊗ ℚ` is a product of number fields, one for each Galois orbit of newforms of level `p`
  whose character is trivial on `±H`; `I_{e,H} ⊗ ℚ` is the product of the fields of the orbits
  with `L(f, 1) = 0`; and `J_H^e` is isogenous to the product of the `A_f` over the orbits with
  `L(f, 1) ≠ 0`.
- `J_H^e(ℚ)` is finite.
- If `t ∈ 𝕋_H` and `t·I_{e,H} = 0`, then `t` factors through `J_H → J_H^e`, and `t(J_H(ℚ))` is
  finite.
- Let `t₀ ∈ 𝕋_H` have characteristic polynomial `∏ P_i^{e_i}` on `H⁰(X_{H,ℚ}, Ω¹)`, with the
  `P_i` distinct and irreducible over `ℚ`. Let `I` be the set of `i` with `e_i ≥ 2` or
  `(∏_{j ≠ i} P_j^{e_j})(t₀) e_H = 0`. Then `t₁ = ∏_{i ∈ I} P_i^{e_i}(t₀)` satisfies
  `t₁·I_{e,H} = 0`.
- *Torsion.* Let `l ≠ p` be a prime and `x ∈ J_H(ℚ)` a torsion point; assume `l` odd or `x` of
  odd order. Then `(T_l − δ_l⁻¹ − l) x = 0`. Hence, for `t₁` with `t₁·I_{e,H} = 0` and an odd
  prime `l ≠ p`, the element `t = t₁ (T_l − δ_l⁻¹ − l)` satisfies `t(J_H(ℚ)) = 0`.

The space of weight-two forms of level one is zero, so every form of level `p` is new and
`𝕋_H ⊗ ℚ` is semisimple. Finiteness is Kato's theorem for abelian varieties isogenous to a
product of `A_f` with nonvanishing `L(A, 1)`, at an admissible prime, with the constituents with
complex multiplication covered by the supplier named below. The torsion statement is the
transpose of the Eichler–Shimura relation: on the reduction modulo `l`, `T_l = V + δ_l⁻¹ F` with
`F` the Frobenius and `FV = l`, a rational torsion point reduces to a point fixed by `F`, and
reduction is injective on the torsion in question.

*Source:* DKSS, Definition 2.1, Theorem 2.2, Proposition 2.3, Proposition 5.1 and Corollary 5.2;
Parent 2000, Lemme 1.9 and Proposition 1.8; Kato, Corollary 14.3.

*Needs:* §§2.1–2.2, ModularCurves Layer 10, ModularCurvesPartII §§6.1, 13.2–13.4, 13.6, 16.2 and
17.2, KatoEulerSystems §7.9, ModularIwasawaMainConjecturesPartII §8.7a,
RelativeJacobiansAndIntegralCurveModels §4.2, ModularSymbolsPadicLFunctions §§0.5–0.8.

**Checks.**

- The sign in the torsion statement: on a point fixed by `F`, `V` acts by `l` and `δ_l⁻¹ F` by
  `δ_l⁻¹`. For `H = Δ` the operator is `T_l − 1 − l`, which kills the cuspidal class
  `[0] − [∞]`.
- `l = 2` and a point of order two: the statement does not apply, and reduction modulo `2` is
  not injective on `2`-torsion in general.
- If `t₀` has squarefree characteristic polynomial with factors `P₁, P₂` and
  `P₂(t₀) e_H ≠ 0 = P₁(t₀) e_H`, then `I = {2}` and `t₁ = P₂(t₀)`: it kills the factor on which
  `e_H` vanishes and is invertible on the other.
- `p = 43`, `H = Δ`: `J_Δ^e` has dimension two. A formal immersion of the third symmetric power
  of `X₀(43)` into it is impossible, which is why Layer 5 uses a proper subgroup `H` there.

## Layer 3: Kamienny's criterion

### 3.1 Integral duality between the Hecke algebra and differentials

Let `N ≥ 1`, `X = X₀(N)` over `ℤ[1/N]` and `S = H⁰(X, Ω¹_{X/ℤ[1/N]})`, a free `ℤ[1/N]`-module
with `S ⊗ ℚ = S₂(Γ₀(N), ℚ)`. For `ω ∈ S` write `ω = Σ_{r ≥ 1} a_r(ω) q^{r−1} dq` in the Tate
parameter at `∞`. Prove:

- The fibres of `X` over `ℤ[1/N]` are geometrically connected; for every prime `ℓ ∤ N`,
  `S ⊗ 𝔽_ℓ = H⁰(X_{𝔽_ℓ}, Ω¹)` and the expansion map on it is injective.
- `S` is the set of `ω ∈ S ⊗ ℚ` with all `a_r(ω) ∈ ℤ[1/N]`.
- `𝕋` preserves `S`, and `a₁(T_r ω) = a_r(ω)` for all `r ≥ 1`.
- The pairing `𝕋[1/N] × S → ℤ[1/N]`, `(t, ω) ↦ a₁(tω)`, is perfect. Equivalently
  `S ≅ Hom_ℤ(𝕋, ℤ[1/N])` as `𝕋`-modules, and the tangent space of `J₀(N)` over `ℤ[1/N]` at zero
  is free of rank one over `𝕋[1/N]`.

For the last, the rational pairing of the supplier is perfect; `ω ↦ (t ↦ a₁(tω))` maps `S` into
`Hom(𝕋, ℤ[1/N])` injectively; and a homomorphism `φ` is the image of the form with coefficients
`φ(T_r)`, which lies in `S` by the second statement.

*Source:* Parent, §4.1 (Théorème 4.2); Mazur 1977, II §§4 and 9, at prime level.

*Needs:* ModularCurvesPartII §§4.8, 5.2–5.3, 6.1, 7.2, 7.5–7.6, 13.2, 13.6 and 13.7,
JacobianChallengePartII §1.2.

**Checks.**

- `N = 11`: `S = ℤ[1/11]·ω` with `ω` the newform, `𝕋 = ℤ`, and the pairing is `(n, cω) ↦ nc`.
- The statement is over `ℤ[1/N]`: at a prime dividing `N` the expansion at `∞` alone does not
  detect a differential on a reducible fibre.
- The pairing with `a₂` in place of `a₁` is not perfect in general: at `N = 11` it has image
  `a₂(f)ℤ[1/11] = 2ℤ[1/11]`.

### 3.2 The cotangent space of the winding quotient

Let `ℓ` be an odd prime not dividing `N`, and let `𝒥` and `𝒥_e` be the abelian schemes over
`ℤ_(ℓ)` with generic fibres `J₀(N)` and `J_e`. Prove:

- the quotient map induces an injection `Cot₀(𝒥_e) → Cot₀(𝒥) = S ⊗ ℤ_(ℓ)` with torsion-free
  cokernel, whose image is `(S ⊗ ℤ_(ℓ))[I_e]`;
- its reduction `Cot₀(𝒥_{e,𝔽_ℓ}) → Cot₀(𝒥_{𝔽_ℓ}) = H⁰(X_{𝔽_ℓ}, Ω¹)` is injective;
- under §3.1, `(S ⊗ ℤ_(ℓ))[I_e] ≅ Hom_ℤ(𝕋e, ℤ_(ℓ))`, a differential `ω` corresponding to
  `te ↦ a₁(tω)`, and therefore `Cot₀(𝒥_{e,𝔽_ℓ}) ≅ Hom(𝕋e/ℓ𝕋e, 𝔽_ℓ)`.

The first statement is the exactness of cotangent spaces of Néron models along a quotient with
connected kernel when the absolute ramification index is less than `ℓ − 1`, which for `ℤ_(ℓ)`
means `ℓ` odd.

*Source:* Parent, §4.8 (Théorème 4.9 and Proposition 4.10), where the base is `ℤ[1/2N]`; Mazur
1978, §1 and Corollary 1.1.

*Needs:* §§2.2 and 3.1, NeronModelsAndSemistableAbelianVarieties §§1.2–1.3 and 6.4d.

**Checks.**

- If `I_e = 0` the statement is §3.1 tensored with `ℤ_(ℓ)`.
- `ℓ = 2` is excluded because `e < ℓ − 1` fails for `ℤ_(2)`, where `e = 1`. Connectedness of the
  kernel is needed for every `ℓ`: multiplication by `ℓ` on an elliptic curve with good reduction
  at `ℓ` has finite kernel and pulls an invariant differential back to `ℓ` times itself, so the
  image of its cotangent map is not saturated.
- `N = 37`: `Cot₀(𝒥_e)` is the line of the form with `L(f, 1) ≠ 0`, saturated in the rank-two
  lattice `S ⊗ ℤ_(ℓ)` for every odd `ℓ ≠ 37`.

### 3.3 Kamienny's criterion

Let `N ≥ 1`, `d ≥ 1` and `ℓ` an odd prime not dividing `N`. Let
`f_d : X₀(N)^{(d)} → 𝒥_e` over `ℤ_(ℓ)` be the composite of `ι_{d·∞}` (§0.3) with the quotient
map. Prove that the following are equivalent:

1. `f_d` is a formal immersion at the point `d·∞̄` of the fibre at `ℓ`;
2. the images of `T₁e, …, T_d e` in `𝕋e/ℓ𝕋e` are linearly independent over `𝔽_ℓ`.

By §§0.3 and 3.2 the cotangent map of `f_d` at `d·∞̄` is
`Hom(𝕋e/ℓ𝕋e, 𝔽_ℓ) → 𝔽_ℓ^d`, `φ ↦ ((−1)^{r−1} φ(T_r e))_{r ≤ d}`, and the residue fields are
`𝔽_ℓ`.

Prove the two sufficient conditions, for every prime `ℓ` (odd or not):

3. Let `s` be a prime not dividing `N`. If the images of `T_i{0, ∞}`, `1 ≤ i ≤ sd`, in
   `H₁(X₀(N)(ℂ), cusps; ℤ) ⊗ 𝔽_ℓ` are linearly independent, then 2 holds.
4. Let `η ∈ 𝕋` with `ηe ∈ H₁(X₀(N)(ℂ), ℤ)`. If the images of `ηT₁e, …, ηT_d e` in
   `H₁(X₀(N)(ℂ), ℤ) ⊗ 𝔽_ℓ` are linearly independent, then 2 holds.

For 4, a relation `Σ λ_i T_i e ∈ ℓ𝕋e` gives `Σ λ_i ηT_i e ∈ ℓ η𝕋e ⊂ ℓ H₁(X₀(N)(ℂ), ℤ)`. For 3,
multiply such a relation, with `λ_k` its last coefficient not divisible by `ℓ`, by
`T_s − s − 1`: by §2.1 the result is a relation among the `T_j{0, ∞}`, `j ≤ sk`, in
`ℓ H₁(X₀(N)(ℂ), cusps; ℤ)`, and by `T_s T_i = T_{si} + s T_{i/s}` (the last term only if
`s ∣ i`) the coefficient of `T_{sk}{0, ∞}` is `λ_k`.

*Source:* Parent, Théorème 1.6 and §4.12 (Théorème 4.17); Kamienny 1992 for prime level;
Rebolledo, Theorem 5; DKSS, Proposition 6.3 and Corollary 6.4 for 4 with `η = T₂ − 3`.

*Needs:* §§0.1–0.3, 2.1–2.2 and 3.1–3.2.

**Checks.**

- `N = 11`, `d = 1`: `𝕋e` has rank one, `T₁e = e` generates it, and `f₁` is the Abel–Jacobi
  isomorphism of `X₀(11)` with its Jacobian, a formal immersion everywhere.
- `d` larger than the rank of `𝕋e` makes 2 fail for every `ℓ`: `N = 37`, `d = 2`.
- `N = 73`, `d = 3`: the rank of `𝕋e` is three, and `T₁e, T₂e, T₃e` span a subgroup of rank
  two, so 2 fails for every `ℓ` although the dimension of `J_e` is `d`.
- In 4 with `η = T_s − s − 1` and `s ∣ N` the hypothesis `ηe ∈ H₁(ℤ)` can fail; in 3 the
  relation `T_sT_i = T_{si} + sT_{i/s}` requires `s ∤ N`.

### 3.4 Rational points in the residue class of a multiple of a cusp

Let `N ≥ 1`, `d ≥ 1` and `ℓ` an odd prime not dividing `N`, and suppose that condition 2 of §3.3
holds. Prove:

- If `x ∈ X₀(N)^{(d)}(ℚ)` and `red_ℓ(x) = d·∞̄`, then `x = d·∞`.
- The Fricke involution extends to an involution `w_N` of `X₀(N)` over `ℤ[1/N]` exchanging the
  sections `0` and `∞`. Hence if `x ∈ X₀(N)^{(d)}(ℚ)` and `red_ℓ(x) = d·0̄`, then `x = d·0`.
- *Prime level.* If `N = p` is prime and `p > (1 + ℓ^{d/2})²`, then `C(d, p)` holds.
- *General level.* There are no number field `K` of degree at most `d`, elliptic curve `E` over
  `K` and `K`-rational cyclic subgroup `C` of order `N` such that at every prime `𝔏` of `K` above
  `ℓ` the curve `E` has split multiplicative reduction and `C` injects into the group of
  components.

For the first, `f_d(x)` and `f_d(d·∞) = 0` are points of the finite group `J_e(ℚ)` with the same
reduction; reduction modulo an odd prime of good reduction is injective on torsion, so they are
equal, and §0.1 applies. For the third, §1.3 puts the image in `X₀(p)^{(d)}(ℚ)` of a point of
`X₁(p)^{(d)}(ℚ)` in the residue class of `d·0̄`; it is then `d·0`, and the cusps of `X₁(p)` above
`0` are the rational cusps. For the fourth, §§1.4 and 0.4 put `x^{(K)} + (d − [K:ℚ])·0`, with
`x = (E, C)`, in the residue class of `d·0̄`, and `x` is not a cusp.

*Source:* Rebolledo, Theorem 3 (Mazur–Kamienny); Parent, §1.2 and §4.12; DKSS, Lemma 1.7 and
Corollary 4.3.

*Needs:* §§0.1, 0.4, 1.1, 1.3–1.4, 2.3 and 3.3, ModularCurvesPartII §9.8,
RelativeJacobiansAndIntegralCurveModels §4.2.

**Checks.**

- `N = 11`, `d = 1`, `ℓ = 3`: `X₀(11)(ℚ)` has five points and `X₀(11)(𝔽₃)` has five points; each
  residue class has one rational point, as the statement gives at the two cusps.
- Without condition 2 the conclusion can fail: `X₀(37)^{(2)}(ℚ)` is infinite, because `X₀(37)`
  is hyperelliptic, and a residue class of the finite set `X₀(37)^{(2)}(𝔽₃)` contains infinitely
  many of its points.
- The third statement with `d = 1`, `ℓ = 3` and `p ≥ 11` with `𝕋e ≠ 0` gives `C(1, p)`; the
  rank of `𝕋e` is `1` at `p = 17, 19, 37` and zero at `p = 13`.

### 3.5 The criterion on intermediate curves

Let `p ≥ 5` be a prime, `H ≤ Δ`, and `S_H = H⁰(X_H, Ω¹)` over `ℤ[1/p]`. For `ω ∈ S_H` write
`ω = Σ a_r(ω; c₀) q^{r−1} dq` along `c₀`, and along `I_a(c₀)` in the parameter `q ∘ I_a⁻¹`. Prove:

- the fibres of `X_H` are geometrically connected, the expansion at `c₀` is injective on
  `S_H ⊗ 𝔽_ℓ = H⁰(X_{H,𝔽_ℓ}, Ω¹)` for `ℓ ≠ p`, and `S_H` is the set of rational differentials
  whose expansion at `c₀` has coefficients in `ℤ[1/p]`;
- `a₁(T_r ω; c₀) = a_r(ω; c₀)` and `a_r(ω; I_a(c₀)) = a_r(δ_a ω; c₀)`, for the operators of `𝕋_H`;
- the pairing `𝕋_H[1/p] × S_H → ℤ[1/p]`, `(t, ω) ↦ a₁(tω; c₀)`, is perfect.

Deduce the criterion. Let `ℓ ≠ p` be a prime, `t ∈ 𝕋_H`, `d = n₁ + ⋯ + n_m` with `n_j ≥ 1`, and
`a₁, …, a_m ∈ Δ` with pairwise distinct classes modulo `H`. The map
`t ∘ ι : X_H^{(d)} → J_H` over `ℤ_(ℓ)` is a formal immersion at the reduction of
`Σ_j n_j I_{a_j}(c₀)` if and only if the `d` elements

`T_r δ_{a_j} t`, `1 ≤ j ≤ m`, `1 ≤ r ≤ n_j`,

are linearly independent over `𝔽_ℓ` in `𝕋_H/ℓ𝕋_H`. Every sum of `d` rational cusps of `X_H` is of
this form, and after applying some `I_a` one may take `a₁ = 1` and `n₁ ≥ ⋯ ≥ n_m`.

Prove the theorem: let `ℓ ≠ p` be a prime with `p > (1 + ℓ^{d/2})²` and let `t ∈ 𝕋_H` be such
that `t(J_H(ℚ))` is finite, of odd order if `ℓ = 2`, and such that the criterion holds at every
sum of `d` rational cusps of `X_H`. Then `C(d, p)` holds.

The proof is that of §3.4: a point of `X₁(p)^{(d)}(ℚ)` has image `x_H` in the residue class of a
sum `y` of rational cusps (§1.3), `t(ι(x_H)) − t(ι(y))` lies in `t(J_H(ℚ))` and reduces to zero,
hence is zero, and §0.1 gives `x_H = y`.

*Source:* DKSS, Lemma 1.7, Corollary 4.4 and Proposition 5.3; Parent 2000, Théorème 1.10.

*Needs:* §§0.1–0.4, 1.1, 1.3 and 2.4, ModularCurves §§10.1–10.5, ModularCurvesPartII §§4.8,
6.1, 13.2–13.3, 13.6 and 13.7, RelativeJacobiansAndIntegralCurveModels §4.2,
JacobianChallengePartII §1.2.

**Checks.**

- `H = Δ`: there is one rational cusp, `m = 1`, and the condition is that
  `T₁t, …, T_d t` are independent in `𝕋/ℓ𝕋`.
- `H = 1`, `d = 2`: there are two kinds of points, `2c` with the condition on `t, T₂t`, and
  `c + I_a(c)` with the condition on `t, δ_a t` for each `a ≠ ±1`. If `δ_a t = t` for some
  `a ∉ H`, the criterion fails at `c₀ + I_a(c₀)`: `t ∘ ι` then factors through the quotient by
  `I_a`, which identifies the two cusps.
- With `t = 1` and `ℓ` odd the hypothesis on `t(J_H(ℚ))` requires `J_H(ℚ)` to be finite. It is
  not for `p = 37`, where `J₀(37)(ℚ)` is infinite and `J_H` maps onto `J₀(37)`.

## Layer 4: Manin symbols and independence

### 4.1 Manin symbols for `Γ₀(N)` and the Hecke operators on `{0, ∞}`

Let `N ≥ 1`. The map sending a matrix of `SL₂(ℤ)` to its bottom row identifies `Γ₀(N)\SL₂(ℤ)` with
`ℙ¹(ℤ/N)`, the set of pairs `(c : d)` with `gcd(c, d, N) = 1` up to units; `SL₂(ℤ)` acts on the
right. Put `σ = [[0, −1], [1, 0]]` and `τ = [[0, −1], [1, −1]]`, so `(c : d)σ = (d : −c)` and
`(c : d)τ = (d : −c − d)`. The *Manin symbol* of `x = (c : d)` is
`ξ(x) = {g·0, g·∞} = {b/d, a/c} ∈ H₁(X₀(N)(ℂ), cusps; ℤ)` for any `g = [[a, b], [c, d]]` in
`SL₂(ℤ)` with bottom row `x`. Prove:

- `ξ(x) + ξ(xσ) = 0` and `ξ(x) + ξ(xτ) + ξ(xτ²) = 0`;
- *Manin's presentation.* The map `ξ : ℤ[ℙ¹(ℤ/N)] → H₁(X₀(N)(ℂ), cusps; ℤ)` is surjective, and
  its kernel is the sum of the subgroup of elements fixed by `σ` and the subgroup of elements
  fixed by `τ`;
- *Merel's formula.* For every `r ≥ 1`,
  `T_r{0, ∞} = Σ ξ(w : t)`, the sum over the integer matrices `[[u, v], [w, t]]` with
  `u > v ≥ 0`, `t > w ≥ 0` and `ut − vw = r`, where `ξ(w : t) = 0` if `gcd(w, t, N) > 1`.

*Source:* Manin 1972, §1; Merel 1994, Théorème 2 and Proposition 20; Parent, §5.1; DKSS,
Lemma 6.9.

*Needs:* §2.1, ModularSymbolsPadicLFunctions §§0.2–0.3, ModularCurvesPartII §14.12, Tau Ceti
`TauCeti.ModularSymbols.maninSymbol`, `TauCeti.ModularSymbols.maninSymbol_mul_S`,
`TauCeti.ModularSymbols.maninSymbol_add_mul_T_mul_S_add_mul_T_mul_S_sq`,
`TauCeti.ModularSymbols.span_maninSymbol_eq_top`.

**Checks.**

- `σ` exchanges `0` and `∞`, and `τ` permutes `∞ → 0 → 1 → ∞`, so the two relations are
  `{0, ∞} + {∞, 0} = 0` and `{0, ∞} + {1, 0} + {∞, 1} = 0` translated by `g`.
- `r = 1`: the only matrix is the identity and `ξ(0 : 1) = {0, ∞}`.
- `r = 2`, `N` odd: the matrices have `(w : t) = (0 : 1), (0 : 2), (0 : 1), (1 : 2)`, so
  `T₂{0, ∞} = 3{0, ∞} + ξ(1 : 2)` with `ξ(1 : 2) = {1/2, 1}`. Directly,
  `T₂{0, ∞} = 2{0, ∞} + {1/2, ∞}`, and the two agree because `{0, 1} = 0`: the translation
  `z ↦ z + 1` lies in `Γ₀(N)` and fixes a cusp.
- If `x` is fixed by `σ`, the first relation gives `2ξ(x) = 0`, hence `ξ(x) = 0` because the
  relative homology is torsion-free: the kernel contains the invariants and not only the norms
  `x + xσ`.

### 4.2 The intersection pairing at prime level

Let `p` be a prime and `X = X₀(p)`. For `k ∈ {1, …, p − 1}` put `ξ(k) = ξ(k : 1) = {0, 1/k}` and
let `k_*` be the element of `{1, …, p − 1}` with `k k_* ≡ −1` modulo `p`. Prove:

- `ξ(k) ∈ H₁(X(ℂ), ℤ)`, `ξ(k_*) = −ξ(k)`, and the `ξ(k)` generate `H₁(X(ℂ), ℤ)`;
- *the chord formula.* With `H(x) = 0, 1/2, 1` for `x < 0`, `x = 0`, `x > 0`, the formula
  `ξ(k) • ξ(k′) = −H(k′ − k) + H(k′ − k_*) + H(k′_* − k) − H(k′_* − k_*)`
  defines an alternating bilinear form `•` on `H₁(X(ℂ), ℤ)`, which is the intersection pairing of
  the surface `X(ℂ)` for one of its two orientations; it is perfect.

Geometrically, `ξ(k) • ξ(k′)` is the intersection number of the chord of the unit circle from
`exp(2πi k′_*/p)` to `exp(2πi k′/p)` with the chord from `exp(2πi k_*/p)` to `exp(2πi k/p)`. No
statement of this roadmap depends on the choice of orientation.

*Source:* Merel 1996, Lemme 4; Rebolledo, Proposition 1; DKSS, Lemma 6.10.

*Needs:* §4.1, ModularCurvesPartII §§6.1 and 14.11.

**Checks.**

- `p = 11`: `k_* = 10, 5, 7, 8, 2, 9, 3, 4, 6, 1` for `k = 1, …, 10`; `ξ(2) • ξ(3) = −1` and
  `ξ(1) • ξ(2) = 0`.
- `ξ(k) • ξ(k) = 0` and `ξ(k) • ξ(k_*) = 0` from the formula, as an alternating form with
  `ξ(k_*) = −ξ(k)` requires.
- `p = 2, 3, 5, 7, 13`: the genus is zero and every `ξ(k)` is zero; the formula gives a form that
  vanishes identically, for instance `ξ(1) • ξ(2) = 0` at `p = 5`, where `1_* = 4` and `2_* = 2`.

### 4.3 Intersection numbers of Hecke translates of the winding element

Let `p` be a prime and `1 ≤ n < p`. By §§2.1 and 4.1,
`(T_n − σ₁(n)) e = −Σ ξ(c : d)` in `H₁(X₀(p)(ℂ), ℤ)`, the sum over the integers
`a > b ≥ 0`, `d > c > 0` with `ad − bc = n`. Prove Oesterlé's formulas, for
`k ∈ {1, …, p − 1}`:

- `(T_n − σ₁(n)) e • ξ(k) = Σ_{m ∣ n} (⌊mk/p⌋ − ⌊mk_*/p⌋) + v_{p,n}(k) − v_{p,n}(k_*)`, where
  `v_{p,n}(k)` is the number of quadruples of positive integers `(a, b, c, d)` with
  `ad + bc = n` and `c ≡ dk` modulo `p`;
- with `T′_n = Σ_{m ∣ n} μ(n/m) T_m`, so that `T_n = Σ_{m ∣ n} T′_m`,
  `(T′_n − n) e • ξ(k) = ⌊nk/p⌋ − ⌊nk_*/p⌋ + v′_{p,n}(k) − v′_{p,n}(k_*)`, where `v′_{p,n}`
  counts the quadruples with moreover `gcd(c, d) = 1`;
- *Merel's formula.* `(p − 1) e • ξ(k) = (k_* − k)(p − 1)/p − 12 s(k, p)`, where
  `s(k, p) = Σ_{h=1}^{p−1} ((h/p))((kh/p))` is the Dedekind sum and `((x))` is `x − ⌊x⌋ − 1/2`
  for `x ∉ ℤ` and `0` for `x ∈ ℤ`.

The first formula follows from the chord formula by a bijection between the quadruples with
`b > 0` and those with `c > 0`, the second from the first by Möbius inversion.

*Source:* DKSS, Lemma 6.9 and Proposition 6.11, after Oesterlé; Merel 1996, Lemmes 2 and 3;
Rebolledo, Propositions 2 and 3.

*Needs:* §§2.1 and 4.1–4.2, Mathlib `ArithmeticFunction.moebius`, `ArithmeticFunction.sigma`,
`Int.floor`; Tau Ceti `dedekindSum`.

**Checks.**

- `p = 11`, `n = 2`: the values of `(T₂ − 3) e • ξ(k)` for `k = 1, …, 10` are
  `0, 0, −1, −1, 0, 0, 1, 1, 0, 0`. They are the same for `(T₃ − 4) e`, as they must be: on
  `J₀(11)` both operators are `−5`.
- Hence `e • ξ(3) = 1/5` at `p = 11`, and Merel's formula gives the same value.
- `n = 1`: both sides of the first two formulas vanish; no quadruple of positive integers has
  `ad + bc = 1`.
- The formula is antisymmetric under `k ↦ k_*`, as `ξ(k_*) = −ξ(k)` requires.

### 4.4 Inverses in intervals

An *interval* of `{1, …, q − 1}` is a set of consecutive integers in it. Prove:

- *Prime-power modulus.* Let `p` be a prime, `n ≥ 1`, `q = pⁿ`, and `A`, `B` intervals of
  `{1, …, q − 1}` with `|A|·|B| ≥ C′ q^{3/2}`, where `C′ = 8` if `p` is odd and `C′ = 8√2` if
  `p = 2`. Then there are `y ∈ A` and `z ∈ B` with `yz ≡ −1` modulo `q`. For `n = 1` this is the
  *prime modulus* case.
- *Corollary.* Let `p` be a prime, `a, b ≥ 1` real numbers and `A`, `B` intervals of
  `{1, …, p − 1}` with `|A| ≥ p/a` and `|B| ≥ p/b`. If `p > a²b² log⁴ p`, then there is `k ∈ A`
  with `k_* ∈ B`.

Proof. Put `c_p = 2` for `p` odd and `c₂ = 2√2`, so that `C′ = 4c_p`, and write `v_p` for the
`p`-adic valuation on `ℤ/q`, with `v_p(0) = n`. As `|A|, |B| ≤ q`, both are at least `8√q`.
Choose intervals `A₁, A₂` of integers with `A₁ + A₂ ⊂ A` and `|A₁|·|A₂| ≥ |A|²/4` (`⌈|A|/2⌉`
integers from `0` and `⌊|A|/2⌋ + 1` integers from the least element of `A`, whose sumset is `A`),
likewise `B₁, B₂`, and let `f = 1_{A₁} * 1_{A₂}` and `g = 1_{B₁} * 1_{B₂}` on `ℤ/q`; since
`A ⊂ {1, …, q − 1}` there is no wrap-around, `f` is supported on `A` and `g` on `B`. Put
`F = |A₁||A₂|`, `G = |B₁||B₂|` and `M = FG`, so `√M ≥ |A||B|/4 ≥ c_p q^{3/2}`. It suffices that
`N = Σ_{y ∈ (ℤ/q)^×} f(y) g(−y⁻¹)` is positive. With `f̂(a) = Σ_x f(x) e(−ax/q)`,
`q² N = Σ_{a, b ∈ ℤ/q} f̂(a) ĝ(b) S(a, −b; q)`, where `S(m, n; q)` is the Kloosterman sum of
CharacterSumsOverFiniteFields §7.3, and the terms are as follows.

- `a = b = 0` gives `φ(q) M`.
- Exactly one of `a, b` is zero: for `b ≠ 0` the Ramanujan sum `S(0, −b; q)` is `−p^{n−1}` if
  `v_p(b) = n − 1` and `0` if `v_p(b) < n − 1`, and `Σ_{q/p ∣ b} ĝ(b) = pG₀` with
  `G₀ = Σ_{p ∣ y} g(y)`. Writing `F₀ = F/p + δ_F` and `G₀ = G/p + δ_G` for the analogous sums,
  the terms with `a = 0` or `b = 0` add up to `φ(q) M − q(F δ_G + G δ_F)`.
- `a, b ≠ 0`, `v_p(a) ≠ v_p(b)`: the sum vanishes. With `i` the smaller valuation,
  `S(a, −b; q) = p^i S(a′, −b′; p^{n−i})` with exactly one of `a′, b′` prime to `p` and
  `n − i ≥ 2`, and the substitution `y ↦ y(1 + p^{n−i−1}t)`, `t ∈ ℤ/p`, multiplies the sum by
  `(1/p) Σ_t e(a′yt/p) = 0` (or the same with `b′`).
- `v_p(a) = v_p(b) = i < n`: `S(a, −b; q) = p^i S(a′, −b′; p^{n−i})` with `a′b′` prime to `p`,
  of absolute value at most `c_p p^{(n+i)/2}`: Weil's bound (CharacterSumsOverFiniteFields
  §5.5) for `n − i = 1`, Salié's evaluation for `p` odd and the dyadic bound for `p = 2`
  (its §7.5) for `n − i ≥ 2`.

By Parseval on `ℤ/p^{n−i}`, `Σ_{v_p(a) = i} |Â₁(a)|² ≤ (1 − 1/p) p^{n−i} |A₁|`: complete periods
of `A₁` modulo `p^{n−i}` contribute nothing, and for the remaining interval `A′` the frequencies
divisible by `p` carry at least `p^{n−i−1}|A′|` of the total `p^{n−i}|A′|`. By the
Cauchy–Schwarz inequality `Σ_{v_p(a) = i} |f̂(a)| ≤ (1 − 1/p) p^{n−i} √F`, and likewise for `g`.
So the terms with `a, b ≠ 0` sum to at most `c_p κ φ(q) q^{3/2} √M` in absolute value, where
`κ = (1 − 1/p) Σ_{i=0}^{n−1} p^{−3i/2} < (1 − 1/p)/(1 − p^{−3/2}) < 1`.

For the defects: for intervals of lengths `a₁`, `a₂`, cutting `A₁` into blocks of `p` consecutive
integers shows `δ_F ≤ m(1 − m′/p) ≤ p/4`, with `m ≤ m′` the residues of `a₁, a₂` modulo `p`. If
`n = 1`, `A` contains no multiple of `p`, so `F₀ = G₀ = 0`, `δ_F, δ_G ≤ 0`, and the inequality
below holds with `ε = 0`. If `n ≥ 2`,
`F, G ≥ 16q` gives `q(F δ_G + G δ_F) ≤ ε φ(q) M` with `ε = p²/(32(p − 1)q) ≤ 1/(32(p − 1))`.
Hence `q² N ≥ φ(q) √M ((1 − ε)√M − c_p κ q^{3/2})`, which is positive because
`√M ≥ c_p q^{3/2}` and `κ < 1 − ε`: for `n = 1`, `ε = 0` and `κ = 1 − 1/p`; for `n ≥ 2`,
`1 − κ > 1/p − p^{−3/2} > 1/(32(p − 1))`.

The corollary is the case `n = 1`: it follows for `p ≥ 17`, where `log⁴ p ≥ 64`. For
`5 ≤ p ≤ 13` the inequality `p > a²b² log⁴ p` fails, since `log⁴ p > p` there; for `p = 3` it
forces `ab < 1.44`, hence `|A| ≥ 3/a > 2`, which no interval of `{1, 2}` satisfies; and for
`p = 2` the sets are `{1}`.

*Source:* Parent, Lemme 5.3, for the statement; Parent credits its constants to an unpublished
computation of Oesterlé and does not prove them. Merel 1996, Lemme 5, and Rebolledo, Lemma 2, for
the prime case and the corollary. The proof above is the proof of record.

*Needs:* CharacterSumsOverFiniteFields §§5.5, 7.3 and 7.5, Mathlib `ZMod`, `AddChar`,
`ZMod.dft`; Tau Ceti `TauCeti.kloostermanSum`.

**Checks.**

- `A = {1}`, `B = {1, …, p − 2}`: there is no solution, since `z ≡ −1` is `p − 1`; here
  `|A||B| = p − 2 < 8p^{3/2}`.
- `A = B = {1, …, p − 1}` has the solution `(1, p − 1)`, and `|A||B| ≥ 8p^{3/2}` only for
  `p ≥ 71`: the statement is empty for `p ≤ 67`.
- The main term at a prime: with `f = g` the indicator function of `{1, …, p − 1}`, so that `M`
  is replaced by `(p − 1)²`, the sum `Σ_{y ≠ 0} f(y) g(−y⁻¹)` is `p − 1`, and the expansion
  reads `p²(p − 1) = (p − 1)³ + 2(p − 1)² + R` with `R = p − 1`; for `p = 3` this is
  `18 = 8 + 8 + 2`.
- `S(1, 3; 9) = 0` and `S(3, 3; 9) = 3 S(1, 1; 3) = −3`: the off-diagonal sums vanish, the
  diagonal ones carry the factor `p^i`.
- The defect bound is nearly attained: for `p = 5` the largest value of
  `F₀ − a₁a₂/p` over intervals is `6/5 ≤ 5/4`.
- For `q ∈ {9, 27, 81, 25, 125, 49, 121, 16, 32, 64, 128}` the largest `|A||B|/q^{3/2}` over pairs
  of intervals without a solution is at most `1.06` (at `q = 25`): the constants `8` and `8√2`
  come from the method, not from examples.
- In the corollary no intervals satisfy the hypothesis with `a = 1`, since `|A| ≥ p` is
  impossible in `{1, …, p − 1}`. The whole set `A = B = {1, …, p − 1}` needs
  `a, b ≥ p/(p − 1)`; at `a = b = p/(p − 1)` the inequality `p > a²b² log⁴ p` holds exactly for
  the primes `p ≥ 5519`, and there `k = 1`, `k_* = p − 1` is a solution.

### 4.5 Independence of the Hecke translates of `{0, ∞}`

Prove:

- *Prime level.* Let `p` be a prime and `D ≥ 2` an integer with `p ≥ 65 D⁶`. Then the classes
  `T_i{0, ∞}`, `1 ≤ i ≤ D`, are linearly independent in `H₁(X₀(p)(ℂ), cusps; ℤ) ⊗ F` for every
  field `F`.
- *Prime-power level.* Let `p` be a prime, `n ≥ 1`, `d ≥ 1`, `s` the smallest prime different
  from `p`, and `D = sd`. If `pⁿ ≥ 65 D⁶` and `p` is odd, or `2ⁿ ≥ 129 D⁶` and `p = 2`, then the
  classes `T_i{0, ∞}`, `1 ≤ i ≤ D`, are linearly independent in
  `H₁(X₀(pⁿ)(ℂ), cusps; ℤ) ⊗ F` for every field `F`.
- *Merel's independence theorem.* Let `p` be a prime and `d ≥ 1` with `p ≥ 65(2d)⁶`. Then for
  every prime `ℓ` the images of `T₁e, …, T_d e` in `𝕋e/ℓ𝕋e` are linearly independent over
  `𝔽_ℓ`; in particular `T₁e, …, T_d e` are linearly independent over `ℤ`. The hypothesis holds
  when `p/log⁴ p > max(d⁸, 400d⁴)`, which is Merel's hypothesis.

Proof. Put `q = pⁿ`. Given a relation `Σ_{i ≤ r} λ_i T_i{0, ∞} = 0` with `r ≤ D`, Merel's formula
writes the left side as `λ_r (1 : r) + Σ_{x ∈ Σ_r} μ_x x` in `F[ℙ¹(ℤ/q)]`, where `Σ_r` is the set
of the other bottom rows of matrices of determinant at most `r` occurring in §4.1, and Manin's
presentation writes it as `α − β` with `α` fixed by `σ` and `β` fixed by `τ`. On the graph with
vertices `ℙ¹(ℤ/q)` and an edge from `x` to `xσ` and to `xτ` for every `x`, the function
`α − β` vanishes off
`Σ_r ∪ {(1 : r)}`, so `α = β` is constant along every path avoiding that set. One constructs two
such paths, one through `(1 : r)τ²` and one through `(1 : r)σ`, the first containing at least
`q/D − D − 2` consecutive residues `(a : 1)` and the second at least `q/D² − 2`; the estimates
use only that every `(w : t) ∈ Σ_r` has `0 ≤ w < t ≤ r ≤ D`. If some `y` in the first and `z` in
the second satisfy `yz ≡ −1`, then `(y : 1)σ = (z : 1)`, the two paths are joined, and
`λ_r = α((1 : r)σ) − β((1 : r)τ²) = 0`. By §4.4 such `y, z` exist when
`(q/D − D − 2)(q/D² − 2) ≥ C′ q^{3/2}`, and this inequality holds under the stated hypotheses:
for `D ≥ 2` and `q ≥ 65D⁶` the left side is at least `(519/520)(2076/2080) q²/D³`, and
`64·(520/519)²(2080/2076)² < 65`; for `p = 2`, `D ≥ 3` and `q ≥ 129 D⁶` the same computation
gives `128·(1 + 10⁻³) < 129`. When `p` divides `r`, the points `(1 − kr : r)`, `k ≥ 1`, that
follow `(1 : r)σ` on the second path are not residues `(a : 1)`; the path is then continued from
`(1 : r)στ²σ = (r : r − 1)`, which is the residue `(r/(r − 1) : 1)` because `r − 1` is a unit, by
the steps `(a : 1) ↦ (a : 1)τσ = (a + 1 : 1)`, and the same estimate gives at least `q/D² − 2`
consecutive residues. The third statement follows from the first with
`D = 2d` and §3.3, condition 3, with `s = 2` (for `p = 2` the hypothesis `2 ≥ 65(2d)⁶` is
empty).

*Source:* Parent, Proposition 1.7 and §5.2; Merel 1996 and Rebolledo, §3.5, for the method and
for Merel's hypothesis; DKSS, Proposition 6.2.

*Needs:* §§2.1, 3.3, 4.1 and 4.4.

**Checks.**

- `X₀(p)` has `T₁{0, ∞} = {0, ∞} ≠ 0` for every `p`, its boundary being `[∞] − [0]`; for `D`
  larger than the rank `2g + 1` of the relative homology the classes are dependent, so some
  lower bound on `p` in terms of `D` is necessary. The hypothesis `p ≥ 65D⁶` gives `D < 2g + 1`,
  because `2g + 1 ≥ (p − 7)/6`.
- Merel's hypothesis implies `p ≥ 65(2d)⁶ = 4160 d⁶`: for `d ≥ 3` it gives
  `p > d⁸ log⁴ p ≥ 9d⁶ log⁴ p` and forces `log⁴ p > 463`; for `d = 1, 2` it gives
  `p > 400 d⁴ log⁴ p`, which forces `p > 10⁷`.
- `d = 1`: `p ≥ 4160` gives `e ∉ ℓ𝕋e`, that is `𝕋e ≠ 0`, which holds in fact for every
  `p ≥ 11` other than `13`.

### 4.6 Oesterlé's congruence criterion

Let `p` be an odd prime, and define `L_n = T′_{2n} − 2T′_n ∈ 𝕋` for `n ≥ 1`. Prove:

- `(T₂ − 3) T′_n = L_n` for `n` odd and `L_n − L_{n/2}` for `n` even; hence `L₁, …, L_d` and
  `(T₂ − 3)T₁, …, (T₂ − 3)T_d` span the same subgroup of `𝕋`, and `L_n e ∈ H₁(X₀(p)(ℂ), ℤ)`.
- Let `M` be an odd prime, `d < M`, and `p > 2dM`; let `u` be an integer with `pu ≡ 1` modulo
  `M`. For `x ∈ (ℤ/M)^×` let `ε_M(x)` be `0` if the representative of `x` in `{1, …, M − 1}` is
  less than `M/2`, and `1` otherwise (the function `epsilon`). Then for `1 ≤ n ≤ d` and `a`
  prime to `M`, `L_n e • {0, a/M} = ε_M(na) − ε_M(nu/a)`.
- Consequently, if the matrix `(ε_M(na) − ε_M(nu/a))`, with rows `1 ≤ n ≤ d` and columns
  `a ∈ (ℤ/M)^×` (Oesterlé's matrix `oesterleMatrix`), has rank `d` over `𝔽_ℓ` for an odd prime
  `ℓ ≠ p`, then condition 2 of §3.3 holds at level `p` for `d` and `ℓ`.
- *The table.* For each `3 ≤ d ≤ 25` and `M = M_d` below, that matrix has rank `d` over `𝔽₃`
  for every `u ∈ (ℤ/M)^×` (`oesterleMatrix_rank`, with the pairs `(d, M_d)` listed as
  `oesterleTable`).

| `d` | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `M_d` | 29 | 37 | 41 | 43 | 47 | 47 | 53 | 53 | 53 | 61 | 73 | 73 |

| `d` | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `M_d` | 79 | 79 | 89 | 89 | 89 | 101 | 101 | 109 | 109 | 109 | 127 |

The class `{0, a/M}` is closed because `p ∤ M`; it is a sum of symbols `ξ(k)` given by the
continued fraction of `a/M`, and the second statement is a computation with the second formula
of §4.3, in which the hypothesis `p > 2dM` makes the counts `v′` vanish. The third statement is
§3.3, condition 4, with `η = T₂ − 3`.

*Source:* DKSS, Definition 6.5, Corollary 6.6, Lemma 6.7, Corollary 6.8 and the table in the
proof of Theorem 6.1, after Oesterlé.

*Needs:* §§2.1, 3.3 and 4.1–4.3.

**Checks.**

- `T₂T_m = T_{2m}` for `m` odd and `T_{2m} + 2T_{m/2}` for `m` even: this is the relation behind
  the first statement, valid because `p` is odd.
- `d = 3`, `M = 29`, `p = 179` (so `p > 174`), `u = 6`: the formula of the second statement
  agrees with the value computed from §4.3 for every `n ≤ 3` and every `a`. At `p = 173 < 174`
  it does not.
- The column `a` and the column `−a` are opposite, since `ε_M(−x) = 1 − ε_M(x)`: the rank is at
  most `(M − 1)/2`, so `M ≥ 2d + 1` is necessary.
- `2dM_d < (3^{d/2} + 1)²` for `d ≥ 6`: at `d = 6` it is `516 < 784`. For `d = 3, 4, 5` the
  numbers `2dM_d` are `174`, `296`, `410` and the squares are about `38.4`, `100`, `275.2`.
- Each `M_d` is the least prime `M > d` for which the matrix has rank `d` over `𝔽₃` for every
  `u`: for `d = 3` every prime from `5` to `23` fails for some `u`, the prime `23` only at
  `u = 3`, where the rank is `2` over `𝔽₃` and `3` over `ℚ`.

## Layer 5: points of prime order

### 5.1 Large degrees

Prove: if `d ≥ 1` and `p` is a prime with `p ≥ 65(2d)⁶` and `p > (3^{d/2} + 1)²`, then `C(d, p)`
holds. For `d ≥ 26` the first condition follows from the second.

This is §4.5 (Merel's independence theorem with `ℓ = 3`) and §3.4 (prime level).

*Source:* DKSS, Proposition 6.2; Parent, Théorème 1.6 and Proposition 1.7.

*Needs:* §§3.4 and 4.5.

**Checks.**

- `d = 26`: `65·52⁶ ≈ 1.285·10¹²` and `(3¹³ + 1)² ≈ 2.542·10¹²`. `d = 25`:
  `65·50⁶ ≈ 1.016·10¹²` exceeds `(3^{12.5} + 1)² ≈ 8.47·10¹¹`, so the table of §4.6 is needed up
  to `d = 25`.

### 5.2 Degrees `3` to `25`, large primes

Prove: for `3 ≤ d ≤ 25` and every prime `p > max(2dM_d, (3^{d/2} + 1)²)`, `C(d, p)` holds. For
`6 ≤ d ≤ 25` this is every prime `p > (3^{d/2} + 1)²`.

This is the table of §4.6 with `u` the inverse of `p` modulo `M_d`, and §3.4 with `ℓ = 3`.

*Source:* DKSS, Corollary 6.8 and the proof of Theorem 6.1.

*Needs:* §§3.4 and 4.6.

### 5.3 Degrees `3`, `4`, `5`, the remaining primes

The primes with `(3^{d/2} + 1)² < p < 2dM_d` are the `28` primes from `41` to `173` for `d = 3`,
the `37` primes from `101` to `293` for `d = 4`, and the `22` primes from `277` to `409` for
`d = 5`; these `87` pairs `(d, p)` are the pairs of this section. For a prime `s` and `1 ≤ n`,
`sn < p`, put, with `τ_m(k) = (T_m − σ₁(m)) e • ξ(k)` given by the first formula of §4.3,

`A^{(s)}_{n,k} = τ_{sn}(k) − (s + 1) τ_n(k) + s τ_{n/s}(k)`, the last term only if `s ∣ n`.

Prove:

- `A^{(s)}_{n,k} = (T_s − s − 1) T_n e • ξ(k)`;
- for every pair `(d, p)` above other than `(3, 43)`, `(3, 73)` and `(4, 109)`, the integer
  matrix `(A^{(2)}_{n,k})`, `1 ≤ n ≤ d`, `1 ≤ k ≤ p − 1`, of size `d × (p − 1)` and computed from
  the first formula of §4.3, has rank `d` over `𝔽₃`; this is a finite computation for each of
  the `84` pairs, with multiplier `T₂ − 3`;
- the matrix `(A^{(3)}_{n,k})` for `(d, p) = (4, 109)`, of size `4 × 108` with multiplier
  `T₃ − 4`, has rank `4` over `𝔽₃`;
- hence `C(d, p)` holds for every pair above other than `(3, 43)` and `(3, 73)`.

The first statement is `T_sT_n = T_{sn} + sT_{n/s}` and
`σ₁(sn) + sσ₁(n/s) = (s + 1)σ₁(n)`. The last is §3.3, condition 4, with `η = T_s − s − 1`, and
§3.4 with `ℓ = 3`.

For `(3, 43)` the group `𝕋e` has rank two, and for `(3, 73)` the classes `T₁e, T₂e, T₃e` span a
group of rank two, so condition 2 of §3.3 fails at these levels for `d = 3` and every `ℓ`.

*Source:* DKSS, proof of Theorem 6.1 and the remark after it, which records Oesterlé's
computation and the exceptions `43` and `73`; the matrices are computed from DKSS,
Proposition 6.11.

*Needs:* §§3.3–3.4 and 4.3.

**Checks.**

- At `(d, p) = (4, 109)` the matrix `(A^{(2)}_{n,k})` has rank `3` over `𝔽₃` and rank `4` over
  `ℚ`: the choice of `η` matters modulo `ℓ`.
- At `(3, 41)` the matrix `(A^{(2)}_{n,k})` has rank `3` over `𝔽₃`, `𝔽₅` and `𝔽₇`.
- At `(3, 43)` and `(3, 73)` the matrices `(A^{(s)}_{n,k})`, `s = 2, 3, 5`, have rank `2` over
  `ℚ`.
- For `d = 2` and `p = 17, 19, 37` the matrices `(A^{(s)}_{n,k})`, `n ≤ 2`, `s = 2, 3`, have
  rank `1` over `ℚ`: there `𝕋e` has rank one. Degree two is reached through §5.5, not through
  `X₀(p)^{(2)}`.

### 5.4 The pairs `(3, 43)` and `(3, 73)`

Prove `C(3, 43)` and `C(3, 73)` by §3.5 with `d = 3` and `ℓ = 2`, using the following data. In
both cases `t₁ = t₁(t₀)` is the element of §2.4, the auxiliary prime is `l = 3`, and
`t = t₁ (T₃ − δ₃⁻¹ − 3)`, so that `t(J_H(ℚ)) = 0` by §2.4.

- `p = 43`. `H` is the subgroup of order `7` of `Δ` (the image of the cubes of `(ℤ/43)^×`), of
  index `3`, with `Δ/H` represented by `1, 3, 7`. The curve `X_H` has genus `9` and six cusps.
  `t₀ = T₃` has characteristic polynomial
  `(X + 2)(X⁸ − 2X⁷ + 4X⁶ + 6X⁵ − 6X⁴ − 6X³ − 11X² + 4X − 2)
  = X⁹ + 14X⁶ + 6X⁵ − 18X⁴ − 23X³ − 18X² + 6X − 4` on
  `H⁰(X_{H,ℚ}, Ω¹)`, which is squarefree; the octic factor is the minimal polynomial of `T₃` on
  `e_H`, so `𝕋_H e_H` has rank `8` and `t₁ = T₃ + 2`. The families of §3.5 are `t, T₂t, T₃t`
  (partition `3`), `t, T₂t, δ_a t` for `a = 3, 7` (partition `2 + 1`) and `t, δ₃t, δ₇t`
  (partition `1 + 1 + 1`).
- `p = 73`. `H` is the subgroup of index `2` of `Δ` (the image of the squares of `(ℤ/73)^×`),
  with `Δ/H` represented by `1, 5`. The curve `X_H` has genus `9` and four cusps. `t₀ = T₅` has
  the squarefree characteristic polynomial
  `X⁹ + 2X⁸ + 12X⁷ + 28X⁶ − 31X⁵ − 6X⁴ − 376X³ − 776X² + 1157X + 534 = (X² + 3X + 1) Q(X)` on
  `H⁰(X_{H,ℚ}, Ω¹)`, where
  `Q = X⁷ − X⁶ + 14X⁵ − 13X⁴ − 6X³ + 25X² − 445X + 534` is the minimal polynomial of `T₅` on `e_H`;
  so `𝕋_H e_H` has rank `7` and `t₁ = T₅² + 3T₅ + 1`. The families are `t, T₂t, T₃t` and
  `t, T₂t, δ₅t`; the partition `1 + 1 + 1` needs three classes and does not occur.

The statement to prove is that in each case every family is linearly independent in
`𝕋_H/2𝕋_H`. It follows from the finite computation: on a `ℤ`-basis of `H₁(X_H(ℂ), ℤ) ≅ ℤ^{18}`,
computed with Manin symbols for `Γ_H`, each family gives a `3 × 324` integer matrix (the three
`18 × 18` matrices, flattened), and it has rank `3` over `𝔽₂`. Independence of the matrices
modulo `2` implies independence in `𝕋_H/2𝕋_H`, because `𝕋_H` acts faithfully on
`H₁(X_H(ℂ), ℤ) = H₁(J_H(ℂ), ℤ)`. Both primes exceed `(2^{3/2} + 1)² ≈ 14.7`.

*Source:* DKSS, Lemma 5.6 (for `d = 3` and all primes `19 ≤ p ≤ 2281`, with the method of
Corollary 5.2, Proposition 5.3 and Lemma 5.5; the paper does not list `H` or `t₀`); Parent 2000,
for the method.

*Needs:* §§2.4 and 3.5, ModularSymbolsPadicLFunctions §§0.2, 0.3 and 0.5.

**Checks.**

- `H = Δ` cannot be used for these two primes with any `t`: if `t·I_e = 0` then `t` acts on
  `𝕋/ℓ𝕋` through `𝕋e`, and `T₁t, T₂t, T₃t` are dependent by §5.3. For `p = 73` and `H = Δ`, no
  `t₀ = T_n`, `2 ≤ n ≤ 14`, with an auxiliary prime `l ≤ 19` satisfies the criterion modulo `2`,
  in agreement with the exclusion of `73` in DKSS, Lemma 5.4.
- The ranks are also `3` with the operators of the other normalization, that is after applying
  conjugation by `w_p` (`T_r ↦ ⟨r⟩⁻¹T_r`, `⟨a⟩ ↦ ⟨a⟩⁻¹`, `e_H ↦ −e_H`), which exchanges the upper
  and lower conventions, and also with `T₃ − 1 − 3δ₃⁻¹` in place of `T₃ − δ₃⁻¹ − 3`: the
  computation does not depend on matching the normalization of DKSS.
- The genera agree with the Riemann–Hurwitz formula over `X₀(p)`: at `p = 43` the cover has degree
  `3`, is unramified at the cusps and ramified with index `3` at the two elliptic points of order
  three (`2g − 2 = 3·4 + 4`); at `p = 73` it has degree `2` and is unramified
  (`2g − 2 = 2·8`).
- At `p = 43` the Hecke relations `T₂T₃ = T₆` and `T₂² = T₄ + 2⟨2⟩` hold on the computed
  homology, and the operators commute with the diamond operators.

### 5.5 Oesterlé's bound and Merel's bound

Prove:

- *Oesterlé's theorem.* If `d ≥ 3` and `p > (3^{d/2} + 1)²` is prime, then `C(d, p)` holds.
- Let `d ≥ 1`, `K` a number field of degree at most `d`, `E` an elliptic curve over `K` and
  `P ∈ E(K)` a point of prime order `p`. Then `p ≤ (3^{d′/2} + 1)²` with `d′ = max(d, 3)`. In
  particular `p ≤ 37` if `d ≤ 3`.
- *Merel's bound.* If moreover `d > 1`, then `p < d^{3d²}`.

The first statement collects §§5.1–5.4. The second is §1.1 for `d ≥ 3`, and for `d ≤ 2` it is
the monotonicity of `C(d, p)` in `d`, applied to `C(3, p)` for the primes `p ≥ 41`. The third
follows: `37 < 2¹²`, and `(3^{d/2} + 1)² < d^{3d²}` for `d ≥ 3`.

*Source:* DKSS, Theorem 6.1; Rebolledo, Theorem 2 and Remark 1; Merel 1996 for the bound
`d^{3d²}`; Parent, §1.1.

*Needs:* §§1.1 and 5.1–5.4.

**Checks.**

- `d = 3`: `(3^{3/2} + 1)² ≈ 38.39`, so `p ≤ 37`. `d = 4`: `p ≤ 97` (the bound is `100`).
  `d = 5`: `p ≤ 271`.
- For `d = 1` the statement gives `p ≤ 37`; the sharp statement `p ≤ 7` is
  EisensteinIdealAndRationalTorsion §8.8, by a different argument.
- The bound is not sharp: an elliptic curve over a cubic field has no point of order `37`, and
  the value `S(3) = {2, 3, 5, 7, 11, 13}` is not part of this roadmap.

## Layer 6: from prime orders to all torsion

### 6.1 Points of low degree on `X₁(N)`

Let `N ≥ 5` and let `X₁(N)` be the curve over `ℚ` whose noncuspidal points over a field `K` of
characteristic zero are the isomorphism classes of pairs `(E, P)` with `P ∈ E(K)` of exact order
`N`; it is smooth, projective and geometrically connected, and `X₁(N)(ℂ)` is the compactified
quotient of the upper half-plane by `Γ₁(N)`. Prove:

- the gonality of `X₁(N)` over `ℚ` is at least `(7/1600)·N² ∏_{p ∣ N} (1 − p⁻²)`;
- if that number exceeds `2d`, then `X₁(N)` has finitely many closed points of degree at most
  `d`;
- a noncuspidal closed point `x` of `X₁(N)` with residue field `κ(x)` is represented by a pair
  `(E_x, P_x)` over `κ(x)`, unique up to isomorphism, and every pair `(E, P)` over a field
  `K ⊇ κ(x)` defining a `K`-point above `x` is isomorphic to `(E_x, P_x) ⊗ K`.

The index of the image of `Γ₁(N)` in `PSL₂(ℤ)` is `(N²/2)∏(1 − p⁻²)` for `N ≥ 3`, because
`−1 ∉ Γ₁(N)`; the first statement is Abramovich's bound with the constant `7/800`, transferred to
the gonality over `ℚ`, and the second is Frey's criterion.

*Source:* Abramovich 1996; Frey 1994, Proposition 2; Kamienny–Mazur 1995.

*Needs:* CanonicalModelsAndGonality §§1.7, 7.4 and 8.6–8.7, ModularCurvesPartII §§5.2–5.3 and
6.1, AdelicImagesAndModularCurves §6.3.

**Checks.**

- `N = 11`: the bound is `(7/1600)·120 = 0.525`, which says nothing; the gonality of `X₁(11)`,
  an elliptic curve, is `2`. The bound is less than `2` for every `N ≤ 22`.
- `N = pⁿ`: the bound is `(7/1600) p^{2n}(1 − p⁻²)`, which tends to infinity with `n`.
- The third statement fails for `N = 2`, where `(E, P)` and its quadratic twists give the same
  point, and for `N = 3` at `j = 0`, where an automorphism of order `3` fixes a point of order
  `3`. For `N ≥ 4` an automorphism fixing a point of exact order `N` is the identity.

### 6.2 The Kamienny–Mazur theorem

Prove: for every prime `p` and every `d ≥ 1` there is an integer `n₀ = n₀(p, d)` such that no
elliptic curve over a number field of degree at most `d` has a point of order `p^{n₀}`.

Proof. Choose `n` with `pⁿ ≥ 5` and `(7/1600) p^{2n}(1 − p⁻²) > 2d`. By §6.1 the curve
`X₁(pⁿ)` has finitely many noncuspidal closed points `x` of degree at most `d`. For each, §1.5
with `D = d` gives a bound `p^{m_x}` for the orders of the points of `p`-power order of `E_x`
over the extensions of `κ(x)` of degree at most `d`. If `P′ ∈ E′(K′)` has order `p^m` with
`m ≥ n` and `[K′ : ℚ] ≤ d`, then `(E′, p^{m−n}P′)` lies above one of the points `x`,
`E′ ≅ E_x ⊗ K′` and `[K′ : κ(x)] ≤ d`, so `m ≤ m_x`. Take `n₀` larger than `n` and than every
`m_x`.

*Source:* Kamienny–Mazur 1995, with Abramovich's bound and the theorems of Faltings and Frey;
Rebolledo, Remark 2.

*Needs:* §§1.5 and 6.1.

**Checks.**

- The statement gives no value of `n₀`: the finitely many points `x` are not determined.
  Section 6.3 gives a value.
- `d = 1`, `p = 2`: the true value is `n₀ = 4`, a rational point of order `8` existing and one
  of order `16` not (AdelicImagesAndModularCurves §6.4).

### 6.3 Parent's bound for prime powers

Prove: let `K` be a number field of degree at most `d`, `E` an elliptic curve over `K` and
`P ∈ E(K)` a point of order `pⁿ`, `p` prime. Then

- `pⁿ ≤ 65(3^d − 1)(2d)⁶` if `p ≥ 5`;
- `3ⁿ ≤ 65(5^d − 1)(2d)⁶` if `p = 3`;
- `2ⁿ ≤ 129(3^d − 1)(3d)⁶` if `p = 2`.

Proof. Put `ℓ = 5` if `p = 3` and `ℓ = 3` otherwise, let `s` be the smallest prime different
from `p`, and `C² = 129` if `p = 2`, `65` otherwise. If at some prime `𝔏` of `K` above `ℓ` the
curve does not have split multiplicative reduction, or `P` reduces into the identity component,
then `pⁿ ≤ 2(1 + ℓ^d)` by §1.2, which is less than the stated bound. Otherwise let `n_𝔏 ≥ 1` be
the least integer with `p^{n_𝔏}P` reducing into the identity component at `𝔏`, and `n′` the
minimum of the `n_𝔏`. At a prime where the minimum is attained, `p^{n′}P` has order `p^{n−n′}`
and reduces injectively into the multiplicative group of the residue field there, of order
`ℓ^f − 1 ≤ ℓ^d − 1` for a residue field of `ℓ^f` elements, so `p^{n−n′} ≤ ℓ^d − 1`. By
§1.4 with `k = n′`, the curve `E/⟨p^{n′}P⟩` with the image of `⟨P⟩` satisfies the hypotheses of
the last statement of §3.4 at level `p^{n′}`, so condition 2 of §3.3 fails at that level for `d`
and `ℓ`; by §3.3, condition 3, and §4.5 this forces `p^{n′} < C²(sd)⁶`. Hence
`pⁿ < C²(sd)⁶(ℓ^d − 1)`.

*Source:* Parent, Corollaire 1.8 and §1.2.

*Needs:* §§1.2, 1.4, 3.3–3.4 and 4.5.

**Checks.**

- `d = 1`: the bounds are `8320` for `p ≥ 5`, `16640` for `p = 3` and `188082` for `p = 2`; the
  true maxima are `7`, `9` and `8`.
- The factor `ℓ^d − 1` is the part of the order that can reduce into the multiplicative group;
  the factor `C²(sd)⁶` bounds the part that maps injectively to the components.
- The alternative bound `2(1 + ℓ^d)` is smaller than `C²(sd)⁶(ℓ^d − 1)` for every `d ≥ 1`:
  at `d = 1`, `ℓ = 3` it is `8` against `8320`.

### 6.4 An explicit bound for the torsion subgroup

For `d ≥ 1` let `P(d) = (3^{d′/2} + 1)²` with `d′ = max(d, 3)` (`primeOrderBound`), and let
`Q_p(d)` be the bound of §6.3 for the prime `p` (`parentBound`). Prove: for every number field
`K` of degree at most `d` and every elliptic curve `E` over `K`, the torsion subgroup of `E(K)` is
finite and

`#E(K)_tors ≤ ∏_{p ≤ P(d)} Q_p(d)²`,

the product over the primes `p ≤ P(d)`.

The torsion subgroup is finite and is a product of two cyclic groups; by §5.5 its order is
divisible only by primes `p ≤ P(d)`, and by §6.3 its `p`-primary part has exponent at most
`Q_p(d)`, hence order at most `Q_p(d)²`.

*Source:* Parent, Corollaire 1.8 and the remarks after it.

*Needs:* §§5.5 and 6.3, EllipticCurves Layer 2, Tau Ceti
`TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/FinitelyGenerated.lean`.

**Checks.**

- `d = 1`: the primes are those up to `37`, twelve of them, and the bound is
  `188082²·16640²·8320²⁰`, against the true maximum `16`.

### 6.5 Merel's theorem

Prove: for every integer `d ≥ 1` there is a number `B(d)` such that for every number field `K` of
degree at most `d` over `ℚ` and every elliptic curve `E` over `K`, the torsion subgroup of `E(K)`
is finite of order at most `B(d)`.

Proof. By §5.5 the primes dividing the order are at most `P(d)`, and by §6.2 the `p`-primary part
has exponent less than `p^{n₀(p,d)}`. The torsion subgroup is a product of two cyclic groups, so
`B(d) = ∏_{p ≤ P(d)} p^{2(n₀(p,d) − 1)}` is a bound.

In Mathlib's vocabulary the statement is: for every `d ≥ 1` there is `B : ℕ` such that for every
field `K` with `[NumberField K]` and `Module.finrank ℚ K ≤ d` and every
`E : WeierstrassCurve K` with `[E.IsElliptic]`, the type
`{P : E.toAffine.Point // IsOfFinAddOrder P}` is finite and its cardinality `Nat.card` is at most
`B`. This is `merel_uniform_boundedness` in `Suggested.lean`. The explicit value of §6.4 is
another admissible `B(d)`; its proof replaces §6.2 by §6.3.

*Source:* Merel 1996, for the theorem; Kamienny–Mazur 1995 for the passage from prime orders;
Rebolledo, Theorems 1 and 2.

*Needs:* §§5.5 and 6.2, EllipticCurves Layer 2, Mathlib `WeierstrassCurve.Affine.Point`,
`WeierstrassCurve.IsElliptic`, `IsOfFinAddOrder`, `NumberField`, `Module.finrank`, `Nat.card`.

**Checks.**

- `B(1) ≥ 16`: `ℤ/2 × ℤ/8` occurs over `ℚ` (AdelicImagesAndModularCurves §6.4).
- The bound on the degree cannot be dropped: over the fields `ℚ(E[m])` the torsion subgroups of
  a fixed curve are unbounded.
- Dropping `[E.IsElliptic]` keeps the statement true: the nonsingular points of a singular cubic
  over `K` form a group isomorphic to `K^×`, to the norm-one torus of a quadratic extension of
  `K`, or to `K⁺`, so their torsion points correspond to roots of unity of orders `m` with
  `φ(m) ≤ 2d`. For the nodal cubic `y² = x³ + x²` the only nontrivial torsion point over `ℚ` is
  `(−1, 0)`, of order `2`, and over `ℚ(i)` the point `(−2, 2i)` has order `4`. The hypothesis is
  kept because the theorem is about elliptic curves.
- The point at infinity is counted: `Nat.card` is at least `1`.

## Scope and ownership

This roadmap owns:

- formal immersions and their rigidity property, the formal structure of the symmetric powers
  of a smooth relative curve along sums of sections, and the cotangent formula for the
  Abel–Jacobi map of a symmetric power (Layer 0);
- the property `C(d, p)`, the reduction statements for torsion points of prime-power order, and
  Parent's quotient lemma (Layer 1);
- the winding element and the winding quotient of `J₀(N)` for every level `N`, with the
  finiteness of its rational points, and their analogues for the curves `X_H` at prime level
  (Layer 2);
- integral duality between `𝕋` and the differentials of `X₀(N)` over `ℤ[1/N]` at every level,
  Kamienny's criterion on symmetric powers and its consequences for rational points (Layer 3);
- Merel's formula for `T_r{0, ∞}`, the chord formula, Oesterlé's intersection formulas, the
  estimate for inverses in intervals and the independence theorems (Layer 4);
- Oesterlé's bound, Merel's bound, the Kamienny–Mazur theorem, Parent's bounds and Merel's
  theorem (Layers 5 and 6).

The following belong elsewhere.

- The case of a single point, `d = 1`, at prime level with the Eisenstein quotient, Ogg's
  theorem on `J₀(P)(ℚ)_tors`, and the list of prime orders over `ℚ` belong to
  EisensteinIdealAndRationalTorsion (§§5.2, 7.9 and 8.8). Its §7.9 proves formal immersion of
  `X₀(N)` itself into optimal quotients of the new part, on regular models and at primes
  dividing `N`; §3.3 here is about symmetric powers over `ℤ[1/N]` and the full winding quotient.
- The winding annihilator quotient of the new part of a congruence Jacobian and the rank-zero
  theorem for `A_f` with trivial character belong to EllipticCurveModularityPartII §§6.0d–6.0e.
  This roadmap defines the winding quotient of the whole of `J₀(N)`, proves that it is a product
  of the `A_f` of that section up to isogeny, and identifies the two at prime level (§2.2).
- Mazur's classification of `E(ℚ)_tors` belongs to AdelicImagesAndModularCurves §6.4.
- Symmetric powers of relative curves as schemes, relative Jacobians and torsion in reduction
  kernels belong to RelativeJacobiansAndIntegralCurveModels; gonality, Abramovich's bound and
  Frey's criterion to CanonicalModelsAndGonality; Kloosterman sums and Weil's bound to
  CharacterSumsOverFiniteFields.
- The determination of the sets `S(d)` is not part of this roadmap: `S(2)` (Kamienny),
  `S(3)` (Parent) and `S(4), …, S(7)` (Derickx–Kamienny–Stein–Stoll) require, beyond §3.5,
  computations on `X₁(p)` for each small prime and the study of the curves `X₁(p)` of low
  gonality. Only the two cases of §5.4 are used here.
- The classification of the torsion groups over quadratic and cubic fields, bounds for `B(d)`
  that are polynomial in `d`, and the analogous statements for abelian varieties of higher
  dimension are not part of this roadmap.
- The intermediate curves `X_H` are used at prime level only, where ModularCurves Layer 10
  supplies their integral models with the cusps; the winding quotient of `J₁(N)` at composite
  level is not part of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Point.lean`: `WeierstrassCurve.Affine.Point`
  with its group structure; `Mathlib/AlgebraicGeometry/EllipticCurve/Weierstrass.lean`:
  `WeierstrassCurve.IsElliptic`. `Mathlib/GroupTheory/OrderOfElement.lean`: `addOrderOf`,
  `IsOfFinAddOrder`. `Mathlib/NumberTheory/NumberField/Basic.lean`: `NumberField`.
  The statements of §§5.5 and 6.2–6.5 use these and `Module.finrank ℚ K`.
- `Mathlib/RingTheory/AdicCompletion/Basic.lean`: `AdicCompletion`;
  `Mathlib/RingTheory/Ideal/Cotangent.lean`: `IsLocalRing.CotangentSpace`;
  `Mathlib/RingTheory/Nakayama.lean`: `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`. Used in
  §0.1.
- `Mathlib/RingTheory/MvPolynomial/Symmetric/Defs.lean`: `MvPolynomial.esymm`;
  `Mathlib/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`:
  `MvPolynomial.esymmAlgEquiv`, the fundamental theorem of symmetric polynomials over an
  arbitrary commutative ring. §0.2 needs its analogue for power series, which is proved there.
- `Mathlib/NumberTheory/RamificationInertia/Basic.lean`: `Ideal.sum_ramification_inertia`, used
  in §0.4.
- `ZMod`, `AddChar`, `ZMod.dft` for §4.4; `ArithmeticFunction.moebius` and
  `ArithmeticFunction.sigma` for §§4.3 and 4.6.

### From Tau Ceti

- `TauCeti/NumberTheory/ModularForms/ModularSymbols/Manin.lean`:
  `TauCeti.ModularSymbols.maninSymbol`, `maninSymbol_mul_S`,
  `maninSymbol_add_mul_T_mul_S_add_mul_T_mul_S_sq` and `span_maninSymbol_eq_top`, the Manin
  symbols of a subgroup of `SL₂(ℤ)` with the two relations and generation. The statement that
  the two relations generate all relations (§4.1) is ModularSymbolsPadicLFunctions §0.2.
- `TauCeti/NumberTheory/ModularForms/ModularSymbols/Period/Injective.lean`:
  `TauCeti.ModularSymbols.periodMap_injective`.
- `TauCeti/NumberTheory/DedekindSum.lean`: `dedekindSum d c = Σ_{0<r<c} (r/c)((dr/c))`, which
  equals the sum `s(d, c)` of §4.3 because `Σ_r ((dr/c)) = 0`.
- `TauCeti/NumberTheory/KloostermanSum/Basic.lean`: `TauCeti.kloostermanSum`.
- `TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean`: `hasse_bound`, used in §§1.2, 1.3
  and 1.5; `TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/FinitelyGenerated.lean` for the
  finiteness of the torsion subgroup over a number field.

### From ModularCurves and ModularCurvesPartII

- ModularCurves Layer 10 (§§10.1–10.5): for a prime `N ≥ 5` and `H ≤ (ℤ/N)^×/{±1}`, the
  compactified coarse curve `X_H` over `ℤ[1/N]`, proper and smooth with geometrically connected
  fibres; its cusp divisor, whose reduction is finite étale with `(N − 1)/(2|H|)` geometric cusps
  of each of the widths `1` and `N`; the two cusp sections of `X₀(N)`. §0.10: quotients by
  finite locally free subgroups. This roadmap adds the residue fields of the cusps of `X₁(p)`
  (§1.3) from ModularCurvesPartII §6.3.
- ModularCurvesPartII §§2.1–2.7, 3.1–3.7 and 4.1: generalized elliptic curves, Néron polygons,
  contraction, and the formal level structures at the cusps, used in §1.4. §4.8: Tate and
  analytic cusp parameters. §§5.2–5.3: the integral coarse curves `X₀(N)` and `X₁(N)` at every
  level, smooth over `ℤ[1/N]`. §6.1: the comparison of `X(ℂ)` with the compactified quotient of
  the upper half-plane. §6.3: cusp fields.
- §7.2: weight-two cusp forms and regular differentials. §§7.5–7.6 and 13.6: the pairing
  `(t, f) ↦ a₁(tf)` between the full Hecke algebra and `S₂(Γ₀(N), ℚ)`, perfect over `ℚ`. §3.1
  here proves the integral statement over `ℤ[1/N]`.
- §9.4 and §9.8: the Fricke involution and its extension to the normal curve `X₀(N)` over `ℤ`.
- §§13.1–13.4: modular Jacobians, the upper and lower Hecke operators and diamond operators
  with their cotangent actions, the Hecke algebra as a ring of endomorphisms, Rosati adjoints.
  §13.7: integral weight-two forms as sections of the dualizing sheaf, with their expansions.
- §§14.11–14.12: the intersection pairing and the comparison of modular symbols with relative
  homology. §§16.2 and 16.5–16.6: the abelian varieties `A_f` and the decomposition of
  `J₀(N)` up to isogeny, oldforms included. §17.2: the Eichler–Shimura relation
  `(T_p)_* = F + ⟨p⟩_* V`, whose transpose is used in §2.4.

### From RelativeJacobiansAndIntegralCurveModels and JacobianChallengePartII

- RelativeJacobiansAndIntegralCurveModels §1.6: for a smooth proper relative curve of pure
  relative dimension one over any base, the relative symmetric power, its identification with
  the space of relative effective Cartier divisors of degree `r`, its quotient property and its
  compatibility with base change. §1.7: Abel maps. §2.2: the relative Jacobian of a pointed
  smooth family. §4.2: `torsionReductionKernel_pPrimary` and
  `torsionReduction_injective_of_smallRamification`, reduction being injective on torsion of
  order prime to the residue characteristic and on all torsion when `e < p − 1`.
- JacobianChallengePartII §1.2 (the relative Jacobian) and §2.2 (the Abel–Jacobi morphism of
  degree `d`).

### From EllipticCurves and NeronModelsAndSemistableAbelianVarieties

- EllipticCurves Layer 2 (torsion subgroups, `E[m] ≅ (ℤ/m)²`), Layer 3 (Hasse's bound over
  finite fields) and Layer 4 (reduction types, Tate's algorithm and the groups of components,
  the Tate curve).
- NeronModelsAndSemistableAbelianVarieties §§1.2–1.3 (Néron models and the extension of
  morphisms), §2.2 (the group of components), §6.4d (exactness of cotangent spaces along a
  quotient with connected kernel under `e < p − 1`) and §§6.5–6.6 (comparison of reduction of
  an equation with the Néron model).

### From EllipticCurveModularityPartII, KatoEulerSystems and ModularIwasawaMainConjecturesPartII

- EllipticCurveModularityPartII §6.0d: the winding annihilator quotient of the new part; §6.0e:
  `A_f(ℚ)` is finite for a weight-two newform `f` with trivial character and `L(f, 1) ≠ 0`, and
  nonvanishing of `L(f, 1)` is invariant under the embeddings of the coefficient field.
- KatoEulerSystems §7.9, `modularAbelianVariety_selmer_finite`: for an abelian variety over `ℚ`
  isogenous to a product of `A_f` with `L(A, 1) ≠ 0`, finiteness of `A(ℚ)` at a prime at which
  every constituent is admissible, with the inputs for constituents with complex
  multiplication as hypotheses. ModularIwasawaMainConjecturesPartII §8.7a supplies those
  inputs. Used in §2.4 with nontrivial characters.

### From ModularSymbolsPadicLFunctions

- §0.2: modular symbols and Manin's presentation; §0.3: Hecke operators on symbols; §0.5: level
  `Γ₁(N)` and diamond operators; §§0.6–0.8: duality, period symbols and the rational
  Drinfeld–Manin splitting; §1.1: periods; §1.2: the Mellin formula, whose case of the trivial
  character and `j = 0` is `2πi∫_{i∞}^0 f(z) dz = L(f, 1)` for a weight-two cusp form `f`.

### From CanonicalModelsAndGonality, HeightsRationalPointsAndObstructions and AdelicImagesAndModularCurves

- CanonicalModelsAndGonality §1.7 (gonality under extension of constants), §7.4
  (`gonality_le_two_mul_of_infinite_setOf_degree_le`, Frey's criterion), §8.6
  (`le_analyticGonality_compactifiedQuotient`, Abramovich's bound with `7/800`) and §8.7 (the
  transfer to a modular curve over `ℚ`, with the comparison of function fields as a hypothesis,
  which ModularCurvesPartII §6.1 supplies).
- HeightsRationalPointsAndObstructions §1.0 (quotients by abelian subvarieties) and §1.7
  (Mordell–Weil).
- AdelicImagesAndModularCurves §6.3: a point of order `N` on `E/K` is a noncuspidal `K`-point of
  `X₁(N)` with `E` the curve of the pair. §6.4: Mazur's theorem, used in Checks only.

### From EisensteinIdealAndRationalTorsion and CharacterSumsOverFiniteFields

- EisensteinIdealAndRationalTorsion §1.4 (the cuspidal class `[0] − [∞]` has exact order the
  numerator of `(p − 1)/12`), §4.1 (the winding element at prime level, its image `[0] − [∞]` in
  `J₀(p)(ℂ)` and its denominator), §7.1 (the moduli meaning of the two cusps at prime level);
  §8.8 in Checks.
- CharacterSumsOverFiniteFields §5.5: `norm_kloostermanSum_le`, `|K(χ; a, b)| ≤ 2√q` for
  `a, b ≠ 0`; §7.3: Kloosterman sums modulo an integer; §7.5: Salié's evaluation
  `kloostermanSum_zmod_primePow` and `kloostermanSum_zmod_primePow_eq_zero` for odd `p`, giving
  `|S(m, n; pᵏ)| ≤ 2p^{k/2}` for `k ≥ 2` and `p ∤ mn`, and the dyadic bound
  `norm_kloostermanSum_zmod_twoPow_le`, `|S(m, n; 2ᵏ)| ≤ 2√2 · 2^{k/2}` for `mn` odd.

## References

- D. Abramovich, *A linear lower bound on the gonality of modular curves*, Internat. Math. Res.
  Notices 1996, no. 20, 1005–1011.
- S. Bosch, W. Lütkebohmert, M. Raynaud, *Néron Models*, Ergebnisse der Mathematik (3) 21,
  Springer, 1990: §9.3.
- P. Deligne, M. Rapoport, *Les schémas de modules de courbes elliptiques*, in Modular Functions
  of One Variable II, Lecture Notes in Mathematics 349, Springer, 1973: chapters IV and VII.
- M. Derickx, S. Kamienny, W. Stein, M. Stoll, *Torsion points on elliptic curves over number
  fields of small degree*, Algebra Number Theory 17 (2023), 267–308,
  [arXiv:1707.00364](https://arxiv.org/abs/1707.00364): Definition 1.1, Lemmas 1.5, 1.7, 1.9,
  Definition 2.1, Theorem 2.2, Proposition 2.3, Definition 4.1, Lemma 4.2, Corollaries 4.3, 4.4,
  Propositions 5.1, 5.3, Corollary 5.2, Lemmas 5.5, 5.6, Theorem 6.1, Propositions 6.2, 6.3,
  Corollaries 6.4, 6.6, 6.8, Lemmas 6.7, 6.9, 6.10, Proposition 6.11 (numbering of version 2).
- G. Frey, *Curves with infinitely many points of fixed degree*, Israel J. Math. 85 (1994),
  79–83: Proposition 2.
- S. Kamienny, *Torsion points on elliptic curves and q-coefficients of modular forms*, Invent.
  Math. 109 (1992), 221–229.
- S. Kamienny, B. Mazur, *Rational torsion of prime order in elliptic curves over number
  fields*, with an appendix by A. Granville, Astérisque 228 (1995), 81–100.
- K. Kato, *p-adic Hodge theory and values of zeta functions of modular forms*, Astérisque 295
  (2004), 117–290: Corollary 14.3.
- Yu. I. Manin, *Parabolic points and zeta functions of modular curves*, Izv. Akad. Nauk SSSR
  Ser. Mat. 36 (1972), 19–66: §1.
- B. Mazur, *Modular curves and the Eisenstein ideal*, Publ. Math. IHÉS 47 (1977), 33–186:
  II §§4, 9, 18.
- B. Mazur, *Rational isogenies of prime degree*, Invent. Math. 44 (1978), 129–162: §§1–4.
- L. Merel, *Universal Fourier expansions of modular forms*, in On Artin's Conjecture for Odd
  2-dimensional Representations, Lecture Notes in Mathematics 1585, Springer, 1994, 59–94:
  Théorème 2 and Proposition 20.
- L. Merel, *Bornes pour la torsion des courbes elliptiques sur les corps de nombres*, Invent.
  Math. 124 (1996), 437–449: §1, Lemmes 2–5.
- J. S. Milne, *Jacobian varieties*, in Arithmetic Geometry (Storrs, 1984), Springer, 1986,
  167–212: §3.
- P. Parent, *Bornes effectives pour la torsion des courbes elliptiques sur les corps de
  nombres*, J. reine angew. Math. 506 (1999), 85–116,
  [arXiv:alg-geom/9611022](https://arxiv.org/abs/alg-geom/9611022): Proposition 1.3, Lemme 1.4,
  Théorèmes 1.5 and 1.6, Proposition 1.7, Corollaire 1.8, Proposition 2.1, §3.8, §§4.1, 4.8 and
  4.12, §5 (numbering of the arXiv version).
- P. Parent, *Torsion des courbes elliptiques sur les corps cubiques*, Ann. Inst. Fourier 50
  (2000), 723–749: Proposition 1.8, Lemme 1.9, Théorème 1.10.
- M. Rebolledo, *Merel's theorem on the boundedness of the torsion of elliptic curves*, in
  Arithmetic Geometry, Clay Mathematics Proceedings 8, American Mathematical Society, 2009,
  71–82: Theorems 1–5, Lemmas 1–2, Propositions 1–5, Remarks 1, 2 and 4.
