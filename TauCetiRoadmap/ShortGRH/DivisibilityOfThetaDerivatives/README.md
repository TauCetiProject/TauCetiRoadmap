# Roadmap: divisibility of derivatives of theta functions of CM lattices

**Summary.** This roadmap is local arithmetic, prime by prime, of theta functions with complex multiplication. Its
objects are the Taylor coefficients at the origin (the *jets*) of theta functions of vectors in the Weil representation
of a definite hermitian space over the CM field `E = K(ζ)`, `K = ℚ(√−d)`, when these theta functions are products of
theta functions of one elliptic curve with complex multiplication by `𝒪_K`, taken along the linear forms of a frame.
It bounds the `p`-adic valuations of such jets from below at every prime, by a closed formula at the primes that do
not split in `K`, and shows that this lower bound is attained up to one number whose archimedean size is controlled.

The argument of the family runs as follows: a one-sided bound for a sum over primes gives a half-plane free of zeros
of Dirichlet L-functions, and the one-sided bound comes from comparing an upper and a lower bound for the covolume of a
lattice of theta lifts (OneSidedPrimeSumBoundsAndAdmissibleData). The upper bound
(CompositeThetaLiftsAndShortForms) asks that a lift be divisible by a large power of each prime; this roadmap supplies
that divisibility for the jets that the lift is built from, as a lower bound for their valuations along products of
minors whose main term, summed over the primes, is the prime sum. The lower bound for one lift
(NormsOfThetaLiftsAndExchangeIdentities §§6.4, 6.5, the heights of Hecke values) uses the converse: a matching upper bound for the
valuation of one coefficient of an indicator datum, which this roadmap supplies. It also supplies the arithmetic of the field
`E` (its different, the decomposition of primes, its Weil data, the chosen places and some characters of `U(1)`) that
the other roadmaps of the family use: the residue characters of 1.5 and the characters and pairs of 1.6 are consumed by
OneSidedPrimeSumBoundsAndAdmissibleData §3.4 and by the roadmaps of the lifts, not by the later layers of this roadmap.

The headline theorems are these.

(1) *The count* (3.3). Let `p` be a prime that does not split in `K`, `ρ_p` and `γ_p` the numbers of 2.1 (for `p`
inert, `1/(p² − 1)` and `p/(p² − 1)`), and `F` a power series over `ℂ_p` in the entries of matrices `z_τ`, one for each
infinite place `τ` of `E`, such that `F(ϖz)` is an integral series times the exponential of `ϖ^{p+1}/p` times an integral
combination of the powers `Γ_e^{p^j}` of the couplings `Γ_e = Σ z_τ^{p^e}·z_{−p^eτ}` (`e` odd; all `e` if `p = d`), for
some `ϖ` of valuation `ρ_p`. Then the jet of `F` along a product of minors of shape `κ` has valuation at least an
explicit number `D_p(κ)`, which is `γ_p` per box less a deduction counted place by place against the partners
`−p^eτ`, up to a loss `f·N³·(1 + log_p B)`.

(2) *Divisibility of standard data* (4.10, 4.11). The jets of the theta functions of integral combinations of
translates of the integral vacuum by points with denominator `δ ∈ 𝒪_K` are integral at every prime at the scale
`δ̄·d·𝔱_E` of the Taylor series, hence at the scale `𝔱_E` at the primes that do not divide `d·N(δ)`; at a prime that
does not split in `K` and for `δ = 1` these theta functions have the normal form of (1) at the scale `𝔱_E`, so their
jets along products of minors, and along the entries of Schur matrices, have the divisibility `D_p(κ)`.

(3) *Sharpness* (5.6). For admissible data and degrees `l` with `κ(τ) ≤ l(τ) ≤ κ(τ) + x^{42}` there is one number
`t ≠ 0`, with all conjugates at most `exp(f·m·b/k)` in absolute value, such that at every prime `p` some coefficient
of degree `l` of the jet series `J_{π_M𝔱_E}` of an indicator datum on `12 × 1` matrices, times `∏_τ l(τ)!` and a
fixed scalar, has valuation at most `S_p + v_p(t)`, where `S_p` is the divisibility forced at the weights.

The standard theory is the reference for the objects of this roadmap: Weierstrass's sigma function and the classical
theta functions of an elliptic curve with complex multiplication, its formal group, the main theorem of complex
multiplication, the Chowla–Selberg formula, and the Weil representation on Schwartz–Bruhat functions with the theta
distribution. The roadmap states its results on those objects through the comparison layers of
ThetaFunctionsAndUnitsOfCMLattices (Layer 6) and WeilRepresentationsOnBanachSpacesOfData (Layer 10), in the paragraphs
*In standard terms* of the sections that other roadmaps use, and through its own Layer 6: read so, (2) and (3) are
statements about the derivatives at the origin of classical theta functions of Schwartz–Bruhat functions, made entire
by the factor `exp(|z|²/2)` and multiplied by one constant of complex absolute value `1` that the comparison does not
determine, and the rate `γ_p` is the rate of divisibility of the invariant derivatives of functions on the formal
group of the curve. The objects of the route (the reduced theta function normalised by its transformation law, the
model `𝒮(V)` with its theta functional) are one way to prove these results, and the proofs are stated on them. The
ring `𝒪[[y]]` is the ring of functions over `𝒪` of the formal group law of the curve in its parameter `y`
(ThetaFunctionsAndUnitsOfCMLattices §§1.4, 3.2).

There are six layers. Layer 1 is the field `E` and its characters. Layer 2 is the CM curve at a prime that does not
split in `K`, through the ring `𝒪[[y]]` of functions of the formal group law of the curve in its coordinate `y`
(ThetaFunctionsAndUnitsOfCMLattices §§1.4, 3.2): the Frobenius congruence for `θ`, the exponential factor of `θ` at the
scale `ϖ`, couplings and the normal form, resolutions of the identity, and the normal form of products of copies of
`θ` along a resolution. Layer 3 counts the divisibility of jets of series in normal form along products of minors.
Layer 4 builds the integral vacuum and the standard data from products of theta functions along tight frames and
proves the integrality and the divisibility of their jets. Layer 5 shows that the bound is attained. Layer 6 compares
with the standard theory what is particular to this roadmap: the rate `γ_p` of 5.2, read on the formal group law of
the curve in the parameter `y` (ThetaFunctionsAndUnitsOfCMLattices §1.4).

## Conventions and notation

- *Labels.* Under each section heading, `*Origin:*` says where its statement comes from and `*Method of the formal
  proof:*` how [ShortProof] proves it. [ShortProof] is the shorter formal proof of the family `ShortGRH`; the line
  "[ShortProof], `path` (`declarations`)" at the end of a section names the file (under `src/`) and the declarations
  where it proves the statement. Elsewhere the names of [ShortProof] occur only in entries of *Needs:* lines, which
  name the file and the declarations of [ShortProof] that prove the result used. Layer 6 is not part of the formal
  proof, and its `*Method:*` line is a proof route.
- *Primes and valuations.* `p` is a prime and `ι_p : ℂ → ℂ_p` a ring embedding; the statements hold for every choice
  of `ι_p`. `v` is the valuation of `ℂ_p` with `v(p) = 1`, written also `v_p`, `‖x‖ = p^{−v(x)}`, and `𝒪` is the
  valuation ring of `ℂ_p`. A series over `ℂ_p` is *integral* if its coefficients lie in `𝒪`; a complex number `c` is
  *`p`-integral* if `ι_p(c) ∈ 𝒪`; complex numbers and complex power series are read in `ℂ_p` through `ι_p`
  (coefficient by coefficient). An element `y` of a number field, or a finite adele of it, is *integral above `p`* if
  `v_w(y) ≥ 0` at every finite place `w` above `p`; a vector is integral above `p` if its coordinates are.
- *Jets.* For a polynomial `Q` and a power series `F` in the same variables, `jet_Q(F) := (Q(∂)F)(0) = Σ_k k!·Q_k·F_k`,
  with `k! := ∏_i k_i!` for a multi-index `k`.
- *The parameters and the data* are those of OneSidedPrimeSumBoundsAndAdmissibleData §2.1 (the parameters), §2.2 (the
  field) and §3.2 (admissible data): a multiple `q₀` of `18480` and a prime `d ≡ q₀/2 − 1 (mod q₀)` (so
  `d ≡ 7 (mod 8)`), `K = ℚ(√−d)`; for a level `s`, the CM field `E = K(ζ)` with `ζ` a primitive root of unity of order
  `q₁ = q₁(s)`, and `q₂ = (q₀d)^{s+6}`; admissible data `D` with their scales, ranks, weights, level primes and
  exponent `s`. Statements about data use the letters of that roadmap.
- *Places.* The infinite places of `E` form a group `Φ`, identified with `Gal(E/K)` and with `(ℤ/q₁)^×`; `τ` also
  denotes the embedding `E → ℂ` over `K` chosen at the place `τ` (a CM type). For an integer `ν`, `u(ν) ∈ Φ` is the class
  of `ν` if `ν` is prime to `q₁`, and `1` otherwise; `−p^eτ := u(−p^e)·τ` is the *partner* of `τ` for the exponent
  `e`. Complex conjugation is `y ↦ ȳ` on `E` and `w ↦ w̄` on its finite places; for `v ∈ Φ` and a finite place `w`,
  `v·w` is the pullback of `w` along the automorphism of `E` over `K` attached to `v`.

### Table of symbols

| Symbol | Meaning | Defined |
|---|---|---|
| `K, χ_K, d` | `ℚ(√−d)`, its quadratic character `(·/d)`, the prime `d ≡ 7 (mod 8)` | OneSidedPrimeSumBoundsAndAdmissibleData §2.1 |
| `E = K(ζ), q₁, q₂, s, f` | the CM field of level `s`, the order of `ζ`, `(q₀d)^{s+6}`, the level, the number of infinite places | OneSidedPrimeSumBoundsAndAdmissibleData §§2.1–2.2 |
| `Φ, u(ν), −p^eτ, v·w` | infinite places, the place of an integer, the partner, the action on finite places | Conventions |
| `β_K, P'(ζ), δ_E, rd_E` | `(1 + √−d)/2`, the derivative of the cyclotomic polynomial at `ζ`, an imaginary generator of the different, the root discriminant | 1.1 |
| `Fr_p` | the Frobenius element `(u(χ_K(p)p), χ_K(p)) ∈ Φ × {±1}` | 1.2 |
| `ȷ, α, 𝔞₀, Ô, υ, s₀` | the Weil data of `E`, the lattice `E ∩ αÔ`, the integral finite adeles, the splitting character, the number `s₀` | 1.4 |
| `π_M, π̄_M, M, p₀, p₁` | `M = p₀p₁` the level, `π̄_M ∈ 𝒪_K` of norm `M`, `π_M` its conjugate | OneSidedPrimeSumBoundsAndAdmissibleData §3.2; chosen places 1.5 |
| `ω, χ₀, χ_M, w₀` | the residue characters at the chosen places, two characters of `U(1)`, the weight `w₀ = κ + Δ/2` | 1.5, 1.6 |
| `π_p, v(π_p), q_p, ρ_p, γ_p` | a uniformiser of `K_𝔭`: `√−d` if `p = d` and `p` otherwise; `1/2` or `1`; the residue cardinality of `K_𝔭`, `p²` if `p` is inert and `p` otherwise; `v(π_p)/(q_p − 1)`; `1/(p − 1) − ρ_p` | 2.1 |
| `I_p°, I_p` | the odd `e ≥ 0` if `p` is inert, all `e ≥ 0` if `p = d`, none if `p` splits; the positive elements | 2.1 |
| `C, Λ, t, a₁, σ, θ, x, y, g, T` | a CM lattice, its point of order two, the reduced theta function normalised as a theta function for `H`, `θ = ` normalised translate of `σ`, `x = ℘(z+t) − ℘(t)`, `y`, `g = −log θ`, the formal parameter | 2.1 |
| `𝒪[[y]], 𝒪[[y(μz)]], θ^m(μz)` | integral series in `y`; integral series in the `y(μ_i z)`; `∏_jθ(μ_jz)^{m_j}` | 2.1, 2.5 |
| `c_ϖ, Γ_e, Ξ_λ` | `ϖ^{p+1}/p`, the couplings, the coupling series | 2.4 |
| `u†z`, resolution | `Σ conj(τ(u_c))·z_{τ,c}`; families with `z = Σ m_j(u_j†z)u_j` | 2.5 |
| `κ, P_y, a_τ, a′_τ, l_τ, B, D_p(κ)` | diagrams, products of minors, column and box counts, the predicted divisibility | 3.1 |
| `𝓔, Ω₀, A_K, 𝔣_E, 𝔱_E, Ω` | the CM curve `ℂ/Ω₀𝒪_K`, its period, `√(2π/√d)`, the period factor, the scale of Taylor series, `exp(γ − Re L′/L(1, χ_K))·2π/rd_E` | 4.2 |
| `𝒮(V), vac, θ_V, ϱ, semi, 𝒮_f, Θ_f, f(y), J_c(f)` | the Weil model of `V`, the vacuum, the theta functional, Heisenberg translation, the semicharacter, the finite part, the theta function of `f`, its values, its jet series at scale `c` | 4.1 |
| `θ°, c_vac` | the integral vacuum, the vacuum scale | 4.6 |
| `𝒟_p(V, δ)` | standard data of level `δ` at `p` | 4.8 |
| `val_n(ν)` | least valuation of a coefficient of degree `ν` on `n` copies | 5.1 |
| `κ(τ), b, x, x₁, a, k, m, r, t, l₀` | weights and the scales, ranks and exponents of the data | OneSidedPrimeSumBoundsAndAdmissibleData §3.2; `l₀`: §2.1 |
| `s_p(y, σ), S_p` | the local prime sum and its total `S_p = Σ_σ s_p(κ(σ), σ)` (the total is written `F(p)` in CompositeThetaLiftsAndShortForms) | OneSidedPrimeSumBoundsAndAdmissibleData §4.1 |
| `n♯, B_τ(l)` | `⌈6b/k⌉`, the product of the `n♯` integers after `(l − n♯)₊` | 5.4 |

## Layer 1: The field `E` and its characters

This layer is the arithmetic of `E = K(ζ)` that the jets and the lifts need: the ring of integers and the different
with an imaginary generator (1.1); the decomposition of the primes prime to `q₁d` by their Frobenius elements in
`Gal(E/ℚ) = Φ × {±1}` (1.2) and the primes `≡ 1 (mod q₁d)`, which split completely (1.3); the Weil data of `E` and
the number `s₀` whose conjugates over `K` have absolute value `(rd_E/√d)^{1/2}` (1.4); the chosen places above the
level and their residue characters (1.5); two characters of `U(1)` of given weight and the finiteness of pairs (1.6);
and the size of the different at the infinite places (1.7).

### 1.1 The integers and the different of `E`

*Origin:* adapted from the classical theory of the rings of integers and the differents of cyclotomic extensions of a
number field (Neukirch (1999), Chapter I §10 and Chapter III §2): here, for `E = K(ζ)` over `K = ℚ(√−d)`, the generator
`P'(ζ)` of the relative different, the ring `ℤ[β_K, ζ]`, and a purely imaginary generator of the absolute different with
the product of its absolute values.

*Method of the formal proof:* the value of the derivative of the cyclotomic polynomial at a primitive root `z` divides
`q₁` and lies in the relative different, and the integer `q₁d` lies in the different of `E`; this gives
`𝔇_{E/K} = (P'(z))` and `𝒪_E = 𝒪_K[z]`, and with `𝔇_K = (√−d)` the different of `E`. `P'(ζ)` is the product of the
`ζ − a` over the other primitive roots `a`, each of which becomes real after multiplication by some `u` with `ūu = 1`.
The product of the `|δ_E|_v` is computed from the absolute norm of the different, the discriminant.

Let `P(X)` be the cyclotomic polynomial of order `q₁` and `β_K := (1 + √−d)/2`.
(a) For every primitive `q₁`-th root of unity `z ∈ 𝒪_E`, `P'(z)` divides `q₁` and generates the relative different
`𝔇_{E/K}`, and `𝒪_E = 𝒪_K[z]`. Moreover `𝒪_E = ℤ[β_K, ζ]`, `β_K + β̄_K = 1`, `β_Kβ̄_K = (d + 1)/4`, and `E` contains a
primitive root of unity of order `5040`.
(b) There is `c ∈ 𝒪_E` with `c̄c = 1` such that `c·P'(ζ)` is fixed by complex conjugation. For such `c` the element
`δ_E := c·P'(ζ)·√−d` satisfies `δ̄_E = −δ_E`, generates the different `𝔇_E` of `E/ℚ`, and
`|δ_E|_v = |P'(ζ)|_v·√d` at every infinite place `v`.
(c) `∏_{v ∈ Φ} |δ_E|_v = rd_E^f`, where `rd_E` is the root discriminant of `E`.

*Needs:* OneSidedPrimeSumBoundsAndAdmissibleData §2.1 (the parameters), §2.2 (the fields `E = K(ζ)` of the tower);
Mathlib (`differentIdeal`, `Polynomial.cyclotomic`, `IsPrimitiveRoot`).

[ShortProof], `New/Derivatives/Field/PrimeDecomposition` (`New.Parameters.relDifferent_spec`,
`New.Parameters.adjoin_betaKInE_zetaInt_eq_top`, `New.Parameters.star_betaKInE`, `New.Parameters.betaKInE_mul_one_sub`,
`New.Parameters.exists_unit_mul_relDifferentGen_real`, `New.Parameters.deltaE`, `New.Parameters.star_deltaE`,
`New.Parameters.differentIdeal_eq_span_deltaE`, `New.Parameters.infinitePlace_apply_deltaE`,
`New.Parameters.prod_deltaE_eq_rootDiscr_pow`)

### 1.2 The decomposition of the primes prime to `q₁d`

*Origin:* adapted from the classical theory of Frobenius elements and decomposition groups in abelian extensions of
`ℚ` (Neukirch (1999), Chapter I §9): here, with the automorphisms of `E` written as pairs of a place `v ∈ Φ` and a sign (complex conjugation or not),
the Frobenius element `Fr_p = (u(χ_K(p)p), χ_K(p))`, and the inert primes written out.

*Method of the formal proof:* modulo a prime `w` above `p ∤ q₁d`, a ring automorphism of `𝒪_E` agrees with a power
`x ↦ x^{p^n}` of the Frobenius exactly when it does on `ζ` and on `β_K`, which generate `𝒪_E` (1.1); the place `u(a)`
acts by `ζ ↦ ζ^a`, `(√−d)^p ≡ χ_K(p)√−d`, and the powers of `ζ` stay distinct modulo `w` because `p ∤ q₁`. The norm of
`w` is the order of the Frobenius, and `p ∉ w²` because a square factor would divide the different, which contains
`q₁d`. Statement (f) is the case `n = 1`: a pair in `Φ × {±1}` acts modulo `w` as `x ↦ x^p` exactly when it is
`Fr_p`; and every automorphism of `E` is such a pair, because the automorphisms over `K` have index two in
`Gal(E/ℚ)` and complex conjugation is not one of them.

A pair `(v, 1) ∈ Φ × {±1}` stands for the automorphism of `E` over `K` attached to `v`, and `(v, −1)` for its composite
with complex conjugation; this identifies the group `Φ × {±1}` with `Gal(E/ℚ)`, which is abelian. Let `p ∤ q₁d` be
prime, `w` a finite place of `E` above `p`, and `Fr_p := (u(χ_K(p)·p), χ_K(p)) ∈ Φ × {±1}`.
(a) For `v ∈ Φ`: `v·w = w` if and only if `(v, 1)` is a power of `Fr_p`, and `v·w = w̄` if and only if `(v, −1)` is a
power of `Fr_p`.
(b) The norm of `w` is `p^m`, `m` the order of `Fr_p`, and `p` is unramified at `w`: `p ∈ w`, `p ∉ w²`.
(c) The places of `E` above a prime `p` are permuted transitively by `Gal(E/ℚ)`; every place `w′` above `p` is `v·w`
or the conjugate of `v·w` for some `v ∈ Φ`.
(d) If `p` is inert in `K`: `v·w = w` if and only if `v` is an even power of `u(−p)`; `v·w = w̄` if and only if `v` is
an odd power of `u(−p)`; the norm of `w` is `p^{lcm(o, 2)}`, `o` the order of `u(−p)`; and for odd `n` and every
`y ∈ 𝒪_E`, `y^{p^n} ≡ σ_n(ȳ) (mod p)`, where `σ_n` is the automorphism of `E` over `K` attached to `u(−p^n)`.
(e) If a finite place `w` satisfies `w̄ = w`, then `β_Kβ̄_K ∉ w`, the prime `p` below `w` does not divide `q₁`, and
`p ≡ −1 (mod 2^{s+1})`.
(f) Read in `Gal(E/ℚ)`, `Fr_p` satisfies `Fr_p(y) ≡ y^p (mod w)` for every `y ∈ 𝒪_E`, and it is the only element of
`Gal(E/ℚ)` that does: `Fr_p` is the arithmetic Frobenius at `w` (Mathlib `IsArithFrobAt`, over `ℤ`), that is, the
Frobenius element of `p` in the abelian extension `E/ℚ`, the same at every place above `p`.

*Needs:* 1.1; OneSidedPrimeSumBoundsAndAdmissibleData §2.2 (the places `Φ` of `E` and `u(ν)`, written `[ν]` there);
Mathlib (`IsArithFrobAt`).

[ShortProof], `New/Derivatives/Field/PrimeDecomposition` (`New.Parameters.frobElem`,
`New.Parameters.map_galOfPlaceInt_eq_pow_iff_eq_frobElem_pow`,
`New.Parameters.smul_eq_iff_exists_frobElem_pow`, `New.Parameters.q_eq_pow_orderOf_frobElem`,
`New.Parameters.intValuation_natCast_eq_exp_neg_one`, `New.Parameters.exists_gal_smul_mem_iff`,
`New.Parameters.exists_smul_eq_or_star`, `New.Parameters.smul_eq_self_iff_of_inert`,
`New.Parameters.smul_eq_star_iff_of_inert`, `New.Parameters.q_eq_pow_lcm_of_inert`,
`New.Parameters.natCast_dvd_pow_sub_galOfPlaceInt_star`, `New.Parameters.betaKInE_mul_star_notMem_of_star_eq`,
`New.Parameters.not_dvd_q₁_of_star_eq`, `New.Parameters.natCast_eq_neg_one_of_star_eq`)

### 1.3 Primes congruent to `1` modulo `q₁d`

*Origin:* adapted from the classical theory of completely split primes in abelian extensions (Neukirch (1999),
Chapter I §9): here, for a prime
`p ≡ 1 (mod q₁d)` and an integer `a` of `E` with `aā = pc`, the bijection between the places `Φ` and the places above
`p` that divide `a`.

*Method of the formal proof:* the Frobenius element of 1.2 is trivial, so the stabiliser of a place above `p` is trivial
and no place is sent to its conjugate; the places above `p` dividing `a` are one in each pair `{w, w̄}` because
`aā = pc` with `c` prime to `p`, and the orbit of one of them under `Φ` gives the bijection.

Let `p ≡ 1 (mod q₁d)` be prime and `w` a finite place of `E` above `p`.
(a) `χ_K(p) = 1`, `Fr_p = 1`; `v·w = w` only for `v = 1`, `v·w ≠ w̄` for every `v ∈ Φ`, and `w` has norm `p`. If `v·w`
is `u·w` or its conjugate, then `u = v`.
(b) Let `a ∈ 𝒪_E` with `aā = p·c` for a natural number `c` prime to `p`. Then `w` contains exactly one of `a` and `ā`;
if `a ∈ w`, then `v_w(a) = 1`; and the places above `p` that contain `a` are in bijection with `Φ`.

*Needs:* 1.2.

[ShortProof], `New/Derivatives/Field/PrimeDecomposition` (`New.Parameters.chiK_eq_one_of_modEq_one`,
`New.Parameters.frobElem_eq_one`, `New.Parameters.smul_ne_star`), `New/Derivatives/Field/WeilData` (`New.Parameters.smul_eq_self_iff_eq_one`,
`New.Parameters.q_eq_of_modEq_one`, `New.Parameters.star_mem_iff_notMem`, `New.Parameters.intValuation_eq_of_mul_star`,
`New.Parameters.eq_of_smul_eq_or_smul_eq_star`, `New.Parameters.nonempty_infinitePlace_equiv_finPlace`)

### 1.4 The Weil data of `E` and the number `s₀`

*Origin:* particular to this proof: Weil data for `E` with `ȷ = −1/√−d` and the finite idele `α` built from `P'(ζ)`,
and a root `s₀` of `υ(α)^{−1}|α|^{1/2}` whose conjugates over `K` all have `|σ(s₀)|² = rd_E/√d`.

*Method of the formal proof:* the valuation of `αᾱP'(ζ)` is read off at each finite place: at the places dividing
`β_K` the idele `α` is `P'(ζ)^{−1}`, at those dividing `β̄_K` its conjugate is, every place dividing `P'(ζ)` divides
`β_K` or `β̄_K`, and `P'(ζ)` has the same valuation at `w` and at `w̄`; with 1.1 (b) this gives `ȷαᾱ`. A power of
`υ(α)` lies in `K` because it is the norm to `K` of an element of `E`, so the conjugates of `s₀` over `K` have the
absolute value of `s₀`, and `|s₀|^{2f} = |α| = ∏_v |P'(ζ)|_v`, which 1.1 (b), (c) turn into `(rd_E/√d)^f`.

Let `α` be the finite idele of `E` whose component is `P'(ζ)^{−1}` at the finite places that divide `β_K` and `1` at the
others, `Ô` the ring of integral finite adeles of `E`, and `𝔞₀ := E ∩ αÔ`.
(a) `α^{−1} ∈ Ô` and `q₁α ∈ Ô`; at every finite place `w`, `αᾱP'(ζ)` is a unit, and `v_w(ȷαᾱ) = −v_w(𝔇_E)` for
`ȷ := −1/√−d`; that is, `ȷ𝔞₀𝔞̄₀ = 𝔇_E^{−1}`.
(b) `ȷ̄ = −ȷ`, `τ(ȷ) = i/√d` for every `τ ∈ Φ`, and `(1 − ȷ^{−1})/2 = β_K`. Every root of unity `y ∈ E` is `δ/δ̄` for
a unit `δ` of `𝒪_E` with `N_{E/K}(δ) = 1`; `12` divides `q₁`, and `N_{E/K}(ζ^k) = N_{E/K}(ζ − 1) = 1`.
(c) *Weil data* for a CM field `E` with a CM type are: a *splitting character* `υ`, that is a unitary character of the
idele classes of `E` with `υ(x̄) = υ(x)^{−1}` and `υ(x) = ∏_τ x_τ/|x_τ|` on the ideles whose finite part is a unit; a
purely imaginary `ȷ ∈ E` with `Im τ(ȷ) > 0` for every `τ` of the CM type and `(1 − ȷ^{−1})/2` an algebraic integer; and a
finite idele `α` with `v_w(ȷαᾱ) = −v_w(𝔇_E)` at every finite place `w`; for a field `E` that contains a primitive root
of unity of order `5040`. Every splitting character of such a field is `−1` at the chosen uniformiser of every finite
place `w = w̄` (IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 (b)); this value is a consequence of the
conditions above, not a further condition. The elements `ȷ`, `α` above and some splitting
character `υ` are Weil data for `E`.
(d) Let `s₀` be the principal `f`-th root of `υ(α)^{−1}·|α|^{1/2}`, `|α|` the idele norm. Some positive power of `s₀`
lies in `K`, `|α| = ∏_{v∈Φ} |P'(ζ)|_v`, and `|σ(s₀)|² = rd_E/√d` for every automorphism `σ` of `ℂ` over `K`.

*Needs:* 1.1, 1.2; IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 (a splitting character exists on a CM field
that contains a primitive `5040`-th root of unity and in which every root of unity is `δ/δ̄` for a unit `δ` of norm `1`
to the product of the embeddings of the CM type; and every splitting character of a CM field that contains a primitive
`5040`-th root of unity has the value `−1` at the chosen uniformiser of every finite place `w = w̄`);
WeilRepresentationsOnBanachSpacesOfData §3.1 (the definitions of splitting characters and of Weil data); Tau Ceti
`TauCeti.GlobalNumberFields.ideleNorm` (the idele norm `|x|` of an idele of `E`, the product of the squares of the absolute values at the infinite places and of the normalised absolute values at the
finite places, a positive real number; a finite idele is read as the idele with component `1` at every infinite
place, which defines its norm; [ShortProof] `Lib/Adelic/Adeles/IdeleModulus.lean` (`New.ideleAbs`,
`New.ideleAbs_nonneg_and_ne_zero`, `New.finIdeleAbs`)); IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (for Weil data on `E`, with
`χ_f(x) := υ(x)|x|^{−1/2}` the character of the finite ideles attached to the splitting character `υ`, and a finite
idele `x`: there are `n > 0` and `y ∈ E^×` with the valuations of `x^n` at every finite place and
`χ_f(x)^n = ∏_{τ∈Φ} τ(ȳ)`).

[ShortProof], `New/Derivatives/Field/WeilData` (`New.Parameters.α`, `New.Parameters.inv_alpha_mem`,
`New.Parameters.q₁_mul_alpha_mem`, `New.Parameters.v_alpha_mul_star_mul_relDifferentGen`,
`New.Parameters.v_weilData_j_mul_alpha_mul_star`, `New.Parameters.exists_unit_prod_phi_eq_one_and_mul_star_eq`,
`New.Parameters.twelve_dvd_q₁`, `New.Parameters.norm_zeta_pow_eq_one`, `New.Parameters.norm_zeta_sub_one_eq_one`,
`New.Parameters.instWeilDataE`, `New.Parameters.phi_weilData_j`, `New.Parameters.traceOne_eq_betaKInE`,
`New.Parameters.vacuumRoot`, `New.Parameters.exists_vacuumRoot_pow_mem`, `New.Parameters.ideleAbs_alpha_eq_prod`,
`New.Parameters.norm_gal_vacuumRoot`)

### 1.5 Chosen places and the residue characters `ω`

*Origin:* definitions and conventions.

*Method of the formal proof:* definitions; the facts follow from 1.3, since `p₀, p₁ ≡ 1 (mod q₁d)` and `q₂² | p_i − 1`
for the level primes of the data.

For admissible data with level primes `p₀, p₁`, `M = p₀p₁` and `π̄_M ∈ 𝒪_K` of norm `M`, put `π_M := conj(π̄_M) ∈ 𝒪_E`,
so `π_Mπ̄_M = M`. A finite place `w` of `E` is *chosen* if `π_M ∈ w`. Facts: every chosen place lies above `p₀` or `p₁`,
and a place above `p_i` has norm `p_i`; there are finitely many chosen places; and `π_Mπ̄_M = p_i·c` with `c` prime to
`p_i`, so 1.3 (b) applies to `a = π_M` at `p₀` and at `p₁`. At each chosen place fix a character of order `q₂²` of the
residue field and let `ω_w` be its `q₂`-th power, of order `q₂`; at the other finite places `ω_w := 1`. Then
`ω_w(x) = 1` whenever `x^{q₁} = 1` in the residue field, and for every family of residue characters `ψ` with `ψ_w = 1`,
`(ω^nψ)_w^{q₂} = 1`.

*Needs:* 1.3; OneSidedPrimeSumBoundsAndAdmissibleData §3.2 (the level primes `p₀, p₁`, the level `M`, `π̄_M`),
§3.3 (e) (`p_i ≡ 1 (mod q₁d)` and `q₂² | p_i − 1`).

[ShortProof], `New/Derivatives/Field/ChosenPlaces` (`New.Data.piM`, `New.Data.IsChosen`, `New.Data.piM_mul_star`,
`New.Data.exists_piM_mul_star_eq_levelPrime_mul_coprime`, `New.Data.exists_levelPrime_mem_of_isChosen`, `New.Data.q_eq_levelPrime`, `New.Data.finite_isChosen`,
`New.Data.chiMLocal`, `New.Data.orderOf_chiMLocal`, `New.Data.chiMLocal_apply_eq_one_of_pow_q₁_eq_one`,
`New.Data.chiMLocal_zpow_mul_pow_eq_one`)

### 1.6 Characters of `U(1)` of given weight, and pairs

*Origin:* adapted from the classical theory of algebraic Hecke characters (Weil (1956): a character of given infinity
type and tame part exists when the type is trivial on the global units), on the norm-one torus of a CM field: here for the
weights `−a·w₀` and the tame parts `ω^n`; the finiteness of pairs is particular to this proof.

*Method of the formal proof:* an element `γ` of `E` with `γγ̄ = 1` that is integral is a power of `ζ`, and
`∏_v v(ζ^k)^{w₀(v)} = 1` because `w₀(v) ≡ Δ/2 (mod q₁)` at every place (the weights `κ(v)` are multiples of `q₁`)
and `N_{E/K}(ζ) = 1`; by 1.5, `ω` is trivial on the reductions of the powers of `ζ`. The existence theorem of
IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (c) then gives the characters. A pair is determined by its
character, and the characters with given weight and tame part are finite in number; the weights and the tame parts at
the finitely many chosen places range over finite sets.

Let `w₀ := κ + Δ/2` be the weight of the data at the infinite places (OneSidedPrimeSumBoundsAndAdmissibleData §3.2).
`U(1)` is the norm-one torus of `E/E⁺`; its adelic points `U(1)(𝔸_{E⁺})` are the ideles `γ` of `E` with `γγ̄ = 1`, and its
rational points `U(1)(E⁺)` the `γ ∈ E^×` with `γγ̄ = 1`. A character of `U(1)(𝔸_{E⁺})` trivial on `U(1)(E⁺)` has *weight*
`e : Φ → ℤ` and *tame part* `ψ` (a family of characters of the residue fields, almost all trivial) if its value at every
`γ` with integral finite part is `∏_v γ_v^{e(v)}·∏_w ψ_w(γ mod w)`.
(a) For all natural numbers `a, n` there is a character `μ` of `U(1)(𝔸_{E⁺})` trivial on `U(1)(E⁺)` of weight `−a·w₀` and
tame part `ω^n`: `μ(γ) = ∏_v γ_v^{−a·w₀(v)}·∏_w ω_w(γ mod w)^n` for `γ` with integral finite part. Fix `χ₀` for
`(a, n) = (1, 0)` and `χ_M` for `(a, n) = (0, 1)`.
(b) A *pair* is a character `ν` of `U(1)(𝔸_{E⁺})/U(1)(E⁺)` of weight `−c` with `c : Φ → ℕ` and tame part trivial off the
chosen places, together with an integer `z` with `1 ≤ z ≤ t` and `z ≤ c(v) ≤ 4b` at every `v ∈ Φ`. There are finitely
many pairs.

*Needs:* 1.5; OneSidedPrimeSumBoundsAndAdmissibleData §3.2 (the weights `κ`, the gap `Δ`, `t`, `b`);
IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (c), (d) (characters of `U(1)(𝔸_{E⁺})` trivial on `U(1)(E⁺)` with a
given weight `e` and a given tame part `ψ` supported on a finite set of places: one exists when
`∏_v γ_v^{e(v)}·∏_w ψ_w(γ mod w) = 1` for every `γ ∈ U(1)(E⁺)` integral at all finite places, and there are finitely
many for each `(e, ψ)`).

[ShortProof], `New/Derivatives/Field/ChosenPlaces` (`New.Data.exists_zeta_pow_eq_of_isIntegral`,
`New.Data.prod_phi_zeta_pow_pow_liftWeight_zero_eq_one`, `New.Data.exists_char_hasWeight`, `New.Data.chiZero`,
`New.Data.chiM`, `New.Data.CriticalPair`, `New.Data.finite_criticalPair`)

### 1.7 The size of the different at the infinite places

*Origin:* particular to this proof: `|δ_E|_v` is `q₁/q₀·√d` up to a factor bounded by the constants of `q₀` and `d`,
so it has the size of the root discriminant at every infinite place.

*Method of the formal proof:* `P'(ζ)` at `v` is `T·v(ζ)^{T−1}` times the derivative of the cyclotomic polynomial of
order `q₀` at a primitive `q₀`-th root of unity, with `T = q₁/q₀`, since `q₁/q₀` is divisible only by primes dividing
`q₀`; the logarithm of the last factor is bounded by the sum over the primitive `q₀`-th roots.

(a) At every infinite place `v` of `E`, `|δ_E|_v = A·(q₁/q₀)·√d` for some `A > 0` with `|log A| ≤ C_P`, where `C_P`
is the constant of the parameters (of which only the term `Σ_ξ |log|Φ′_{q₀}(ξ)||` is used); hence
`|log|δ_E|_v − log rd_E| ≤ 2C_P`.

The bounds for admissible data that follow from (a) and the scales, `x^{10} ≤ |δ_E|_v ≤ x^{12}` at every infinite
place and `x^{10} ≤ rd_E ≤ x^{12}`, are OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (c), with the other sizes of the
data.

*Needs:* 1.1; OneSidedPrimeSumBoundsAndAdmissibleData §3.1 (the constant `C_P` of the parameters).

[ShortProof], `New/Derivatives/Field/ChosenPlaces` (`New.Parameters.exists_abs_log_le_and_apply_deltaE_eq`,
`New.Parameters.abs_log_deltaE_sub_log_rootDiscr_le`)

## Layer 2: The formal group and the exponential factor

This layer works with one elliptic curve with complex multiplication by `𝒪_K`, at a prime `p` that does not split in
`K`. The theta function `θ` of the curve is integral in the formal parameter up to an exponential factor; scaling the
variable by an element `ϖ` of valuation `ρ_p` brings the exponent into a normal form modulo `π_p`, a combination of the
series `(z^{p^e}·z)^{p^j}` (2.3), and the Frobenius congruence `θ(π_p z) ≡ θ(z)^{q_p}` (2.2) is what produces it. In
several variables, along the linear forms of a resolution of the identity whose vectors are integral above `p`, the
`p^e`-th power at a place is complex conjugation at its partner `−p^eτ` modulo `π_p` (2.6), so the exponents of the
factors add up to a combination of the *couplings* `Γ_e = Σ z_τ^{p^e}z_{−p^eτ}`: the product has the normal form of
2.4.

### 2.1 CM lattices, their functions, and the numbers attached to a prime

*Origin:* definitions and conventions.

*Method of the formal proof:* definitions; the facts on `ρ_p` and `γ_p` are computations, the sum for `γ_p` a
geometric series.

*CM lattices.* A *CM lattice* `C` (for the prime `d`) is a lattice `Λ ⊂ ℂ` stable under `𝒪_K`, with a point `t` with
`2t ∈ Λ`, `t ∉ Λ`, such that `β_Kt, β̄_Kt ∉ Λ` for `β_K = (1 + √−d)/2`, scaled so that `g₂(Λ) = 12℘(t)² − 4` (that is,
`℘″(t) = 2`), together with `a₁ ∈ ℂ` with `a₁² = 12℘(t)`. With `A` the area of `ℂ/Λ`, the hermitian form
`H(l, z) = (π/A)·l̄z` and its translations `T^m_l g(z) := exp(−mπ(z·l̄ + |l|²/2)/A)·g(z + l)` (degree `m`), the
*reduced theta function* `σ` of `Λ` is defined by its transformation law, not by the Weierstrass product
(ThetaFunctionsAndUnitsOfCMLattices §1.2): it is the odd theta function for `H` with derivative `1` at `0`, that is
the odd entire function with `σ′(0) = 1` and
`σ(z + l) = ε(l)·exp(H(l, z) + H(l, l)/2)·σ(z)` for `l ∈ Λ`, where `ε(l) = 1` if `l ∈ 2Λ` and `ε(l) = −1` otherwise. It is
the classical Weierstrass sigma function `σ_W` of `Λ` times a Gaussian: `σ(z) = σ_W(z)·exp(−s₂z²/2)`, where `s₂` is the
constant with `η(l) = s₂l + (π/A)l̄` for the quasi-periods `η` of `σ_W`. The sigma function of the literature is
`σ_W`, which equals `σ` only when `s₂ = 0`. The route does not use the classical `σ_W`: its second logarithmic
derivative is `−℘`, not `−℘ − s₂`. Put:
`θ(z) := T^1_tσ(z)/T^1_tσ(0)`, `x(z) := ℘(z + t) − ℘(t)`,
`y(z) := (℘′(z + t) − a₁x(z))/2`, and `g := −log θ`. Then `θ` is even, `θ(0) = 1`, `θ′(0) = 0`, `σ² = xθ²`, and
`g″ = g″(0) + x`. Read in `ℂ_p` through `ι_p`, these are power series in `z`.
`𝒪[[y]]` is the ring of series `G(y)` with `G` integral; at a prime `p` it equals `𝒪[[T]]`, where the formal parameter
`T` is the part of `y` in the degrees `≡ 1 (mod q_p − 1)`. For linear forms `μ_1, …, μ_k` over
`ℂ_p` in variables `z`, `𝒪[[y(μz)]]` is the ring of series `G(y(μ_1z), …, y(μ_kz))` with `G` integral, and, for
exponents `m_j ∈ ℕ`, `θ^m(μz) := ∏_j θ(μ_jz)^{m_j}`. The formal group of the title of this layer is the formal group
law `Ê^y_C` of the curve `y² + a₁xy = x³ + x` in the parameter `y` (ThetaFunctionsAndUnitsOfCMLattices §1.4), whose
exponential is the Taylor series of `y`, whose ring of functions over `𝒪` is `𝒪[[y]]` and of which `T` is another
parameter (see In standard terms).

*Numbers at a prime.* For a prime `p`, let `K_𝔭` be the completion of `K` at a prime `𝔭` of `𝒪_K` above `p`. The
uniformiser `π_p` chosen in `K_𝔭` is `√−d` if `p = d` and `p` otherwise, of valuation `v(π_p) = 1/2` if `p = d` and
`1` otherwise, the inverse of the ramification index of `K_𝔭` over `ℚ_p`; the cardinality `q_p` of the residue field of
`K_𝔭` is `p²` if `p` is inert in `K` and `p` otherwise; `ρ_p := v(π_p)/(q_p − 1)`, the valuation of the nonzero roots
of `π_pX + X^{q_p}`, is `1/(p − 1)`, `1/(p² − 1)`, `1/(2p − 2)` for `p` split, inert, `p = d`; and
`γ_p := 1/(p − 1) − ρ_p` is `0`, `p/(p² − 1)`, `1/(2p − 2)`. `I_p°` is the set of odd `e ≥ 0` if `p` is inert, of all
`e ≥ 0` if `p = d`, and is empty if `p` splits; `I_p` is the set of its positive elements. Then
`γ_p = v(π_p)·Σ_{e∈I_p} p^{−e}`, `0 ≤ γ_p ≤ 1`, and a prime that does not split in `K` is odd and at least `13`.

**In standard terms.** By the identity `σ = σ_W·exp(−s₂z²/2)`, `θ(z) = exp(−s₂z²/2 − η(2t)z/2)·σ_W(z + t)/σ_W(t)`,
where `η(2t)/2 = s₂t + (π/A)t̄` is the value at `t` of the logarithmic derivative of `σ_W`: `θ` is the Gaussian
`exp(−s₂z²/2)` times the classical function `exp(−η(2t)z/2)·σ_W(z + t)/σ_W(t)` of the half-period `t`, whose square is
`(℘ − ℘(t))·σ_W²`; and `g″ = s₂ + ℘(z + t)`. The ring `𝒪[[y]]` is the ring of functions, over `𝒪`, of the formal group
law of `y`, whose invariant derivation is `d/dz` (ThetaFunctionsAndUnitsOfCMLattices §3.2 (c)). The identity
`σ = σ_W·exp(−s₂z²/2)`, with the constant `s₂`, is ThetaFunctionsAndUnitsOfCMLattices §6.1 (a), (b); the formula for
`θ`, in which the classical function of the half-period `t` is written `σ_{W,t}`, is its §6.2 (a); and the formula for
`g″` follows from its §6.1 (c). By its §1.4, the formal group law of `y` is the formal group law of the curve
`y² + a₁xy = x³ + x`, formed at its origin in the parameter `−x/y` and rewritten in the parameter `Q ↦ y(Q + (0, 0))`,
the coordinate `y` translated by the point `(0, 0)` of order two; `𝒪[[y]]` is the ring of integral series in the
parameter `−x/y`, read along the uniformisation (its §3.2 (c), §6.4 (a)); and `T` is another parameter of the same
formal group (its §4.3 (g)).

**Checks.** `θ′(0) = 0`, because `θ` is even: `σ` is odd and `t` has order two. With the classical `σ_W` in place of `σ`
the same formula gives a function with logarithmic derivative `ζ(t) − πt̄/A = s₂t` at `0`, and `s₂ ≠ 0` for the lattices
`Ω₀𝒪_K`; then `θ(pz)/θ(z)^{p²}` is not even at an inert `p`, and 2.2 (a) fails. For `p` inert,
`γ_p = Σ_{e odd} p^{−e} = p/(p² − 1)`; for `p = d`, `γ_p = ½·Σ_{e≥1} p^{−e} = 1/(2p − 2)`.

*Needs:* ThetaFunctionsAndUnitsOfCMLattices §§1.2, 1.3, 1.4, 3.5, 3.6, 4.1, 4.3 (for a lattice `Λ` with a point `t` with `2t ∈ Λ`, `t ∉ Λ`, scaled so that
`g₂(Λ) = 12℘(t)² − 4`, and `a₁` with `a₁² = 12℘(t)`: the odd entire function `σ` with `σ′(0) = 1` and
`σ(z + l) = ε(l)·exp(H(l, z) + H(l, l)/2)·σ(z)` for `l ∈ Λ` exists; `θ` is even with `θ(0) = 1`;
`θ² = (℘ − ℘(t))σ²` off `Λ` and `σ² = xθ²` off `t + Λ`; `x′² = x(4x² + a₁²x + 4)` and `y² + a₁xy = x³ + x` off
`t + Λ`; as power series over `ℂ_p`, `g″ = g″(0) + x`; and, for `d` a prime `≡ 7 (mod 8)` and a CM lattice, the part
`T` of `y` in the degrees `≡ 1 (mod q_p − 1)` lies in `𝒪[[y]]` and every series of `𝒪[[y]]` is an integral series in
`T`); OneSidedPrimeSumBoundsAndAdmissibleData §2.1 (the prime `d` and the
primes dividing `q₀`, which split in `K`).

[ShortProof], `New/Derivatives/FormalGroup/Resolution` (`New.CMLattice.thetaProd`); the other objects of this section
are the definitions of `src/Lib` named on the *Needs:* line

### 2.2 The Frobenius congruence for `θ`

*Origin:* particular to this proof: the congruence `θ(π_pz) ≡ θ(z)^{q_p}` modulo `π_p` in `𝒪[[y]]` at a prime that does
not split in `K`, and the unit coefficient of `z^{p−1}` in `x` at an inert prime.

*Method of the formal proof:* `θ(π_pz)/θ(z)^{q_p}` is an even elliptic function, hence a polynomial `R(x)` of degree
less than `q_p/2`; the coefficients of `q_pg(z) − g(π_pz)` of degree below `q_p` are divisible by `π_p` (using
`|π_p|·|g_n| ≤ 1` there), which forces `R(x) ≡ 1` modulo `π_p` below the degree `q_p` and hence everywhere. For the
coefficient of `z^{p−1}` in `x`, the numbers `h_n = [z^{p−1}]x^n` satisfy a three-term recursion modulo `p`, from
`x′² = 4x³ + a₁²x² + 4x`, that links `h_0 = 0`, `h_1 = [z^{p−1}]x` and `h_{(p−1)/2} = 1` (as `x = z² + ⋯`) and forces
`h_1` to be a unit.

Let `C` be a CM lattice and `p` a prime that does not split in `K`.
(a) `θ(π_pz) = θ(z)^{q_p}·R(x(z))` for a polynomial `R` over `ℂ_p` with `2·deg R < q_p`.
(b) `θ(π_pz) = θ(z)^{q_p}·(1 + π_pH)` for some `H ∈ 𝒪[[y]]`.
(c) `q_p·g(z) − g(π_pz) = π_pH′` for some `H′ ∈ 𝒪[[y]]`.
(d) If `p` is inert in `K`, the coefficient of `z^{p−1}` in `x` is a unit of `𝒪`.

*Needs:* 2.1; ThetaFunctionsAndUnitsOfCMLattices §§1.4, 1.5, 3.1, 3.2, 3.3, 4.3 (for CM lattices `C`, `C′`, `d` a prime `≡ 7 (mod 8)`, and a prime `p` with `ι_p`.
A *section of degree `m`* of `C` is an entire function `f` with `T^m_lf = χ(l)^m·f` for `l ∈ Λ`, `χ` the multiplier
of `θ`; its *torsion values* are the numbers `(T^m_uf)(0)`, `u ∈ ℚΛ`, and they are *integral* if their images under
`ι_p` are. (i) `θ` is a section of degree `1` with integral torsion values. (ii) If `aΛ ⊂ Λ′` and
`|a|²·area(Λ) = N·area(Λ′)` with `N` a natural number, and `g` is a section of degree `k` of `C′`, then `z ↦ g(az)` is
a section of degree `kN` of `C`, with integral torsion values if `g` has them. (iii) An even section `f` of degree `m`
with integral torsion values is `θ^m·R(x)`, as power series over `ℂ_p`, for a polynomial `R` with `2·deg R ≤ m` and
coefficients integral under `ι_p`. (iv) `x ∈ 𝒪[[y]]`. (v) The coefficients of a series of `𝒪[[y]]` in the degrees
below `q_p` are integral); ShortGRH background (for a power series `G` in one variable over `ℂ_p` with `G(0) = 0`,
`c ∈ ℂ_p` with `v(c) ≥ 1/(p − 1)` and `l ≥ 0`: if `c` divides the coefficients of `G` in the degrees below `l`, then
`c` divides the coefficients of `exp(G) − 1` in the degrees below `l`; and, for `c ≠ 0`, a series `T = z + O(z²)` and
`H ∈ 𝒪[[T]]`, if `exp(cG) = 1 + cH`, then `G ∈ 𝒪[[T]]`; [ShortProof] `Lib/General/Algebra/SeriesBounds.lean` (`New.norm_coeff_expSubst_sub_one_le`,
`New.IsSeriesGenerator.mem_of_expSubst_smul_eq`)).

[ShortProof], `New/Derivatives/FormalGroup/FrobeniusCongruence` (`New.CMLattice.exists_rescale_theta_eq_pow_mul_aeval`,
`New.CMLattice.exists_rescale_theta_eq_pow_mul_one_add_smul`, `New.CMLattice.exists_negLogTheta_frobenius_congruence`,
`New.CMLattice.norm_coeff_taylorVia_translatedX_eq_one`)

### 2.3 The exponent on one curve

*Origin:* particular to this proof: at a prime that does not split in `K`, `θ(ϖz)` is an integral series times
`exp(c_ϖΞ)` for some `ϖ` of valuation `ρ_p`, with `Ξ` integral and congruent modulo `π_p` to a combination of the
series `(z^{p^e}·z)^{p^j}`, `e ∈ I_p°`. The integral expansions of theta functions of CM curves at ordinary primes are
in Bannai and Kobayashi (2010); the primes here are the supersingular and the ramified ones.

*Method of the formal proof:* only the part `g^♭` of `g` in the degrees `≡ p + 1 (mod q_p − 1)` can fail to be
integral after scaling: the complementary factor `θ·exp(g^♭)` is a `(q_p − 1)`-th root, with `q_p − 1` prime to `p`, of a
product of series `θ(ζz)^{±1}` over roots of unity `ζ` that lies in `𝒪[[y]]`, so it lies there too. For
`Ξ₁ := −g^♭(ϖz)/c_ϖ` the congruence 2.2 (c) becomes a functional equation under `z ↦ π_pz`; written in the scaled
parameter `Y := T(ϖz)/ϖ ≡ Σ_j z^{q_p^j}`, it has one solution modulo `π_p` in each degree, namely `λY^{p+1}` at an inert
prime and `λ(Y² − z²/2)` at `p = d`. The constant `λ` at an inert prime is a unit because the coefficient of `z^{p+1}`
in `Ξ₁` is a unit multiple of the coefficient of `z^{p−1}` in `x`, which 2.2 (d) makes a unit.

Let `C` be a CM lattice, `p` a prime that does not split in `K`, and `c_ϖ := ϖ^{p+1}/p` for `ϖ ∈ ℂ_p`.
(a) If `ϖ ≠ 0` and `v(ϖ) ≥ ρ_p`, then `θ(ϖz) = W·exp(c_ϖΞ₁)` with `W ∈ 𝒪[[z]]`, where `Ξ₁ := −g^♭(ϖz)/c_ϖ` and `g^♭` is
the part of `g` in the degrees `≡ p + 1 (mod q_p − 1)`.
(b) There are `ϖ ∈ ℂ_p` with `v(ϖ) = ρ_p`, series `Ξ, W ∈ 𝒪[[z]]` with `Ξ(0) = 0`, and numbers `λ_{ej} ∈ 𝒪` such that
`θ(ϖz) = W·exp(c_ϖΞ)` and `Ξ ≡ Σ_{e∈I_p°} Σ_{j≥0} λ_{ej}·(z^{p^e}·z)^{p^j} (mod π_p)`. If `p` is inert, one can take
all `λ_{ej}` equal to one unit `λ`; if `p = d`, one can take `λ_{00} = λ/2`, `λ_{0j} = λ` for `j ≥ 1` and `λ_{ej} = 2λ`
for `e ≥ 1`, with `λ ∈ 𝒪`.
(c) If `p` is inert and `ϖ ≠ 0`, the coefficient of `z^{p+1}` in `Ξ₁` is a unit.

*Needs:* 2.1, 2.2; ThetaFunctionsAndUnitsOfCMLattices §4.3 (for a CM lattice, `d` a prime `≡ 7 (mod 8)` and any prime `p`: there is `ϖ` of
valuation `ρ_p` with `T(ϖz) = ϖY`, `Y` integral, `Y − Y^{q_p} ≡ z` and `Y ≡ Σ_j z^{q_p^j} (mod π_p)`; a series of
`𝒪[[y]]` is integral after `z ↦ ϖz` when `v(ϖ) ≥ ρ_p`; for `m ≥ 1`, the part of a series `f` in the degrees
`≡ r (mod m)` is `(1/m)·Σ_η η^{−r}·f(ηz)`, the sum over the `m`-th roots of unity `η` of `ℂ_p`); ShortGRH background
(for a series `T = z + O(z²)` over `ℂ_p`, `m` prime to `p` and `G` with `G(0) = 0`: if `exp(G)^m ∈ 𝒪[[T]]`, then
`exp(G) ∈ 𝒪[[T]]`; [ShortProof] `Lib/General/Algebra/SeriesBounds.lean`
(`New.IsSeriesGenerator.expSubst_mem_of_pow_mem`)).

[ShortProof], `New/Derivatives/FormalGroup/Exponent` (`New.CMLattice.exists_rescale_theta_eq_mul_expSubst`,
`New.CMLattice.norm_coeff_exponentSeries_eq_one`, `New.CMLattice.exists_eq_exponentSeries_dvd_sub_tsum_of_inert`,
`New.CMLattice.exists_exponentSeries_tsum_of_ramified`, `New.CMLattice.exists_exponent_tsum`)

### 2.4 Couplings and the normal form

*Origin:* particular to this proof: the normal form `F(ϖz) = W·exp(c_ϖ·Σ λ_{ej}Γ_e^{p^j})` of a series in variables
indexed by places, with its stability under integral scaling and substitution, and the integrality criterion that the
count of Layer 3 applies.

*Method of the formal proof:* `Γ_e` is homogeneous of degree `p^e + 1`, so the coupling series converges and scaling by
`α` multiplies `λ_{ej}` by `α^{(p^e+1)p^j}`; a change of `ϖ` within its absolute value is such a scaling by a unit. In
the integrality criterion, the terms with `e > log_p B` have order above `B`, and `exp(aG)` is integral in degrees `≤ B`
when the coefficients of `aG` there have valuation at least `1/(p − 1)`. Modulo `p`, `p^j`-th powers with `j ≥ 1` and
`p^e`-th powers with `e ≥ 1` have derivatives divisible by `p`.

Let `p` be a prime, `Φ` and `c` finite sets, `z_{(τ,i)}` (`τ ∈ Φ`, `i ∈ c`) variables, and `pr : ℕ × Φ → Φ`,
`(e, τ) ↦ pr_e(τ)` a partner rule. The *couplings* are `Γ_e := Σ_{(τ,i)} z_{(τ,i)}^{p^e}·z_{(pr_e τ, i)}`. For
`S ⊂ ℕ` and `λ : ℕ × ℕ → 𝒪`, the *coupling series* is `Ξ_λ := Σ_{e∈S} Σ_{j≥0} λ_{ej}Γ_e^{p^j}` (it converges, and
`Ξ_λ(0) = 0`). A series `F` over `ℂ_p` *has the normal form* `(S, pr, ϖ, λ)` if `F(ϖz) = W·exp(c_ϖΞ_λ)` with `W`
integral and `c_ϖ := ϖ^{p+1}/p`. Prove:
(a) *Scaling.* If `F` has the normal form `(S, pr, ϖ, λ)` and `α ∈ 𝒪`, then `F(αz)` has the normal form with
`λ_{ej}` replaced by `α^{(p^e+1)p^j}λ_{ej}`. If `ϖ ≠ 0` and `|ϖ′| = |ϖ|`, then `F` has the normal form
`(S, pr, ϖ′, λ′)` for some `λ′`.
(b) *Substitution.* If `F` has the normal form and the `Z_x` are integral series without constant term, then
`F(ϖZ) = W′·exp(c_ϖΞ_λ(Z))` with `W′` integral.
(c) *Integrality.* Let `π ∈ 𝒪` with `v(c_ϖπ) ≥ 1/(p − 1)`, let the `Z_x` be integral without constant term, and let `π`
divide `Γ_e(Z)` for every `e ∈ S` with `e ≤ log_p B`. Then the coefficients of `F(ϖZ)` of total degree `≤ B` are
integral.
(d) *The exponent modulo `π`.* If `F(ϖz) = W·exp(c_ϖΞ)` with `W`, `Ξ` integral, `Ξ(0) = 0`, `Ξ ≡ Ξ_λ (mod π)` and
`v(c_ϖπ) ≥ 1/(p − 1)`, then `F` has the normal form `(S, pr, ϖ, λ)`.
(e) *Derivatives.* If `0 ∉ S`, then `∂Ξ_λ/∂z_y ≡ Σ_{e∈S} λ_{e0}·Σ_{x : (pr_e x₁, x₂) = y} z_x^{p^e} (mod p)`; modulo the
maximal ideal of `𝒪`, `∂Ξ_λ/∂z_y` has only the monomials `z_x^{p^e}` with `e ∈ S` and `y = (pr_e x₁, x₂)`, and the
coefficient of `z_x^{p^e}` in `∂Ξ_λ/∂z_{(pr_e x₁, x₂)}` is `λ_{e0}`.

*Needs:* Mathlib (`MvPowerSeries`, substitution and its continuity); ShortGRH background (the exponential `exp(G)` of
a power series `G` without constant term in any number of variables over `ℂ_p`, with `exp(G + G′) = exp(G)·exp(G′)`;
[ShortProof] `Lib/General/Algebra/IntegralPowerSeries.lean` (`New.expSubst`, `New.expSubst_add`));
TaylorBoundsAndDepthsOnHeightTwoFormalGroups §4.1 (c) (for series in finitely many variables, at radius `0`, read up
to each exponent of total degree at most `l`: for `l ≥ 0`, if `G(0) = 0` and the coefficients of `G` of total degree
at most `l` have valuation at least `1/(p − 1)`, then the coefficients of `exp(G)` of total degree at most `l` are
integral).

[ShortProof], `New/Derivatives/Divisibility/NormalForm` (`New.coupling`, `New.couplingSum`, `New.HasNormalForm`,
`New.HasNormalForm.rescale`, `New.HasNormalForm.exists_of_norm_eq`, `New.HasNormalForm.exists_subst_eq_mul_expSubst`,
`New.HasNormalForm.norm_coeff_subst_le_one`, `New.HasNormalForm.of_dvd_sub`, `New.dvd_pderiv_couplingSum_sub`,
`New.residue_coeff_pderiv_couplingSum`, `New.exists_eq_single_of_residue_coeff_pderiv_ne_zero`)

### 2.5 Resolutions of the identity and products of copies of `θ`

*Origin:* definitions and conventions (a resolution of the identity is a Parseval frame), with elementary facts.

*Method of the formal proof:* the identities are expansions of sums; an element integral above `p` is written with a
denominator split into a power of `p` and a part prime to `p`; scaling the variables scales the forms; partial
derivatives of a series `G(y(μz))` are sums of `∂G·y′(μ_iz)·μ_i`, and `y′` lies in `𝒪[[y]]`.

Let `E` be a CM field with a CM type and `n` a finite set. For `u ∈ E^n` the linear form `u†z := Σ_{(τ,c)} conj(τ(u_c))·z_{τ,c}`
in variables `z_{τ,c}` (`τ` an infinite place, `c ∈ n`). A finite family `u_j ∈ E^n` with multiplicities `m_j ∈ ℕ` is a
*resolution of the identity* if `z = Σ_j m_j(u_j†z)·u_j` for all `z ∈ ℂ^{Φ×n}` (the vector `u_j` read through the CM
type), that is, if the frame operator (Tau Ceti `TauCeti.frameOperator`) of the family in which each `u_j` is taken
`m_j` times is the identity. Facts:
(a) *Parseval.* For a resolution, `Σ_j m_j·conj(u_j†z′)·(u_j†z) = Σ_x conj(z′_x)z_x`; and if the `ν_j ∈ 𝒪` are the
images of `τ(u_{j,c})` for a fixed `x = (τ, c)`, then `Σ_j m_jν_j·(u_j†z) = z_x` with the forms read in `ℂ_p`.
(b) An element `y ∈ E` integral above `p` is `α/N` with `α ∈ 𝒪_E` and `N ∈ ℕ` prime to `p`; it is integral under every
embedding `E → ℂ_p`, and so are the complex conjugates of its complex embeddings read through `ι_p`.
(c) For a CM lattice `C` and forms `μ_j`: `θ^m(μ(az)) = θ^m((aμ)z)`; `G ∈ 𝒪[[y(μz)]]` gives
`G(az) ∈ 𝒪[[y(aμz)]]`; and if the `μ_j` have integral coefficients, `𝒪[[y(μz)]]` is stable under the partial
derivatives.

*Needs:* 2.1; ThetaFunctionsAndUnitsOfCMLattices §3.2 (for a CM lattice, `d` a prime `≡ 7 (mod 8)`: the ring `𝒪[[y]]` is stable under
`d/dz`, so `y′ ∈ 𝒪[[y]]`); Tau Ceti `TauCeti.frameOperator`.

[ShortProof], `New/Derivatives/FormalGroup/Resolution` (`New.dagger`, `New.IsResolution`,
`New.IsResolution.sum_conj_mul`, `New.IsIntegralAbove`, `New.IsIntegralAbove.exists_mul_eq`,
`New.IsIntegralAbove.norm_le_one`, `New.daggerForms`, `New.IsResolution.sum_smul_linearSeries`,
`New.CMLattice.rescale_thetaProd`, `New.CMLattice.rescale_mem_multiSeriesRing`, `New.CMLattice.pderiv_mem_multiSeriesRing`)

### 2.6 Partners, and the normal form of products of copies of `θ`

*Origin:* particular to this proof: at a prime that does not split in `K`, the product `∏ θ(u_j†z)^{m_j}` along a
resolution of the identity by vectors over `E` integral above `p`, times any integral series in the `y(u_j†z)`, has the
normal form of 2.4 for the exponents `I_p°` and the partners `−p^eτ`, with one `ϖ` and one `λ` for all resolutions.

*Method of the formal proof:* for `e ∈ I_p°` the maps `a ↦ τ(a)^{p^e}` and `a ↦ conj(τ′(a))`, `τ′ = −p^eτ`, agree modulo
`π_p` on the generators `ζ` and `β_K` of `𝒪_E` (1.1, 1.2 (d)); with the resolution identity of 2.5 (a) this gives
`Σ_j m_j(u_j†z)^{p^e}(u_j†z) ≡ Γ_e (mod π_p)`. The factors `θ(ϖ·u_j†z) = W(u_j†z)·exp(c_ϖΞ(u_j†z))` of 2.3 multiply;
modulo `π_p` the `p^j`-th powers are additive, so `Σ_j m_jΞ(u_j†z) ≡ Ξ_λ (mod π_p)`, and 2.4 (d) applies because
`v(c_ϖπ_p) = 1/(p − 1)`.

Let `p` be a prime that does not split in `K`, `E = K(ζ)` of some level, and for `e ∈ I_p°` let `−p^eτ` be the partner
of `τ ∈ Φ`.
(a) `v(c_ϖπ_p) = 1/(p − 1)` when `v(ϖ) = ρ_p`.
(b) For `e ∈ I_p°`, `τ ∈ Φ` and `a ∈ 𝒪_E`: `τ(a)^{p^e} ≡ conj((−p^eτ)(a)) (mod π_p)` in `𝒪`.
(c) If the vectors `u_j ∈ E^n`, integral above `p` and taken `m_j` times, form a resolution of the identity, then for
`e ∈ I_p°`, `Σ_j m_j·(u_j†z)^{p^e}·(u_j†z) ≡ Γ_e (mod π_p)`, where `Γ_e` is the coupling of 2.4 for the variables
`z_{(τ,c)}`, `(τ, c) ∈ Φ × n`, and the partner rule `(e, τ) ↦ −p^eτ`.
(d) Let `C` be a CM lattice. There are `ϖ ∈ ℂ_p` with `v(ϖ) = ρ_p` and `λ_{ej} ∈ 𝒪`, with `λ_{e0}` a unit for odd `e`
if `p` is inert, such that for every resolution `(u_j, m_j)` of `E^n` by vectors integral above `p` and every
`H ∈ 𝒪[[y(u†z)]]`, the series `θ^m(u†z)·H = ∏_j θ(u_j†z)^{m_j}·H` has the normal form `(I_p°, −p^e·, ϖ, λ)`.
The formal proof proves the case of the CM curve `𝓔` of 4.2; its argument uses only 2.3 for `C`.

*Needs:* 1.1, 1.2, 2.3, 2.4, 2.5.

[ShortProof], `New/Derivatives/FormalGroup/ThetaProducts` (`New.Parameters.partner`,
`New.Parameters.norm_pow_succ_div_mul_piPrimeInt`, `New.Parameters.norm_pow_sub_conj_partner_le`,
`New.Parameters.piPrimeInt_dvd_sum_linearSeries_sub_coupling`, `New.dvd_sum_subst_sub_couplingSum`,
`New.CMLattice.rescale_thetaProd_eq_mul_expSubst`, `New.Parameters.exists_hasNormalForm`)

## Layer 3: Divisibility of jets that counts primes

A jet of a series in normal form along a product of minors is bounded below by changing the directions of the minors
so that, at each place and its partner, the pairings that matter become divisible by `π_p` (3.2): then the substituted
series is integral in the degree of the jet by 2.4 (c), Legendre's bound gives `1/(p − 1)` per box, the scale `ϖ`
costs `ρ_p` per box, and the determinants of the changes of directions cost the deduction. What remains, `γ_p` per box
less the deduction, is the predicted divisibility `D_p(κ)` (3.3). 3.4 passes from products of minors to the entries of
Schur matrices.

### 3.1 Products of minors, charges and the predicted divisibility

*Origin:* definitions and conventions.

*Method of the formal proof:* definitions; the predicted divisibility is the sum over `e ∈ I_p` of the per-place gains
less the deduction terms, rearranged.

*Diagrams and fillings.* Let `Φ` be a finite set (places), `n′` a finite set of rows with `N := |n′|`, and `n` a finite
set. A *diagram* `κ` gives at each `τ ∈ Φ` the number `κ_τ(h)` of columns of height `h`; only the heights `h < N` count.
A *filling* `i′` puts a row of `n′` into each box of these columns. For integral matrices `y_τ` with rows indexed by `n`
(columns `k = 0, 1, …`), the *product of minors* `P_y` is the polynomial in the entries `z_{τ,r,a}` (`r ∈ n′`, `a ∈ n`)
of matrices `z_τ` given by the product, over the places `τ` and the columns of height `h < N`, of the minor of `z_τy_τ`
on the `h` rows that `i′` puts into the column and on the first `h` columns of `y_τ`.

*Counts.* Among the heights below `N`: `a_τ` is the number of columns of height `1` at `τ`, `a′_τ` the number of the
other columns, `l_τ` the number of boxes in these other columns, and `B := Σ_τ Σ_{h<N} h·κ_τ(h)` the number of boxes.

*The deduction.* For a set `ev ⊂ Φ` of marked places, places `σ, σ′` and `e ≥ 0`, with `t_σ := a_σ` if `σ ∉ ev` and
`t_σ := 0` if `σ ∈ ev`:
`ded_ev(σ, σ′, e) := min(t_σ/p^e, a′_{σ′} + t_{σ′}) + a′_σ/p^e + min(l_σ/p^e, l_{σ′})`.
A pair of heights `h` at `σ` and `h′` at `σ′` is *exempt* if `h = 1` and (`σ ∈ ev`, or `h′ = 1` and `σ′ ∈ ev`).

*The predicted divisibility.* For a prime `p` that does not split in `K`, the places `Φ` of `E` and the partners
`τ_e := −p^eτ`, define (the series converges)

    D_p(κ) := v(π_p)·Σ_{e∈I_p} Σ_τ ((a_τ/p^e − a_{τ_e} − a′_{τ_e})₊ + (l_τ/p^e − l_{τ_e})₊ − a′_τ/p^e)
              − [p = d]·½·Σ_τ (min(a_τ, a_{−τ} + a′_{−τ}) + a′_τ + min(l_τ, l_{−τ})).

`D_p(κ)` equals `γ_p·B − v(π_p)·Σ_{e∈I_p°} Σ_τ ded_∅(τ, τ_e, e)` (the term `e = 0` occurs for `p = d`
only). Removing the columns of height `1` at the places of `ev` (the diagram `κ^{ev}`) has the same effect on the
deduction terms as marking these places.

*Charges.* Exponents `w(τ, h, r) ∈ ℕ` (place, height, row) are *charges for `ev`* at the exponent `e` if, for every `τ`,
`h` and row `r`, `τ ∈ ev` or (`h = 1` and `τ_e ∈ ev`) implies `w(τ, 1, r) ≠ 0` or `w(τ_e, h, r) ≠ 0`. The total charge
`W(i′)` of a filling is the sum of `w(τ, h, r)` over the boxes, `r` the row in the box.

**Checks.** Let `p` be inert and let `κ` have one column, of height `1`, at one place `τ`: `a_τ = 1`, every other count
is `0`, `B = 1`. Then `D_p(κ) = Σ_{e odd} (p^{−e} − a_{−p^eτ})₊`. If no partner `−p^eτ` (`e` odd) is `τ`, this is
`Σ_{e odd} p^{−e} = γ_p`. If `p ≡ −1 (mod q₁)`, every partner `−p^eτ` with `e` odd is `τ` itself, each term is
`(p^{−e} − 1)₊ = 0`, and `D_p(κ) = 0`. With the partner `p^eτ` in place of `−p^eτ` the second case would give `γ_p`: the
sign in the partner is part of the statement.

*Needs:* 2.1.

[ShortProof], `New/Derivatives/Divisibility/Count` (`New.minorProd`, `New.heightOneColumns`, `New.lowColumnCount`,
`New.lowBoxCount`, `New.eraseHeightOne`, `New.predictedDivisibility`, `New.IsChargeExponent`, `New.fillingCharge`,
`New.deductionTerm_eraseHeightOne`, `New.summable_deductionAt`, `New.mul_tsum_deductionAt`,
`New.mul_sum_deductionTerm_le`), `New/Derivatives/Divisibility/NullFrames`
(`New.deductionTerm`, `New.IsExemptPair`)

### 3.2 The change of directions

*Origin:* particular to this proof: at each place and height the given directions are replaced by integral
combinations of them, so that every pairing `Σ_a β_a^{p^e}β′_a` between a new direction at a place and one at its
partner is divisible by `π` unless the pair of heights is exempt; the total valuation of the determinants of these
changes is at most `v(π)` times the deduction.

*Method of the formal proof:* each congruence asked of the rows of a matrix over `𝒪` is met by one integral row
operation: take the row on which the linear form has least valuation, multiply it by the modulus, and clear the other
rows with it. The determinant of the step divides the modulus, so the moduli multiply. For a place `σ`, its partner `σ′` and `e`, a choice of congruences (on all entries of the
rows at `σ` modulo a `p^e`-th root of `π`, or on their pairing with the first direction at `σ′`, and the same at `σ′`
modulo `π`) covers every pair of heights that is not exempt, at the cost `ded_ev(σ, σ′, e)`; `p^e`-th powers are
additive modulo `p`, and `𝒪` contains `p^e`-th roots.

Let `π ∈ 𝒪` divide `p`, `pr` a partner rule on a finite set `Φ`, `S ⊂ ℕ` finite, `N ≥ 0`, `κ` a diagram, `ev ⊂ Φ`,
and `y_τ` integral matrices with rows indexed by `n` (columns `k ≥ 0`, the given directions). Then there are matrices
`g_{τ,h} ∈ M_h(𝒪)`, one for each place `τ` and height `h`, such that the new directions
`β^{τ,h}_k := Σ_{k′<h} (g_{τ,h})_{kk′}·y_{τ,·,k′}` (`k < h`) satisfy:
(a) for `e ∈ S`, `τ ∈ Φ`, heights `h, h′` and `k < h`, `k′ < h′`, unless the pair of heights `h` at `τ` and `h′` at
`pr_e τ` is exempt, `π` divides `Σ_a (β^{τ,h}_{k,a})^{p^e}·β^{pr_eτ,h′}_{k′,a}`;
(b) `Σ_τ Σ_{h<N} κ_τ(h)·v(det g_{τ,h}) ≤ v(π)·Σ_{e∈S} Σ_τ ded_ev(τ, pr_e τ, e)`.

*Needs:* 3.1.

[ShortProof], `New/Derivatives/Divisibility/NullFrames` (`New.exists_det_dvd_prod_and_dvd_mulVec`,
`New.dvd_sum_pow_mul_of_root_dvd`, `New.exists_congruenceChoice_cost_eq_and_covers`,
`New.norm_rpow_sum_cost_eq_prod_congruenceModulus`, `New.newDirection`, `New.exists_newDirection_dvd`)

### 3.3 The count

*Origin:* particular to this proof: a lower bound for the valuations of the jets of a series in normal form along
products of minors, by the closed formula `D_p(κ)` in the numbers of columns and boxes at the places and their
partners, with a loss `f·N³·(1 + log_p B)`; the version with marked places and charges.

*Method of the formal proof:* substitute `z_{τ,r,a} = ϖ·Σ_{(h,k)} p^{w(τ,h,r)}·β^{τ,h}_{k,a}·s_{τ,h,k,r}` in new
variables `s`, with the directions of 3.2 for `π = π_p` and `S = {e ∈ I_p° : e ≤ log_p B}`. By the chain rule the jet of
`F` along `P_y` is, up to the factors `ϖ` per box, `p^{w}` per box and `det g_{τ,h}` per column, the jet of the substituted
series along a product of determinants in `s`, a homogeneous polynomial of degree `B` with integral coefficients. The
couplings of the substitution are divisible by `π_p` (the exempt pairs by the charges), so by 2.4 (c), with
`v(c_ϖπ_p) = 1/(p − 1)` (2.6 (a)), the substituted series is integral in degree `B`; Legendre's bound gives
`B/(p − 1) − |variables|·(1 + log_p B)` for its jet, and there are at most `f·N³` variables `s`. The count is the case
`ev = ∅`, `w = 0`.

Let `p` be a prime that does not split in `K`, `E = K(ζ)` of some level with places `Φ` and `f = |Φ|`, `n`, `n′`
finite sets, `N = |n′|`, and `F` a power series over `ℂ_p` in the variables `z_{τ,r,a}` (`τ ∈ Φ`, `r ∈ n′`, `a ∈ n`)
with the normal form `(I_p°, −p^e·, ϖ, λ)` of 2.4 (couplings over `c = n′ × n`) for some `ϖ` with `v(ϖ) = ρ_p` and
some `λ`. Let `κ` be a diagram, `i′` a filling, `y_τ` integral matrices, and `B` the number of boxes.
(a) *The count.* `v(jet_{P_y}(F)) ≥ D_p(κ) − f·N³·(1 + log_p max(B, 1))`.
(b) *With charges.* Let `ev ⊂ Φ` and let `w` be charges for `ev` at every `e ∈ I_p°`, the condition being asked only
when `κ_τ(1) ≠ 0` and `κ_{τ_e}(h) ≠ 0`. Then
`v(jet_{P_y}(F)) + W(i′) ≥ D_p(κ^{ev}) + γ_p·(B − B^{ev}) − f·N³·(1 + log_p max(B, 1))`, where `B^{ev}` is the number
of boxes of `κ^{ev}`.
(c) *Before the summation.* If `w` are charges for `ev` at every `e ∈ I_p°`, with the condition asked for all
heights (not only those that occur in `κ`), then
`v(jet_{P_y}(F)) + W(i′) ≥ γ_p·B − v(π_p)·Σ_{e∈I_p°, e≤⌊log_p B⌋} Σ_τ ded_ev(τ, τ_e, e) − f·N³·(1 + ⌊log_p B⌋)`
(`⌊log_p 0⌋ := 0`).
The formal proof states (a)–(c) for its chosen fillings of the diagram, called the chosen standard fillings here and
below: an unspecified finite set of fillings, not necessarily the semistandard ones, whose products of minors are a
basis of the module spanned by all such products over every commutative ring; this basis of products of minors
differs from the semistandard basis by an invertible integer matrix. The argument uses only the rows that the filling
puts into the boxes.

*Needs:* 2.4, 2.6 (a), 3.1, 3.2; TaylorBoundsAndDepthsOnHeightTwoFormalGroups §4.1 (Legendre's bound
`v_p(κ!) ≥ |κ|/(p − 1) − #ι·(⌊log_p max(|κ|, 1)⌋ + 1)`, the sharper form of (e)).

*Relation to the library.* At a prime `p` inert in `K` the numbers `ρ_p = 1/(p² − 1)` and `γ_p = p/(p² − 1)` of 2.1
are `ρ_LT(p)` and `γ_LT(p)` of TaylorBoundsAndDepthsOnHeightTwoFormalGroups §4.1, and §§4.7 and 4.8 of that roadmap
bound jets along products of minors at the rate `γ_LT(p)` for another class of series: a bounded series times the
exponential of a biextension cocycle of a formal group of height two, in variables indexed by letters in `ℤ/n′` with
pairs at odd distances, for `p ≥ 3`. The count is for the series in the normal form of 2.4, in variables indexed by
the places `Φ` with the partners `−p^e·τ`, with the loss `f·N³·(1 + log_p B)`, and it covers the ramified prime
`p = d`, which those sections do not treat. Neither statement is deduced from the other here, and §§4.7, 4.8 are not
suppliers.

[ShortProof], `New/Derivatives/Divisibility/Count` (`New.norm_prod_factorial_le`, `New.norm_jet_le_of_isHomogeneous`,
`New.norm_jet_columnDetProd_subst`, `New.dvd_subst_coupling_directionSubst_of_charges`,
`New.Parameters.norm_jet_minorProd_le_of_isChargeExponent`, `New.Parameters.norm_jet_minorProd_le_of_charges`,
`New.Parameters.norm_jet_minorProd_le_of_hasNormalForm`)

### 3.4 From entries of Schur matrices to products of minors

*Origin:* particular to this proof: an entry of the matrix of jets along a Schur matrix is bounded by a jet along one
product of minors with integral directions.

*Method of the formal proof:* the product of minors `P_y` is the combination of the entries of row `i′` of the Schur
matrix with coefficients the values at `y` of the standard products of minors times the powers `Det_κ` of the
determinants; these
polynomials stay linearly independent over the residue field of `𝒪`, which is algebraically closed, so some integral `y`
makes the combination of the jets as large as the largest of them (an ultrametric choice).

Let `n`, `n′` be finite sets with `|n| ≤ |n′|`, and `κ` a diagram with no column of height strictly between `|n|` and
`|n′|`. For the family of matrices `z_τ` of size `n′ × n`, let `S_κ(z)` be the Schur matrix of `κ`, indexed by the
chosen standard fillings `i′` (rows `n′`) and `i` (rows `n`), and for a power series `F` over `ℂ_p` let `J_κ(F)_{i′,i}`
be the jet of `F` along the entry `(i′, i)` of `S_κ(z)`.
(a) `P_y = Σ_i b_i(y)·Det_κ(y)·S_κ(z)_{i′,i}`, where `b_i` is the product of minors of the filling `i`, and `Det_κ(y)`
is the product over `τ` of the determinants of the first `|n|` columns of `y_τ` to the power `κ_τ(|n|)` if
`|n| < |n′|`, and `1` if `|n| = |n′|`.
(b) For every `F` and all `i′`, `i` there are integral matrices `y_τ` with `v(J_κ(F)_{i′,i}) ≥ v(jet_{P_y}(F))`.

*Needs:* 3.1; IntegralRepresentationsOfGeneralLinearGroups §§1.1, 1.2, 1.3 (the Schur matrix `S_κ(z)` of a family of
matrices `z_τ` in the bases of standard fillings of the dual Weyl modules of `∏_τ GL`: the expansion
`Σ_i S_κ(z)_{i′,i}·b_i(y)·Det_κ(y) = b′_{i′}(zy)` of a standard product of minors of `zy`; and, by its §1.2 (d), (f),
the products of minors of the chosen standard fillings, or of the semistandard ones (the standard bideterminants), times
powers of the determinants are a basis of the semi-invariants of their weight over every commutative ring, here over the
residue field of `𝒪`).

[ShortProof], `New/Derivatives/Divisibility/Count` (`New.exists_norm_le_norm_sum_mul_eval`, `New.minorProd_eq_sum`,
`New.exists_norm_schurJet_le_norm_jet_minorProd`)

## Layer 4: The integral vacuum

The vectors of the Weil representation whose jets the lifts use are integral combinations of translates of the
*integral vacuum*, a fixed nonzero multiple of the vacuum with integral values and bounded conjugates. This layer
writes such vectors, through Fourier inversion, as translates of a theta function that is a product of copies of `θ`
along a tight frame of `E` (4.3–4.5, 4.9), deduces the integrality of their jets at every prime (4.10) and, at a prime
that does not split in `K`, the normal form of their Taylor series and the divisibility of Layer 3 (4.11). It also fixes
the scale `𝔱_E` of the Taylor series (4.2), bounds the values of the integral vacuum (4.6), and gives the action of the
automorphisms of `ℂ` over `K` on the jets of translates (4.7).

### 4.1 The Weil model, theta functions of vectors, and tight frames

*Origin:* definitions and conventions.

*Method of the formal proof:* definitions; the model is built in `src/Lib` from the Heisenberg group, the theta
function of a vector is its theta value at a real translate times a Gaussian, and the jet series is defined
coefficient by coefficient through the Fock vectors of monomials.

Let `E` be a CM field with a CM type and Weil data `(ȷ, α, υ)`, `Ô` the integral finite adeles, `𝔞₀ := E ∩ αÔ`, and
`n` a finite set. The *finite image* of `γ ∈ E^n` is `α^{−1}γ ∈ 𝔸_{E,f}^n`; `γ ∈ 𝔞₀^n` exactly when it is integral.
For `x ∈ 𝔸_{E,f}^n`, `finVec(x)` is the adelic vector with finite part `αx` and archimedean part `0`.

*The Weil model.* For a hermitian space `V` over `E` of rank `n` with signs at the infinite places and an adelic
point, `𝒮(V)` is the space of the adelic Weil representation of `V` built from the Weil data (the model of
WeilRepresentationsOnBanachSpacesOfData cited on the *Needs:* line), with the vacuum `vac_V` (the
Gaussian at the infinite places times the twisted indicator of the standard lattice), the Heisenberg translations
`ϱ(y)`, the operators `ϱ_f(x) := semi(x)·ϱ(finVec(x))` of finite adelic vectors, with `semi(x)` the *semicharacter*
of `x` (WeilRepresentationsOnBanachSpacesOfData §3.1), the Weil operators
`ω(g)`, the theta functional `θ_V`, and the inner product `⟨f, f′⟩` (the mean of `conj(f)f′` over `𝔸_E^n/E^n`). The
*value* of `f ∈ 𝒮(V)` at an adelic vector `y` is `f(y) := θ_V(ϱ(y)f)`. `V` is *standard* if all its signs are `+1` and its
point is the identity: `V = E^n` with the form `Σ_i x_iȳ_i`; `Hom(E^n, E^{n′})` is standard with the form of the
coordinates. The *finite part* `𝒮_f(V)` is the span of the `ϱ_f(x)vac_V`, `x ∈ 𝔸_{E,f}^n`. Here `𝒮(V)` denotes this
model, a Banach space of integrable functions reproduced by the vacuum, and not the space of Schwartz–Bruhat functions
that the letter usually denotes.

*Theta functions.* A vector `z ∈ ℂ^{Φ×n}` is read as the adelic vector with finite part `0` and archimedean part
`(2π·Im τ(ȷ))^{−1/2}·z_{τ,i}` at `(τ, i)` (*Fock coordinates*; for `E = K(ζ)` with the Weil data of 1.4 this is
`z_{τ,i}/A_K`, `A_K = √(2π/√d)`). For `f ∈ 𝒮(V)`, `Θ_f(z) := θ_V(ϱ(z)f)·exp(|z|²/2)`; it is an entire function when all
signs of `V` are `+1` and `f ∈ 𝒮_f(V)`. For `f ∈ 𝒮(V)` and `c ∈ ℂ`, the *jet series* `J_c(f)` is the series in the
variables `z_{τ,i}` whose coefficient of `z^k` is `c^{|k|}/k!·θ_V(v_{z^k} ⊗ f)`, where `v_Q ⊗ f` integrates the real
Heisenberg action on `f` against the Fock vector of the polynomial `Q`; when all signs are `+1` and `f ∈ 𝒮_f(V)`, it
is the Taylor series at `0` of `z ↦ Θ_f(cz)`, as 4.4 (b) states on every line through `0`. The *real image* of
`γ ∈ E^n` is `u ∈ ℂ^{Φ×n}`, `u_{τ,i} := (2π·Im τ(ȷ))^{1/2}·τ(γ_i)`. A function `G` on `ℂ^{Φ×n}` is a *theta function
for* a subgroup `Y ⊂ E^n` if it is entire and fixed by the *signed translations* by the `γ ∈ Y`: for every `γ ∈ Y`
with real image `u` and every `z`, `semi(α^{−1}γ)·exp(−(Σ_x conj(u_x)z_x + Σ_x |u_x|²/2))·G(z + u) = G(z)`.

*Tight frames.* A finite family `w_i ∈ 𝔞₀` with multiplicities `m_i ∈ ℕ` is a *tight frame of length `M`* if
`Σ_i m_i·σ(w_i)·conj(τ(w_i)) = M·δ_{στ}` for all infinite places `σ, τ`, that is, the frame operator of the vectors
`(τ(w_i))_τ`, each taken `m_i` times, is `M` times the identity. Taking each vector `k` times as often gives a tight
frame of length `kM`; the union of two tight frames is one of the sum of the lengths.

**In standard terms.** In the literature the adelic Weil representation of `V` (of its Heisenberg group and, through a
splitting character, of its unitary group) is realised on the Schwartz–Bruhat functions on the adelic points `𝒳(𝔸)` of
a rational Lagrangian subspace, the Schrödinger model, with the theta distribution `ϑ_𝒳`, the sum over the rational
points of `𝒳`, as invariant functional. By WeilRepresentationsOnBanachSpacesOfData §10.2 (a), (c), for a rational
Lagrangian decomposition `𝒳 ⊕ 𝒴`, the Haar measure on `𝒳(𝔸)` for which the quotient of `𝒳(𝔸)` by the image of the
rational points of `𝒳` has measure one, and a vacuum vector `φ_vac` of the Schrödinger model, of norm one for this
measure, there is an injective linear map `ℐ_𝒳` from that Schwartz–Bruhat space into `𝒮(V)`, with dense image, which
carries the operators `ϱ_𝒳` of the Schrödinger representation to the operators `ϱ` and `φ_vac` to `vac_V`, and whose
image contains the finite part; by its §10.7 (c), `ω` is on that image the global Weil representation of the unitary
group attached to the splitting character `υ⁻¹`; and by its §10.6 (b), (c) there is a constant `𝔠_𝒳`, which that
section does not determine, with `θ_V(ϱ(y)ℐ_𝒳φ) = 𝔠_𝒳·ϑ_𝒳(ϱ_𝒳(y)φ)` for every adelic vector `y`. For this measure
`𝔠_𝒳` has complex absolute value `1`; for `c` times this measure, `c > 0`, the map `ℐ_𝒳` is multiplied by `c^{1/2}`
and the absolute value of `𝔠_𝒳` is `c^{1/2}` (§10.6 of that roadmap). So, for all signs `+1` and `f = ℐ_𝒳φ` in the
finite part, `Θ_f(z) = 𝔠_𝒳·exp(|z|²/2)·ϑ_𝒳(ϱ_𝒳(z)φ)`, `z` being read as an adelic vector as above: the constant `𝔠_𝒳`
times the classical theta function of the Schwartz–Bruhat function `φ` at the real Heisenberg point of Fock
coordinates `z`, times the factor `exp(|z|²/2)` that makes it entire; and `J_c(f)` is the Taylor series at `0` of
`z ↦ Θ_f(cz)` (4.4 (b)). The statements of Layers 4 and 5 on jets are statements about the derivatives at `0` of these
functions, the constant `𝔠_𝒳` and the exponential factor included. A complex number of absolute value `1` need not be
a unit at `ι_p`, so they determine the valuations of the derivatives of `exp(|z|²/2)·ϑ_𝒳(ϱ_𝒳(z)φ)` only up to the
valuation of `ι_p(𝔠_𝒳)`. They are stated and proved on the model.

*Needs:* 1.4; WeilRepresentationsOnBanachSpacesOfData §§2.1, 3.1, 3.4, 3.6, 3.7, 4.1, 4.2, 4.3 (the adelic Weil representation of a hermitian space `V` over a CM field with Weil
data `(ȷ, α, υ)`, in the model generated by the vacuum under the adelic Heisenberg group with the cocycle
`ψ(½ȷ·y*Sx)`: the space `𝒮(V)`, the vacuum, the semicharacter `semi` of finite adelic vectors, the Heisenberg
operators `ϱ` and `ϱ_f`, the Fock vectors `v_Q` of polynomials `Q` and the integrated action `v ⊗ f` of a Fock vector
on `f ∈ 𝒮(V)`, the Weil operators `ω(g)` of the
adelic unitary points, and the theta functional `θ_V`, a continuous linear form whose values
`f(y) := θ_V(ϱ(y)f)` determine `f` and satisfy `β(γ′, x)·f(γ′ + x) = f(x)` for the adelic image `γ′` of a rational
vector `γ` and every adelic `x`, with `β(x, y) = ψ(½ȷ·h(y, x))`; the finite part, every vector of which is fixed by the
real vacuum projection `f ↦ ∫ exp(−|y|²/2)·ϱ(y)f dy`; and, when all signs are `+1` and `f` is fixed by the real vacuum
projection, the function `Θ_f` is entire); Tau Ceti `TauCeti.frameOperator`.

*Relation to the library.* The global Weil representation of a unitary pair, on a Schrödinger model with splitting
characters, is stated in ThetaKernelsForUnitaryDualPairs §4.4a. That section does not give the model above, its vacuum
scaled by `α`, or the entire function `Θ_f`, so the *Needs:* line cites WeilRepresentationsOnBanachSpacesOfData for them.

[ShortProof], `New/Derivatives/Vacuum/TightFrames` (`New.IsTightFrame.mul_left`), `New/Derivatives/Vacuum/ShortVectors`
(`New.IsTightFrame.sumElim`, `New.IsTightFrame.join_family`, `New.IsTightFrame.replace_pairs`); the model, `finVec`,
`finiteImage`, `semichar`, `realImage`, `signedShift`, `IsTightFrame`, `IsThetaFunction`, `entireTheta` and
`jetSeries` are definitions in `src/Lib`
(`Lib/Weil/Construction`, `Lib/Weil/MixedModel/RealTheta`, `Lib/General/LinearAlgebra/PolarDecomposition`)

### 4.2 The CM curve and the scale of Taylor series

*Origin:* particular to this proof: the scale `𝔱_E = 𝔣_E·A_K/Ω₀` at which Taylor series of theta functions are taken,
with `|𝔱_E|² = Ω^{−1}` from the Chowla–Selberg formula, and the `p`-adic size of the period factor `𝔣_E`.

*Method of the formal proof:* `|s₀|²` is `rd_E/√d` (1.4 (d)), and the Chowla–Selberg formula gives the area of the
conjugate lattice times `|σ(u_CS)|²`; their quotient, with `A_K²`, is `Ω^{−1}`. At a `p`-adic place, `|ι_p(s₀)|` is the
inverse of the absolute value of `α` at the place of `y ↦ ι_p(τ(ȳ))`, read off the valuation of `P'(ζ)` (1.4); `s₀`
generates the module spanned by the `ι_p(τ(ȳ))`, `y ∈ 𝔞₀^{−1}`.

Fix a nonzero `Ω₀ ∈ ℂ` and a CM lattice `𝓔` with lattice `Ω₀𝒪_K` (the *CM curve*), and a number `u_CS` of the
Chowla–Selberg formula for `𝓔`: `|ι_p(u_CS)| = 1` at every prime, and for every automorphism `σ` of `ℂ` over `K`, the
area of the conjugate lattice `σ(𝓔)` times `|σ(u_CS)|²` is `π·exp(γ − Re L′/L(1, χ_K))·2π/√d`. Put
`A_K := √(2π/√d)`, the *period factor* `𝔣_E := s₀/u_CS`, the *scale* `𝔱_E := 𝔣_E·A_K/Ω₀`, and
`Ω := exp(γ − Re L′/L(1, χ_K))·2π/rd_E` (`γ` Euler's constant).
(a) `|𝔱_E|² = Ω^{−1}`; more generally, if `σ(𝓔)` has area `|Ω′|²√d/2`, then `|σ(𝔣_E)·A_K/Ω′|² = Ω^{−1}`; `𝔱_E ≠ 0`.
(b) At every `p`-adic place and every `τ ∈ Φ`, `|ι_p(𝔣_E)|` is the inverse of the absolute value of `α` at the place of
`E` of the embedding `y ↦ ι_p(τ(ȳ))`; so `ι_p(𝔣_E·conj(τ(y)))` is integral for `y ∈ 𝔞₀`, and `|ι_p(𝔣_E)| = 1` if `p ∤ q₁`.
If `α^{−1}u` is integral above `p` for `u ∈ E^n`, the coefficients of `ι_p(𝔣_E)·u†z` are integral.
(c) For `x, y ∈ 𝔞₀`, `Σ_τ τ(x)·conj(τ(y))` is an integer of `K`, and `Tr_{E/K}(z) ∈ 𝒪_K` when `z·P'(ζ)` is integral.
(d) If two CM lattices have the same `a₁`, they have the same area.

**In standard terms.** The number `u_CS` comes from the Chowla–Selberg formula in the form with a unit
(ThetaFunctionsAndUnitsOfCMLattices §§5.2, 5.5), which refines the class-mean form of
ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5 (a): the mean over the ideal classes of `K` of the
logarithmic periods is `γ + log(2π/√d) − (L′/L)(1, χ_K)`. The classical formula of Chowla and Selberg (1967) writes
that mean through values of the Gamma function at the fractions `a/d`. The passage between the two expressions of the
mean is ThetaFunctionsAndUnitsOfCMLattices §6.6 (b):
`(L′/L)(1, χ_K) = γ + log(2π) − (1/h)·Σ_{a=1}^{d−1}χ_K(a)·log Γ(a/d)`, `h` the class number of `K`. By its §6.6 (c),
the area of each conjugate lattice `σ(𝓔)` times `|σ(u_CS)|²` is `π·d^{−1/2}·∏_{a=1}^{d−1}Γ(a/d)^{χ_K(a)/h}`, so that
`Ω = rd_E^{−1}·∏_{a=1}^{d−1}Γ(a/d)^{χ_K(a)/h}`; the statement with one number `u_CS`, a unit at every prime, is finer
than the classical formula, which evaluates the class mean only. The scale `𝔱_E` and the number `Ω` are defined, and
(a) is stated, through `(L′/L)(1, χ_K)`.

*Needs:* 1.1, 1.4, 2.1, 4.1; ThetaFunctionsAndUnitsOfCMLattices §§5.2, 5.5 (the Chowla–Selberg formula with a
unit, for `d` a prime `≡ 7 (mod 8)`: for a CM lattice `C` there is `u ∈ ℂ` with `|ι_p(u)| = 1` at every prime and every
`ι_p` such that, for every automorphism `σ` of `ℂ` over `K`, the area of the conjugate lattice times `|σ(u)|²` is
`π·exp(γ − Re L′/L(1, χ_K))·2π/√d`; and the conjugate `σ(C)` of a CM lattice, a CM lattice with `a₁(σ(C)) = σ(a₁(C))`;
[ShortProof] `Lib/CM/ChowlaSelberg.lean` (`New.CMLattice.chowla_selberg`), `Lib/CM/ConjugateCurve.lean`
(`New.CMLattice.galConjugate`)); IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (for Weil data on `E`, an embedding `ι_p : ℂ → ℂ_p` and a finite
idele `x`: `|ι_p(χ_f(x))|`, for `χ_f(x) = υ(x)|x|^{−1/2}` as in 1.4, is the product over `τ ∈ Φ` of the absolute values
of `x` at the place of `E` of the embedding `y ↦ ι_p(τ(ȳ))`).

[ShortProof], `New/Derivatives/Vacuum/TightFrames` (`New.Parameters.cmCurve`, `New.Parameters.cmPeriod`,
`New.Parameters.chowlaSelbergUnit`, `New.Parameters.areaScale`, `New.Parameters.periodFactor`,
`New.Parameters.jetScale`, `New.Parameters.sum_mul_conj_mem_quadInt`, `New.Parameters.exists_coe_eq_trace_of_isIntegral`,
`New.Parameters.norm_iota_periodFactor`, `New.Parameters.norm_periodFactor_mul_conj_le_one`,
`New.Parameters.norm_iota_periodFactor_eq_one`), `New/Derivatives/Vacuum/Scale` (`New.Parameters.norm_jetScale_sq`,
`New.Parameters.norm_periodFactor_mul_daggerForms_le_one`, `New.CMLattice.area_eq_of_a₁_eq`),
`New/Derivatives/Vacuum/IntegralVacuum` (`New.Parameters.norm_gal_periodFactor_div_mul_areaScale_sq`,
`New.Parameters.jetScale_ne_zero`)

### 4.3 Tight frames in `𝔞₀`

*Origin:* particular to this proof: tight frames in `𝔞₀` of lengths prime to `q₁`, of every large length with large
multiplicities, and of square length prime to a given prime, with a vector whose linear form `𝔣_E·y†z` has unit
coefficients at a given prime. The statements of this section use the parameters and the field only; the frames of
the data are in 4.3a.

*Method of the formal proof:* the powers of a primitive `q₁`-th root of unity are a tight frame of length `q₁` by
orthogonality of characters. With `e_i := β̄_K^j` times the basis of `E/K` dual to the powers of `ζ` under the trace
(`j` least with `2^j ≥ q₁`), the powers of `ζ^{−1}` and the orbits `ζ^k·g(e_i)` (`g ∈ Gal(E/K)`, `k < q₁`) form a
tight frame; replacing the pairs
`(ζ^{−i}, e_i)` by their sums adds `β_K^j + β̄_K^j` to the length, which makes it prime to `q₁`. Lengths `a·q₁ + b·h` with
`a, b` large come from a Frobenius-coin argument.

(a) For a primitive `q₁`-th root of unity `z ∈ E`, the `z^i`, `0 ≤ i < q₁`, each taken once, are a tight frame of length
`q₁`; each taken `k` times, one of length `kq₁`.
(b) Let `j` be the least integer with `2^j ≥ q₁`, `c_i` (`i < φ(q₁)`) the coefficients of `P(X)/(X − ζ)` (`P` the
cyclotomic polynomial of order `q₁`, 1.1), and `e_i := β̄_K^j·c_i/P'(ζ)`, which is `β̄_K^j` times the basis of `E/K`
dual to `1, ζ, …, ζ^{φ(q₁)−1}` under the trace. There is a tight frame in `𝔞₀`, with multiplicities `1`, of a length
`h` prime to `q₁`, equal to
`q₁(1 + Σ_i Σ_τ |τ(e_i)|²) + β_K^j + β̄_K^j`, that contains `ζ·e_{φ(q₁)−1}`. For every prime `p` and every `ι_p`, one of
`y = 1` and `y = ζ·e_{φ(q₁)−1}` has `|ι_p(𝔣_E·conj(τ(y)))| = 1` for all `τ ∈ Φ`.
(c) If `v` is a tight frame with multiplicities `1` of a length `h` prime to `q₁`, then for every `m ≥ q₁h + R(q₁ + h)`
the powers `ζ^i` and the members of `v` form a tight frame of length `m` with multiplicities all at least `R`.
(d) The frames of the data: 4.3a.
(e) For every prime `p` there are `b′` prime to `p` and a tight frame with multiplicities `1` of length `b′²`.

*Needs:* 1.1, 1.4, 4.1, 4.2.

[ShortProof], `New/Derivatives/Vacuum/TightFrames` (`New.Parameters.isTightFrame_pow`,
`New.Parameters.isTightFrame_zeta_pow`), `New/Derivatives/Vacuum/ShortVectors` (`New.Parameters.isTightFrame_orbit`,
`New.Parameters.dualResolutionFactor`, `New.Parameters.exists_isTightFrame_coprime`, `New.Parameters.HasUnitLinearForm`,
`New.Parameters.exists_hasUnitLinearForm`, `New.Parameters.exists_isTightFrame_of_coprime`),
`New/Derivatives/Vacuum/StandardDataProducts` (`New.Parameters.exists_coprime_isTightFrame_sq`)

### 4.3a Tight frames of the data

*Origin:* particular to this proof: on admissible data, the tight frame of 4.3 (b) has length at most the weight `b`,
and there is a tight frame of length `M` with multiplicities at least `6fb` that contains, for every prime, a vector
whose linear form has unit coefficients there. The sizes of the data used here rest on the constant `C_P`
(OneSidedPrimeSumBoundsAndAdmissibleData §3.1), which contains the constant of the integral vacuum of 4.6 (b), and 4.6
uses 4.3 (a).

*Method of the formal proof:* sizes: the coefficients of the cyclotomic polynomial are at most `2^{q₀}` in absolute
value, `|β_K| ≤ d`, `j ≤ q₀ + 3s + 10`, and `|τ(P′(ζ))| = |δ_E|_v/√d ≥ 1` for data (1.1 (b), and `|δ_E|_v ≥ x^{10} ≥ √d`
by OneSidedPrimeSumBoundsAndAdmissibleData §3.3), so the length `h` of 4.3 (b) is at most `b` by the size relations;
then 4.3 (c) at the length `M`, which is large enough for the multiplicities `6fb` by the sizes
of the data.

For admissible data: the length `h` of 4.3 (b) satisfies `1 ≤ h ≤ b`; and there is a tight frame of length `M` with
multiplicities at least `6fb` containing, for every prime `p` and `ι_p`, a vector `y` with
`|ι_p(𝔣_E·conj(τ(y)))| = 1` for all `τ`.

*Needs:* 1.1, 4.3; OneSidedPrimeSumBoundsAndAdmissibleData §3.2 (the weight `b`, the level `M`), §3.3 (the size
relations of the data, among them the bounds of (c) for `|δ_E|_v`).

[ShortProof], `New/Derivatives/Vacuum/ShortVectors` (`New.Data.le_b_of_eq_dualResolutionFactor`,
`New.Data.exists_short_isTightFrame_coprime`, `New.Data.exists_isTightFrame`)

### 4.4 Jet series along lines

*Origin:* particular to this proof: the Taylor coefficients of the theta function of a vector of the finite part are
theta values of the vector tensored with polynomial Fock vectors, and a vector of the finite part is determined by its
jet series.

*Method of the formal proof:* the integral formula for `Θ_f` (WeilRepresentationsOnBanachSpacesOfData §4.1 (c); it
applies because the real vacuum projection fixes the finite part, 4.1) restricts to a line: `Θ_f(ct·v)` is an
integral of `exp(t·L(w))` against a Gaussian density times `f(w)`, for the conjugate-linear form
`L(w) = c·Σ_p v_p·w̄_p`. Expansion of the exponential under the integral,
dominated by an integrable function of the form `exp(C‖w‖ − |w|²/2)`, gives its Taylor coefficients as the integrals of
`L(w)^k`, which are theta values of
Fock vectors; a vector of the finite part whose theta function vanishes on every line through `0` vanishes, since it is
determined by its values at real vectors.

Let `V` have all signs `+1`, `f ∈ 𝒮_f(V)` and `c ∈ ℂ`.
(a) For `Q` homogeneous of degree `l`, `jet_Q(J_c(f)) = c^l·θ_V(v_Q ⊗ f)`; by the definition of `J_c` (4.1) this
holds for every `V` and every `f ∈ 𝒮(V)`. And `jet_Q(F(az)) = a^l·jet_Q(F)` for every series `F`.
(b) For every `v ∈ ℂ^{Φ×n}`, the Taylor series at `0` of `t ↦ Θ_f(ct·v)` is `J_c(f)` with `z = t·v` substituted.
(c) If `c ≠ 0` and `J_c(f) = 0`, then `f = 0`.
(d) `Θ_f(0) = θ_V(f)`; if `Θ_f(cz) = ∏_i G_i(L_i(z))` for entire functions `G_i` and linear forms `L_i`, then `θ_V(f)` is
`∏_i G_i(0)` and `J_c(f)` is the product of the Taylor series of the `G_i` at the forms `L_i`.

*Needs:* 4.1; WeilRepresentationsOnBanachSpacesOfData §§2.1, 3.4, 4.1, 4.2 (in the model of 4.1, with `y`, `w` real vectors in Fock coordinates and `dw`
Lebesgue measure divided by `π` to the number of coordinates: the Fock vectors `v_Q(w) = Q(ζ(w))·exp(−|w|²/2)` of
polynomials `Q`, where `ζ(w) = w̄` when all signs are `+1`; the integrated action `v ⊗ f = ∫ v(w)·ϱ(w)f dw` of a Fock
vector on `f ∈ 𝒮(V)`, with `θ_V(v ⊗ f) = ∫ v(w)·f(w) dw`; the series with coefficient `c^{|k|}/k!·θ_V(v_{z^k} ⊗ f)` at
`z^k`, whose jet along a polynomial `Q` is `θ_V(v_{Q(c·)} ⊗ f)`; if all signs are `+1` and `f` is fixed by the real
vacuum projection, `Θ_f(y) = ∫ exp(Σ_p y_p·w̄_p)·exp(−|w|²/2)·f(w) dw`; and a vector of `𝒮(V)` whose values at all
real vectors vanish is `0`; [ShortProof] `Lib/Weil/Construction/AdelicRepresentation.lean` (`New.Space.integrated`),
`Lib/Weil/Fock/Basic.lean` (`New.Fock.polyVector`), `Lib/Weil/Construction/ThetaJets.lean`
(`New.Space.jetSeries`, `New.Space.jet_jetSeries_eq_theta`), `Lib/Weil/MixedModel/RealTheta.lean`
(`New.Space.theta_integrated`, `New.Space.entireTheta_eq_integral`,
`New.Space.eq_zero_of_apply_realVec_eq_zero`)); ShortGRH background (`∫_{ℂ^m} exp(C‖w‖ − |w|²/2) dw < ∞` for every
real `C`, where `‖w‖ = max_i |w_i|` and `|w|² = Σ_i |w_i|²`; [ShortProof] `Lib/Weil/Fock/Basic.lean`
(`New.Fock.integrable_exp_mul_realVac`)). The restriction of the integral
formula to a line, the derivatives of that integral at `0`, and (b) to (d) are proved in this section.

*Relation to the library.* The Fock model of a real symplectic space, with its Bargmann transform, is stated in
ThetaKernelsForUnitaryDualPairs §3.45; the adelic model above, with its integrated action, is that of
WeilRepresentationsOnBanachSpacesOfData, as in 4.1.

[ShortProof], `New/Derivatives/Vacuum/TightFrames` (`New.Space.iteratedDeriv_integral_exp_mul_realVac`,
`New.Space.taylor_line_eq_subst_jetSeries`, `New.Space.eq_zero_of_jetSeries_eq_zero`, `New.mvPowerSeries_eq_of_forall_line`,
`New.Space.entireTheta_zero`, `New.Space.jetSeries_eq_prod_of_entireTheta_smul`), `New/Derivatives/Vacuum/Scale`
(`New.jet_rescale`, `New.Space.jet_jetSeries_of_isHomogeneous`)

### 4.5 Products of sections along a tight frame

*Origin:* particular to this proof: a product of monomial sections of a CM lattice, pulled back along the linear forms of
a tight frame at the scale `a/δ̄`, is the theta function of a vector of the finite part with integral values, and the
theta values and jet series of its rational translates are products of translated sections.

*Method of the formal proof:* the forms of the frame at that scale pull the hermitian forms of the sections back to the
standard form, because the frame is tight and the area of the lattice fixes the scale; the product is then fixed by the
signed translations by `δ̄𝔞₀^n`, since the forms take these to periods, and Fourier inversion gives the vector. A value of
the vector is the theta value of a rational translate, a product of values of translated sections at torsion points,
which are integral.

Let `V` be standard of rank `n`, `δ ∈ 𝒪_K` with `δδ̄ = N ≠ 0`, `w` a tight frame of length `M` with multiplicities `m`,
`C` a CM lattice, `a ∈ Λ`, area of `ℂ/Λ` equal to `|a|²·M·√d/(2N)`, and for each `(i, k)` (frame index, coordinate) a
monomial section `θ^{r}(σ²)^{t′}G^{u}` of `C` of degree `r + 2t′ + 3u = m_i`, where `G = σ(σ′θ − σ(θ′ + a₁θ/2))` (equal to
`yθ³` off the poles). Put `b := a/δ̄`, `L_{(i,k)}(z) := (b/A_K)·Σ_τ conj(τ(w_i))·z_{τ,k}` and, for `γ ∈ E^n`,
`ℓ_{(i,k)}(γ) := −b·Σ_τ τ(γ_k)·conj(τ(w_i))`. There is `F ∈ 𝒮_f(V)` such that:
(a) for every `γ ∈ E^n`, `Θ_{ϱ(finVec(α^{−1}γ))F}(z) = ∏_{(i,k)} T^{m_i}_{ℓ_{(i,k)}(γ)}(section_{(i,k)})(L_{(i,k)}(z))`;
hence `θ_V(ϱ(finVec(α^{−1}γ))F) = ∏ T^{m_i}_{ℓ(γ)}(section)(0)` and `J_c(ϱ(finVec(α^{−1}γ))F)` is the product of the
Taylor series of the translated sections at the forms `c·L_{(i,k)}`;
(b) `ι_p(F(finVec(x)))` is integral for every prime `p`, every `ι_p` and every `x ∈ 𝔸_{E,f}^n`;
(c) `Θ_F` is a theta function for `δ̄·𝔞₀^n`.

*Needs:* 4.1, 4.2, 4.4; ThetaFunctionsAndUnitsOfCMLattices §§1.3, 1.5, 3.1 (sections of a CM lattice, `d` a prime `≡ 7 (mod 8)`: the monomials
`θ^r(σ²)^{t′}G^u` are sections of degree `r + 2t′ + 3u`, that is theta functions for `Λ`, the form `mH` and the `m`-th
power of the multiplier of `θ`, and their values at torsion points, with the exponential factor of the degree, are
integral at every prime); WeilRepresentationsOnBanachSpacesOfData §§4.2 (c), 4.4 (c) (in the model of 4.1, for standard
`V`: if `δ ∈ E` is integral at every finite place and `δδ̄ = N ≠ 0`, every theta function for `δ̄𝔞₀^n` is `Θ_F` for
some `F ∈ 𝒮_f(V)`; and for `f ∈ 𝒮(V)` and `γ ∈ E^n` with real image `u`,
`Θ_{ϱ(finVec(α^{−1}γ))f}(z) = exp(Σ_x conj(u_x)z_x − |u|²/2)·Θ_f(z − u)`).

[ShortProof], `New/Derivatives/Vacuum/TightFrames` (`New.Parameters.resolutionLinearForm`,
`New.Parameters.IsResolutionProduct`, `New.Parameters.IsResolutionProduct.theta_translate`,
`New.Parameters.IsResolutionProduct.jetSeries_translate`, `New.Parameters.IsResolutionProduct.norm_iota_apply_le_one`,
`New.Parameters.sum_pullForm_resolutionLinearForm_apply`, `New.Parameters.normalizedShift_prod_comp_of_mem_lattice`,
`New.Parameters.exists_isResolutionProduct_of_isTightFrame`)

### 4.6 The integral vacuum

*Origin:* particular to this proof: a nonzero multiple `c_vac·vac` of the vacuum of rank one whose values at the
finite points are integral at every prime and have conjugates over `K` at most `exp(C·q₁²)`, with `C` independent of the
level; the integral vacuum `θ° = c_vac^n·vac_V` in rank `n`.

*Method of the formal proof:* the theta product `F` of 4.5 along the frame of the powers of `ζ` (each taken `q₁` times,
with the vectors `ζ^k/q₁`) has theta values that are products of `q₁²` torsion values of `θ` of the CM curve, whose
conjugates are bounded independently of the level; Fourier inversion writes a multiple of the vacuum as a sum of
`(q₁²)^{fn}` translates of `F` times roots of unity, whence integrality (from that of `F`) and the bound. The mean of
`|f|²` is controlled by the values at the points with rational archimedean part, which translation by a rational vector
moves to points with archimedean part `0`.

(o) *Inputs.* There is `M₀` with `|σ(T^1_{xΩ₀}θ(0))| ≤ M₀` for every automorphism `σ` of `ℂ` over `K` and every
`x ∈ K` (`θ` of the CM curve `𝓔`). For standard `V` of rank `n`, `δ ∈ E` integral at every finite place with
`δδ̄ = N ≠ 0`, and `F ∈ 𝒮(V)` with `θ_V(F) = 1` whose theta function is a theta function for `δ̄𝔞₀^n`, a nonzero
multiple of `vac_V` is a sum of `N^{f·n}` vectors `ϱ_f(a_j)ϱ(finVec(b))F`, with one `b` and points `a_j ∈ 𝔸_{E,f}^n`.
(a) *Theta products.* Let `V` be standard of rank `n`, `C` a CM lattice of area `|Ω′|²√d/2` with `Ω′e ∈ Λ` for some
integer `e ≥ 1`. For `γ ∈ E^n`, `k < q₁` and a coordinate `j`, let `x_k(γ_j) := −Tr_{E/K}(γ_j·ζ̄^k)/q₁ ∈ K`. There is
`F ∈ 𝒮_f(V)` with `θ_V(ϱ(finVec(α^{−1}γ))F) = ∏_{k<q₁} ∏_j (T^1_{x_k(γ_j)Ω′}θ)(0)^{q₁}` for all `γ`, whose jet series
at rational translates are the corresponding products of Taylor series along the forms
`(Ω′/(q₁A_K))·c·Σ_τ conj(τ(ζ^k))·z_{τ,j}`, whose values at finite points are integral at every prime, and whose theta
function is a theta function for `q₁e·𝔞₀^n`; then `θ_V(F) = 1`, and for `e = 1` a nonzero multiple of `vac_V` is a
sum of `(q₁²)^{f·n}` vectors `ϱ_f(a_j)ϱ(finVec(b))F`, with one `b` and points `a_j ∈ 𝔸_{E,f}^n`.
(b) *The vacuum scale.* There is a constant `C` such that for every level there is `c_vac ≠ 0` with
`ι_p(c_vac·vac₁(finVec(x)))` integral for every prime `p`, every `ι_p` and every `x ∈ 𝔸_{E,f}`, and
`|σ(c_vac·vac₁(finVec(x)))| ≤ exp(C·q₁²)` for every automorphism `σ` of `ℂ` over `K` (`vac₁` the vacuum of the
standard space of rank one). Fix such a `C`, which depends on the parameters `q₀` and `d` only and not on the level,
and for it such `c_vac` at every level.
(c) *The integral vacuum.* For a space `V` of rank `n` over `E` put `θ° := c_vac^n·vac_V`. For standard `V`:
`θ°(finVec(x)) = ∏_i c_vac·vac₁(finVec(x_i))`; these values are integral at every prime; their conjugates under every
automorphism of `ℂ` are at most `exp(C·q₁²)^n`; and `θ°(finVec(x)) ≠ 0` for some `x`.
(d) For standard `V` and `f ∈ 𝒮(V)`: if `|f(finVec(x))| ≤ M` for all `x ∈ 𝔸_{E,f}^n`, then `|⟨f, f⟩| ≤ M²`. Every
automorphism of `ℂ` has the absolute values of some automorphism over `K`.

**In standard terms.** The values `θ°(finVec(x)) = θ_V(ϱ(finVec(x))θ°)` are values of the theta functional on
Heisenberg translates of the multiple `c_vac^n·vac_V` of the vacuum. In the notation of the paragraph *In standard
terms* of 4.1, `vac_V = ℐ_𝒳(φ_vac)`, where the vacuum vector `φ_vac` of the Schrödinger model, of norm one for the
measure fixed there and determined up to a factor of absolute value `1`, is a Schwartz–Bruhat function on `𝒳(𝔸)`: the
product of the vacuum vector of the infinite places, a constant times the exponential of a quadratic form with
negative definite real part, and of a Schwartz–Bruhat function on the finite adelic points of `𝒳`, whose component at
all but finitely many finite places is a multiple of the indicator of the intersection of the standard lattice with
`𝒳(𝔸)` (WeilRepresentationsOnBanachSpacesOfData §10.1 (b), (d), §10.2 (c)); and
`θ°(finVec(x)) = c_vac^n·𝔠_𝒳·ϑ_𝒳(ϱ_𝒳(finVec(x))φ_vac)` (§10.6 (c) of that roadmap): the theta constants of the
translates of `φ_vac` by finite adelic points, multiplied by `c_vac^n·𝔠_𝒳`. (b) and (c) say that, for a suitable
`c_vac`, these multiples are integral at every prime and have conjugates at most `exp(C·q₁²)^n`; they concern the
product `c_vac^n·𝔠_𝒳`, not `c_vac` alone. The bound for the conjugates in (o) and (b) uses complex multiplication in
the form of ThetaFunctionsAndUnitsOfCMLattices §5.3, whose standard form is given in the paragraph *In standard terms*
of 4.7.

*Needs:* 1.4, 2.1, 4.1, 4.2, 4.3 (a), 4.5; ThetaFunctionsAndUnitsOfCMLattices §2.3 (for `d` a prime `≡ 7 (mod 8)` there is a bound,
depending only on `d`, for `|(T^1_uθ)(0)|` over all CM lattices for `d` and all `u ∈ ℂ`); ThetaFunctionsAndUnitsOfCMLattices §5.3 (complex
multiplication for theta functions, without the reciprocity law, for `d` a prime `≡ 7 (mod 8)`: if the lattice of `C` is
`Ω₀𝒪_K` and `σ` is an automorphism of `ℂ` over `K`, there are `Ω`, a nonzero ideal `𝔠` and a finite adele `β` of `K`
such that the conjugate lattice is `Ω𝔠²/N(𝔠)`, of area `|Ω|²√d/2`, some positive integer multiple of `Ω` is a period,
and for `x ∈ K` and `x′ ∈ K` close to `βx` in the finite adeles `σ` maps the Taylor series of `T^1_{xΩ₀}θ` to that of
`T^1_{x′Ω}θ` of the conjugate lattice); WeilRepresentationsOnBanachSpacesOfData §4.4 (a), (c), (d)
(Fourier inversion in the model of 4.1: for standard `V` of rank `n`, `δ ∈ E` integral at every finite place with
`δδ̄ = N ≠ 0`, and `F ∈ 𝒮(V)` whose theta function is a theta function for `δ̄𝔞₀^n`, there are finitely many `y_i ∈ E^n`
with `δy_i ∈ 𝔞₀^n`, a family of `N^{f·n}` vectors `γ_j ∈ 𝔞₀^n` and numbers `c_i` such that
`Σ_i c_i·ϱ(finVec(α^{−1}y_i))vac_V = N^{f·n}·F` and, for every `i`,
`c_i·vac_V = Σ_j ϱ_f(α^{−1}γ_j)ϱ(finVec(−α^{−1}y_i))F`; and the integrality that it gives, for any `V`, `φ ∈ 𝒮(V)` and
prime `p` with `ι_p`: if the values of `φ` at the points `finVec(x)`, `x ∈ 𝔸_{E,f}^n`, are integral at `p` and
`c·vac_V = Σ_j ϱ_f(a_j)ϱ(finVec(b))φ` for finitely many finite adelic vectors `a_j` and one `b`, then the values of
`c·vac_V` at the points `finVec(x)` are integral at `p`).

[ShortProof], `New/Derivatives/Vacuum/IntegralVacuum` (`New.Parameters.exists_norm_gal_torsion_value_le`,
`New.Parameters.exists_smul_vac_eq_sum`, `New.Parameters.IsThetaProduct`,
`New.Parameters.exists_isThetaProduct`, `New.Parameters.IsThetaProduct.theta_eq_one`,
`New.Parameters.IsThetaProduct.exists_smul_vacElem_eq_sum`, `New.Parameters.exists_mul_vacElem_integral_bounded`,
`New.Parameters.vacuumScale`, `New.Parameters.isVacuumScale_vacuumScale`, `New.Parameters.intVacuum`,
`New.Parameters.intVacuum_finVec_eq_prod`, `New.Parameters.norm_intVacuum_le_one`, `New.Parameters.norm_gal_intVacuum_le`,
`New.Parameters.exists_algEquiv_norm_eq`, `New.Parameters.norm_ringEquiv_intVacuum_le`,
`New.Parameters.norm_dataInner_self_le`, `New.Parameters.exists_intVacuum_ne_zero`)

### 4.7 Conjugates of the jets of translates

*Origin:* particular to this proof: for every standard space one vector of the finite part whose translates span it,
and for each automorphism `σ` of `ℂ` over `K` a finite adele `B_σ`, a vector `F′` and a scale `t` with `|t|² = Ω^{−1}`,
such that `σ` maps the jets of the translates of `F` at the scale `𝔱_E` to those of the translates of `F′` by `B_σx` at
the scale `t`.

*Method of the formal proof:* `F` and `F′` are the theta products of 4.6 (a) for `𝓔` and for its conjugate lattice;
complex multiplication carries the Taylor series of `T^1_{xΩ₀}θ` to those of the conjugate curve translated by `x′Ω′`
for `x′` near `β_σx`, and the jets of translates are locally constant in the adelic point, so it suffices to compare at
rational points, factor by factor; the linear forms correspond up to the permutation of the places induced by `σ`.

There is a map `σ ↦ B_σ ∈ 𝔸_{E,f}` on the automorphisms of `ℂ` over `K` such that for every standard `V` there is
`F ∈ 𝒮_f(V)` with `θ_V(F) = 1` and `𝒮_f(V)` contained in the span of the `ϱ(finVec(x))F`, and for each `σ` there are
`t ∈ ℂ` with `|t|² = Ω^{−1}` and `F′ ∈ 𝒮_f(V)` such that, for every `x ∈ 𝔸_{E,f}^n`, applying `σ` to the coefficients of
`J_{𝔱_E}(ϱ(finVec(x))F)` gives `J_t(ϱ(finVec(B_σx))F′)` with each variable `z_{τ,i}` renamed `z_{σ^{−1}τ,i}`, where
`σ` permutes `Φ` through `τ ↦ σ∘τ`.

**In standard terms.** The map `σ ↦ B_σ` comes from complex multiplication for translates of `θ` without the
reciprocity law (ThetaFunctionsAndUnitsOfCMLattices §5.3), which asserts only that some finite adele of `K` describes
the action of `σ`. By the main theorem of complex multiplication (Shimura (1971), Theorem 5.4), every adele `β` that
ThetaFunctionsAndUnitsOfCMLattices §5.3 (b) attaches to `σ` is a finite idele of `K` whose inverse has Artin symbol
`σ` on the maximal abelian extension of `K`, for the Artin map under which a uniformiser acts as the arithmetic
Frobenius element; and conversely, for every finite idele `κ` with that Artin symbol, the last clause of §5.3 (b)
holds with `β = κ⁻¹` and the scale that belongs to `κ` (ThetaFunctionsAndUnitsOfCMLattices §6.5 (b), (c)). The
statement is the existence of `B_σ`, and its proof does not use the relation of `β` to the Artin map. In the notation
of the paragraph *In standard terms* of 4.1, the statement concerns the action of `σ` on the Taylor coefficients of
the functions `𝔠_𝒳·exp(|z|²/2)·ϑ_𝒳(ϱ_𝒳(z)φ)` attached to the translates of `F` and of `F′`, the constant `𝔠_𝒳`
included.

*Needs:* 4.1, 4.2, 4.4, 4.6; ThetaFunctionsAndUnitsOfCMLattices §5.3 (complex multiplication for theta functions, without the reciprocity
law, for `d` a prime `≡ 7 (mod 8)`: if the lattice of `C` is `Ω₀𝒪_K` and `σ` is an automorphism of `ℂ` over `K`, there
are `Ω`, a nonzero ideal `𝔠` and a finite adele `β` of `K` such that the conjugate lattice is `Ω𝔠²/N(𝔠)`, of area
`|Ω|²√d/2`, some positive integer multiple of `Ω` is a period, and for `x ∈ K` and `x′ ∈ K` close to `βx` in the finite
adeles `σ` maps the Taylor series of `T^1_{xΩ₀}θ` to that of `T^1_{x′Ω}θ` of the conjugate lattice); WeilRepresentationsOnBanachSpacesOfData §4.2 (a definition in the model of the Weil
representation, separate from the theory of theta functions of CM lattices: for data `f`, `f′` of a hermitian space, a
ring homomorphism `σ : ℂ → ℂ`, a permutation `π` of the infinite places and scales `t`, `t′`, the jets of `f′` at scale
`t′` are the `σ`-conjugates of the jets of `f` at scale `t` if applying `σ` to the coefficients of the scaled Taylor
series of `f` gives that of `f′` with each variable at the place `v` renamed to the place `π⁻¹v`).

[ShortProof], `New/Derivatives/Vacuum/IntegralVacuum` (`New.Parameters.finitePart_le_span_translates`,
`New.Parameters.map_zetaLinearSeries`, `New.Parameters.exists_rational_translate_eq`,
`New.Parameters.IsThetaProduct.isJetConjugate_of_map_taylorAtZero_eq`, `New.Parameters.exists_isJetConjugate_translates`),
`New/Derivatives/Field/PrimeDecomposition` (`New.Parameters.placePerm`, `New.Parameters.apply_Phi_eq_Phi_placePerm`)

### 4.8 Standard data and their stability

*Origin:* definitions and conventions, with the stability of standard data under the Heisenberg and Weil operators of
points integral above `p` (particular to this proof).

*Method of the formal proof:* two translations compose to a translation, up to a root of unity. A unitary point `g`
that is integral and invertible above `p` moves the standard lattice to a commensurable one, so `ω(1, g)` carries the
vacuum to a multiple of an average of translates of the vacuum over a finite quotient of lattices; conjugating a
translation by `ω(1, g)` translates by `gx`, and all the points that occur remain `δ`-integral above `p`.

Let `V` be a hermitian space of rank `n` over `E = K(ζ)`, `p` a prime, `ι_p` fixed, and `δ ∈ 𝒪_K`. A finite adelic
vector `x` is *`δ`-integral above `p`* if every coordinate of `δx` is integral at the places above `p`. The *standard
data of level `δ` at `p`*, `𝒟_p(V, δ)`, is the span, over the `p`-integral complex numbers, of the `ϱ_f(x)θ°` with `x`
`δ`-integral above `p`.
(a) Every `x ∈ Ô^n` is `δ`-integral above `p`. `𝒟_p(V, δ)` is stable under multiplication by `p`-integral numbers and
under `ϱ_f(x)` for every `x` that is `δ`-integral above `p`.
(b) For a finite adelic unitary point `g` of `V` whose components at the places above `p` are integral invertible
matrices, `ω(1, g)` maps `𝒟_p(V, δ)` into itself.

**In standard terms.** In the notation of the paragraphs *In standard terms* of 4.1 and 4.6,
`θ° = ℐ_𝒳(c_vac^n·φ_vac)`, and the standard data of level `δ` at `p` are the images under `ℐ_𝒳` of the combinations
with `p`-integral coefficients of the Schwartz–Bruhat functions `semi(x)·ϱ_𝒳(finVec(x))(c_vac^n·φ_vac)`, `x` a finite
adelic vector `δ`-integral above `p` (WeilRepresentationsOnBanachSpacesOfData §10.2 (a), (c)). (b) is the stability of
these combinations under the global Weil representation of the unitary group attached to the splitting character `υ⁻¹`
(§10.7 (c) of that roadmap), for the finite unitary points that are integral and invertible above `p`.

*Needs:* 4.1, 4.6.

[ShortProof], `New/Derivatives/Vacuum/IntegralVacuum` (`New.Parameters.integralAfter`, `New.Parameters.standardData`),
`New/Derivatives/Vacuum/JetIntegrality` (`New.Parameters.integralAfter.stdLattice_le`,
`New.Parameters.smul_mem_standardData_of_norm_le_one`, `New.Parameters.finHeisenbergOp_mem_standardData`,
`New.Parameters.mulVec_mem_integralAfter`, `New.Parameters.omega_finHeisenbergOp_intVacuum`,
`New.Parameters.omega_mem_standardData`)

### 4.9 Standard data as products of theta functions of the curve

*Origin:* particular to this proof: the Taylor series of the theta function of standard data of level `δ`, at the scale
`δ̄·A_K/Ω₀`, is the `N`-th power (`N = δδ̄`) of a product of copies of `θ` along a resolution of the identity by vectors
`u` with `α^{−1}u` integral above `p`, times an integral series in the `y(u†z)`.

*Method of the formal proof:* in three steps. Fourier inversion writes `θ°` as a `p`-integral combination of translates,
by points `y_j` with `b′y_j` integral, of the theta product `F` of 4.5 along a tight frame of length `b′²`, `b′` prime to
`p` (4.3 (e)). A translate of `F` by a rational vector is a product of translates of `θ` by `δ`-division points along the
frame. On one curve, a product of translates `T^1_{y_i}θ` with `δy_i ∈ Λ`, taken at `δ̄·μ_iz`, is `∏θ(μ_iz)^N` times an
integral series in the `y(μ_iz)` (the isogeny `δ̄`).

(a) If `w` is a tight frame with multiplicities `1` of length `b′²`, `b′ ≠ 0`, and `k ≠ 0`, the vectors `w_i/(b′k)`
placed in each coordinate of `E^n`, with multiplicities `k²`, are a resolution of the identity on `E^n`.
(b) Let `C` be a CM lattice, `δ ∈ 𝒪_K` nonzero of norm `N`, `μ_i` linear forms over `ℂ_p`, and `y_i ∈ ℂ` with
`δy_i ∈ Λ`. Then `∏_i (T^1_{y_i}θ)(ι_p(δ̄)·μ_iz) = ∏_iθ(μ_iz)^N·H` for some `H ∈ 𝒪[[y(μz)]]`.
(c) For standard `V` and every prime `p` there are `b′` prime to `p`, a tight frame `w` with multiplicities `1` of length
`b′²`, `F ∈ 𝒮_f(V)`, points `y_j` with `b′y_j ∈ Ô^n`, and `p`-integral numbers `a_j` with `θ° = Σ_j a_j·ϱ(finVec(y_j))F`,
such that for `γ ∈ E^n` and `c ∈ ℂ`, `J_{cA_K/Ω₀}(ϱ(finVec(α^{−1}γ))F)` is the product over `(i, k)` of the Taylor series
of `T^1_{ℓ}θ` (`θ` of the CM curve `𝓔`), `ℓ = −(Ω₀/b′)·Σ_τ τ(γ_k)conj(τ(w_i))`, at the form `c·u_{(i,k)}†z`, with
`u_{(i,k)} = w_i/b′` in the coordinate `k`.
(d) Let `V` be standard, `δ ∈ 𝒪_K` nonzero with `δδ̄ = N`, and `f ∈ 𝒟_p(V, δ)`. There is a resolution of the identity
`(u_j, m_j)` of `E^n` with `α^{−1}u_j` integral above `p` for all `j`, and `H ∈ 𝒪[[y(u†z)]]` for the CM curve `𝓔`, with
`ι_p J_{δ̄A_K/Ω₀}(f) = (∏_jθ(u_j†z)^{m_j})^N·H`.

*Needs:* 2.5, 4.1, 4.3, 4.5, 4.6, 4.8; ThetaFunctionsAndUnitsOfCMLattices §3.4 (for a CM lattice, `d` a prime `≡ 7 (mod 8)`: if `δ ≠ 0`,
`z ↦ δ̄z` is an isogeny of degree `N` of `C` to itself and `δy ∈ Λ`, then `(T^1_yθ)(δ̄z) = θ(z)^N·u(z)` with
`u ∈ 𝒪[[y]]`);
WeilRepresentationsOnBanachSpacesOfData §4.4 (Fourier inversion in the model of 4.1: for standard `V` of rank `n`, `δ ∈ E` integral at every
finite place with `δδ̄ = N ≠ 0`, and `F ∈ 𝒮(V)` whose theta function is a theta function for `δ̄𝔞₀^n`, there are
finitely many `y_i ∈ E^n` with `δy_i ∈ 𝔞₀^n`, a family of `N^{f·n}` vectors `γ_j ∈ 𝔞₀^n` and numbers `c_i` such that
`Σ_i c_i·ϱ(finVec(α^{−1}y_i))vac_V = N^{f·n}·F` and, for every `i`,
`c_i·vac_V = Σ_j ϱ_f(α^{−1}γ_j)ϱ(finVec(−α^{−1}y_i))F`).

[ShortProof], `New/Derivatives/Vacuum/StandardDataProducts` (`New.IsTightFrame.isResolution`,
`New.Parameters.isResolution_resolutionVectors_zeta_pow`, `New.CMLattice.exists_prod_twistedTranslate_eq_thetaProd_mul`,
`New.Parameters.IsVacuumExpansion`, `New.Parameters.exists_intVacuum_eq_sum_of_isThetaFunction`,
`New.Parameters.exists_isVacuumExpansion`, `New.Parameters.thetaMultiples`,
`New.Parameters.mem_thetaMultiples_of_jetSeries_eq_prod`, `New.Parameters.exists_jetSeries_map_eq_thetaProd_pow_mul`)

### 4.10 Integrality of the jets of standard data at every prime

*Origin:* particular to this proof: at every prime, the jets of the theta functions of standard data of level `δ` at
the scale `δ̄·d·𝔱_E` are integral, and at the scale `c·𝔱_E` they have valuation at least `l·v(c/(δ̄d))` along
homogeneous integral polynomials of degree `l`.

*Method of the formal proof:* by 4.9 (d) the series is a power of a product of copies of `θ` times an integral series in
the `y`; the scale `d·𝔣_E` turns the forms `u†z` into `d` times integral forms (4.2 (b)). A ring of series that is stable
under the partial derivatives and has integral constant terms has integral jets; the ring generated by the integral
series in the `y(μ_iz)`, the `θ(μ_iz)` and the `(−log θ)′(μ_iz)` is such a ring when `μ_i = d·ν_i` with `ν_i` integral.

(a) Let `C` be a CM lattice. Then `d·g″ ∈ 𝒪[[y]]`, `g = −log θ`. Let `ν_i` be linear forms with integral
coefficients, `μ_i := d·ν_i`, `m`, `N` natural numbers, `H ∈ 𝒪[[y(μz)]]`, and `Q` a polynomial with integral
coefficients. Then `jet_Q((∏_iθ(μ_iz)^{m_i})^N·H)` is integral.
(b) Let `V` be standard, `δ ∈ 𝒪_K` nonzero, `f ∈ 𝒟_p(V, δ)`, and `Q` a polynomial in the variables `z_{τ,i}` with
`p`-integral coefficients. Then `ι_p(jet_Q(J_{δ̄·d·𝔱_E}(f)))` is integral.
(c) Under (b), for `c ∈ ℂ` and `Q` homogeneous of degree `l`:
`v(ι_p(jet_Q(J_{c·𝔱_E}(f)))) ≥ l·v(ι_p(c/(δ̄·d)))`.

**In standard terms.** In the notation of the paragraph *In standard terms* of 4.1, with `f = ℐ_𝒳φ`, (b) and (c) bound
from below the valuations of the derivatives at `0`, along polynomials with `p`-integral coefficients, of
`𝔠_𝒳·exp(|z|²/2)·ϑ_𝒳(ϱ_𝒳(z)φ)`, the constant `𝔠_𝒳` times the classical theta function, made entire, of the
Schwartz–Bruhat function `φ` of a standard datum, in the Fock coordinates scaled by `δ̄·d·𝔱_E` and by `c·𝔱_E`. A
derivative at `0` is a Taylor coefficient times a factorial: for the coefficient of `z^k` the bounds are those of (b)
and (c) less `v(k!)`. In (a), the series of `𝒪[[y(μz)]]` are functions on products of copies of the formal group law
of `y` (6.1 (a)), pulled back along the forms `μ_i`. By ThetaFunctionsAndUnitsOfCMLattices §6.2 (a),
`∏_iθ(μ_iz)^{m_i} = exp(−(s₂/2)·Σ_i m_i·μ_i(z)²)·∏_iσ_{W,t}(μ_iz)^{m_i}`, where
`σ_{W,t}(z) = exp(−η(2t)z/2)·σ_W(z + t)/σ_W(t)` is Weierstrass's function at the half-period `t` (2.1): (a) is the
integrality of the jets of the `N`-th power of the product of these classical functions with that Gaussian, times `H`.
It does not hold for the classical functions without the Gaussian: `g″(0) = s₂ + ℘(t)` is integral at `p = 2`
(ThetaFunctionsAndUnitsOfCMLattices §3.5 (c), `d` being odd), whereas `℘(t) = a₁²/12` is not, `a₁` being a unit at `2`
(§2.2 (d) of that roadmap); so the second derivative at `0` of `θ(dz)`, which is `−d²·g″(0)`, is integral at `2`, and
that of `σ_{W,t}(dz)`, which is `−d²·℘(t)`, is not.

*Needs:* 2.1, 2.5, 4.2, 4.4 (a), 4.8, 4.9; ThetaFunctionsAndUnitsOfCMLattices §§3.2, 3.4, 3.5 (for a CM lattice, `d` a prime `≡ 7 (mod 8)`:
`x ∈ 𝒪[[y]]`; `√−d·g″(0)` is integral at every prime; the multiplier of an isogeny of `C` to itself is integral at every
prime; `𝒪[[y]]` is stable under `d/dz`).

*Relation to the library.* ThetaChainsOnDefiniteUnitaryGroups §3.1c states the integrality of the second logarithmic
derivative for the lattice `Λ_K` of that roadmap, a Weierstrass model of unit discriminant and the theta function
`σ_W·exp(−s₂z²/2)` translated by a point of order two. The form used here is for every CM lattice in the normalisation
above, so the *Needs:* line cites ThetaFunctionsAndUnitsOfCMLattices §3.5 for it.

[ShortProof], `New/Derivatives/Vacuum/JetIntegrality` (`New.norm_jet_le_one_of_pderiv_mem`,
`New.CMLattice.smul_derivative_derivative_negLogTheta_mem`, `New.CMLattice.jetRing`,
`New.CMLattice.pderiv_mem_jetRing`, `New.CMLattice.norm_jet_thetaProd_pow_mul_le_one`),
`New/Derivatives/Vacuum/Divisibility` (`New.Parameters.norm_jet_jetSeries_le_one`, `New.Parameters.norm_jet_jetSeries_le_pow`)

### 4.11 Divisibility of standard data at a prime that does not split in `K`

*Origin:* particular to this proof: the normal form of 2.4, at a prime that does not split in `K`, for Taylor series of
level-one standard data, and the predicted divisibility `D_p(κ)` of Layer 3 that follows for their jets along products
of minors and along the entries of Schur matrices.

*Method of the formal proof:* such a prime does not divide `q₁`, so `α^{−1}u` integral above `p` makes `u` integral above
`p` (as `q₁α` is integral), `𝔣_E` is a unit at `p` (4.2 (b)), and 4.9 (d) with `δ = 1` and 2.6 (d) give the normal form at
the scale `A_K/Ω₀`; scaling by the `p`-integral number `c·𝔣_E` keeps it (2.4 (a)). Then 3.3 and 3.4 apply.

Let `p` be a prime that does not split in `K`, `V` standard, `f ∈ 𝒟_p(V, 1)`, `c` a `p`-integral complex number, and
`F := ι_p J_{c·𝔱_E}(f)`.
(a) If `α^{−1}y` is integral above `p` for `y ∈ E^n` and `p ∤ q₁`, then `y` is integral above `p`.
(b) There are `ϖ ∈ ℂ_p` with `v(ϖ) = ρ_p` and integral `λ_{ej}` such that `F` has the normal form `(I_p°, −p^e·, ϖ, λ)`
in the variables `z_{τ,i}`.
(c) Let `V = Hom(E^n, E^{n′})` with its standard form, so that the variables are the entries `z_{τ,r,a}` of matrices
`z_τ` of size `n′ × n`, `N = |n′|`. For every diagram `κ`, chosen standard filling `i′` (3.3) and integral `y_τ`:
`v(jet_{P_y}(F)) ≥ D_p(κ) − f·N³·(1 + log_p max(B, 1))`.
(d) In (c), let `|n| ≤ |n′|`, let `κ` have no column of height strictly between `|n|` and `|n′|`, and let `w` be
charges for `ev ⊂ Φ` at every `e ∈ I_p°`. Then for all chosen standard fillings `i′`, `i`:
`v(J_κ(F)_{i′,i}) + W(i′) ≥ D_p(κ^{ev}) + γ_p·(B − B^{ev}) − f·N³·(1 + log_p max(B, 1))`.

**In standard terms.** In the notation of the paragraph *In standard terms* of 4.1, with `f = ℐ_𝒳φ`, `F` is the Taylor
series at `0`, read in `ℂ_p` through `ι_p`, of `z ↦ Θ_f(c·𝔱_E·z)`, where `Θ_f(z) = 𝔠_𝒳·exp(|z|²/2)·ϑ_𝒳(ϱ_𝒳(z)φ)` is
the constant `𝔠_𝒳` times the classical theta function, made entire, of the Schwartz–Bruhat function `φ` of a standard
datum of level one; (b) gives it the normal form of 2.4, and (c) and (d) bound from below, by the predicted
divisibility of 3.1 less the loss `f·N³·(1 + log_p max(B, 1))`, the valuations of its jets along products of minors
and along the entries of Schur matrices, at a prime that does not split in `K`. The normal form and the bounds concern
this series, the constant `𝔠_𝒳` included.

*Needs:* 1.1, 1.4, 2.4, 2.6, 3.3, 3.4, 4.2, 4.8, 4.9.

[ShortProof], `New/Derivatives/Vacuum/Divisibility` (`New.Parameters.isIntegralAbove_of_finiteImage_mem`,
`New.Parameters.exists_hasNormalForm_jetSeries`, `New.Parameters.norm_jet_minorProd_jetSeries_le`,
`New.Parameters.norm_schurJet_jetSeries_le_of_charges`)

## Layer 5: The bound is attained

The lower bound of Layer 4 is attained at every prime, for the degrees near the weights, up to one number with small
conjugates. The objects are products of `n` copies of `HΘ`, `Θ` the product of copies of `θ` along the forms of a tight
frame of length `M` and `H` an integral series in the `y`: the least valuation `val_n(ν)` of a coefficient of degree
`ν` among them (5.1). On one curve no divisibility better than the rate `γ_p` holds, and six scaled copies of `Θ` multiply
to a unit, so `val₆` is at most `γ_p|ν| − v(ν!)` (5.2). Along a family of couplings, where the exponential factor of the
normal form contributes one negative power of `π_p` per coupling, `val₆` is smaller by the number of couplings (5.3).
5.4 controls the couplings between `b`-places, and 5.5 combines these on twelve copies into the bound
`v(l!) + val₁₂(l) ≤ S_p + 2Σ_τ v(B_τ)` for every prime. 5.6 lifts the twelve copies to a vector of the Weil model on
`12 × 1` matrices and expands it in indicator data.

### 5.1 Least valuations of products of copies

*Origin:* definitions and conventions, with the rules that the least valuations obey.

*Method of the formal proof:* the coefficient of a product is a product of coefficients; an integral substitution
`z_c = Σ_k A_{ck}z′_k` writes a coefficient as an integral combination of coefficients of copies, and the ultrametric
inequality selects one; an integral series in the `y` can be replaced by one monomial in the `y(μ_jz)` of degree at most
`|ν|` without losing size, by the same selection.

Let `C` be a CM lattice, `p` a prime, `μ_j` (`j ∈ J`) linear forms over `ℂ_p` in variables indexed by a finite set `X`,
`m_j ∈ ℕ`, and `Θ := ∏_jθ(μ_jz)^{m_j}`. For `n ≥ 0`, `ν ∈ ℕ^X` and `r ∈ ℝ`, say `val_n(ν) ≤ r` if there are
`H_1, …, H_n ∈ 𝒪[[y(μz)]]` and `α_1, …, α_n ∈ ℕ^X` with `Σ_cα_c = ν` and `Σ_c v(coeff_{α_c}(H_cΘ)) ≤ r`.
(a) `val_n(ν) ≤ r` and `r ≤ r′` give `val_n(ν) ≤ r′`; `val_n(0) ≤ 0`; `val_n(ν) ≤ r` and `val_{n′}(ν′) ≤ r′` give
`val_{n+n′}(ν + ν′) ≤ r + r′`.
(b) If, for integral `A_{ck}` and `H_c ∈ 𝒪[[y(μz)]]`, the coefficient of `z′^γ` in `∏_c (H_cΘ)(Σ_k A_{ck}z′_k)` has
valuation at most `r`, then `val_n(ν) ≤ r` for the degree `ν` obtained by adding the copies of each variable in `γ`; if,
for integral `δ_c`, the coefficient of `z^ν` in `∏_c (H_cΘ)(δ_cz)` has valuation at most `r`, then `val_n(ν) ≤ r`.
(c) If `val_n(ν) ≤ r`, the `H_c` can be taken to be monomials `∏_j y(μ_jz)^{e_{cj}}` with `Σ_j e_{cj} ≤ |ν|`.

*Needs:* 2.1, 2.5.

[ShortProof], `New/Derivatives/Sharpness/LeastValuation` (`New.IsLowestTerm`, `New.copySubst`,
`New.CMLattice.LeastValLE`, `New.CMLattice.LeastValLE.mono`, `New.CMLattice.leastValLE_zero`, `New.CMLattice.LeastValLE.add`,
`New.CMLattice.leastValLE_of_copySubst`, `New.CMLattice.leastValLE_of_rescale`, `New.CMLattice.LeastValLE.exists_monomial`),
`New/Derivatives/Sharpness/OneCurve` (`New.exists_monomial_max_norm_coeff`)

### 5.2 One curve: the rate `γ_p` is attained

*Origin:* particular to this proof: on one CM curve, for every `n` some series of `𝒪[[y]]` has `n`-th derivative at `0`
of valuation at most `n·γ_p` (no divisibility better than the rate `γ_p` holds for all integral series in `y`), and its
consequences for `val₆`. The rate of divisibility of the derivatives of functions on a formal group of finite height is
the subject of Katz (1981).

*Method of the formal proof:* the least valuation of `g^{(n)}(0)` over `g ∈ 𝒪[[y]]` is attained by a power of `y`, is
superadditive in `n` (the integrality of the group law: `y(z₀ + z₁)^j` is an integral series in `y(z₀)` and `y(z₁)`),
and is at most `(q_p^j − 1)·γ_p` at `n = q_p^j`, because the coefficient of `z^{q_p^j}` in the formal parameter has
valuation `−(q_p^j − 1)ρ_p` (after the scaling of 2.3 it is `≡ 1` modulo `π_p`); a lemma on submultiplicative sequences
carries the bound to every `n`. For `val₆`: `∏_cθ(δ_cz)` lies in `𝒪[[y]]` when
`Σ_cδ_c² = 0` in `ℤ_p`, and `−1` is a sum of four squares in `ℤ_p`, which gives six scales with `δ_0 = 1` whose product
is a unit; the form with unit coefficients then carries the one-variable series to the degree `ν`.

Let `C` be a CM lattice and `p` a prime.
(a) For every `n` there is `g ∈ 𝒪[[y]]` with `v(n!·coeff_n(g)) ≤ n·γ_p`.
(b) If `δ_1, …, δ_k ∈ ℤ_p` satisfy `Σδ_c² = 0`, then `∏_cθ(δ_cz) ∈ 𝒪[[y]]`. Every element of `ℤ_p` is a sum of four
squares in `ℤ_p`. For linear forms `μ_j` and `Θ = ∏θ(μ_jz)^{m_j}` there are `δ_0 = 1, δ_1, …, δ_5 ∈ ℤ_p` such that
`∏_{c<6} Θ(δ_cz)` has constant term `1` and is a unit of `𝒪[[y(μz)]]`.
(c) If one of the forms, `μ_{j₀}`, has unit coefficients, then `val₆(ν) ≤ γ_p·|ν| − Σ_x v(ν_x!)` for every `ν`.
(d) If there are `a_{xj} ∈ 𝒪` and `s` with `|s| = 1` such that `Σ_j a_{xj}μ_j(z) = s·z_x` for every variable `z_x`,
then `val₆(ν) ≤ 0` for every `ν`.

**In standard terms.** On the formal group law of `y` (6.1 (a)), whose invariant derivation is `d/dz`, (a) says that
for every `n` some function over `𝒪` has `n`-th invariant derivative at the origin of valuation at most `n·γ_p`; with
the lower bound of 6.1 (b), `n·γ_p` is the exact rate of divisibility of these derivatives up to
`⌊log_p max(n, 1)⌋ + 1`. By 6.1 (c) this is a statement about the formal group of the curve `y² + a₁xy = x³ + x` over
`𝒪` at its origin, with the invariant derivation dual to `dx/(2y + a₁x)`. The integrality of the group law used in the
method is the integrality of that formal group law over `𝒪`.

*Needs:* 2.1, 5.1; ThetaFunctionsAndUnitsOfCMLattices §§3.6, 4.3 (for a CM lattice, `d` a prime `≡ 7 (mod 8)`: `y(z₀ + z₁)` is an integral
series in `y(z₀)` and `y(z₁)`; and the scaled formal parameter of 2.3, `T(ϖz)/ϖ ≡ Σ_j z^{q_p^j} (mod π_p)` with
`v(ϖ) = ρ_p`).

[ShortProof], `New/Derivatives/Sharpness/OneCurve` (`New.pow_le_of_submultiplicative`, `New.CMLattice.maxDerivNorm`,
`New.CMLattice.maxDerivNorm_add_le`, `New.CMLattice.pow_le_maxDerivNorm_of_eq_primeNorm_pow`,
`New.CMLattice.katz_divisibility_limit`), `New/Derivatives/Sharpness/LeastValuation` (`New.padicInt_sum_four_squares`,
`New.CMLattice.prod_rescale_theta_mem`, `New.CMLattice.scaledThetaProd`, `New.CMLattice.exists_scaledThetaProd_mem_mul_eq_one`,
`New.CMLattice.leastValLE_of_unit_coefficients`, `New.CMLattice.leastValLE_zero_of_span`)

### 5.3 Least valuations along couplings

*Origin:* particular to this proof: at an inert prime, for a family of couplings `z_τ^{p^{e_τ}}z_{τ⁺}` each used `j_τ`
times, a coefficient of the corresponding degree in six copies has valuation at most `−Σj_τ`, and at most
`γ_p|ν| − Σj_τ − v(ν′!ν″!)`.

*Method of the formal proof:* the variable raised to the power `p^e` is separated from the one that occurs linearly by
the substitution `z_0 = δ_0z′ + z″`, `z_c = δ_cz′` (`c ≠ 0`), with the six scales of 5.2 (b); in
`F = W·exp(c₀Ξ)` (`v(c₀) < 0`) the term in which every derivative in `z″` brings down one factor `c₀` dominates, because
each coupling of the family has strictly the lowest exponent among those with the same partner; this gives the
coefficient of `z′^{ν′}z″^{ν″}` exactly. Then `ϖ` is scaled back, using `ρ_p(p + 1) = 1/(p − 1)` and
`v(ν′!) ≤ |ν′|/(p − 1)`.

Let `pr` be a partner rule on a finite set `Φ`, `Φ₀ ⊂ Φ`, and `e : Φ₀ → ℕ`. `(Φ₀, e)` is a *family of couplings* if
every `e_τ` is odd and, for `τ, τ₁ ∈ Φ₀` and odd `e′ ≤ e_τ`, `pr_{e′}τ₁ = pr_{e_τ}τ` only for `τ₁ = τ`, `e′ = e_τ`. For
`j : Φ → ℕ` put `ν′ := Σ_{τ∈Φ₀} p^{e_τ}j_τ·[τ]` and `ν″ := Σ_{τ∈Φ₀} j_τ·[pr_{e_τ}τ]` (degrees in variables `z_τ`), and
`ν := ν′ + ν″`, `|j| := Σ_{τ∈Φ₀} j_τ`.
(a) Let `(Φ₀, e)` be a family of couplings and `F = W·exp(c₀Ξ_λ)` with `c₀ ∈ ℂ_p`, `W` an integral unit, `Ξ_λ` the
coupling series of 2.4 for `S` the odd numbers, `λ_{a0}` units for odd `a`, `v(c₀) < 0`, and let
`δ_0 = 1, δ_1, …, δ_n` with `∏_cF(δ_cz) = U` integral of constant term `1`. Then, for every `j`, the coefficient of `z′^{ν′}z″^{ν″}` in `F(δ_0z′ + z″)·∏_{c≠0}F(δ_cz′)` has valuation exactly
`|j|·v(c₀) − v(ν″!)`.
(b) Let `p > 2` be inert in `K`, `C` a CM lattice, `μ_i` integral forms in the variables `z_τ` and `Θ := ∏θ(μ_iz)^{m_i}`
with the normal form `(I_p°, pr, ϖ, λ)`, `v(ϖ) = ρ_p`, `λ_{a0}` units for odd `a`. For a family of couplings and every
`j`: `val₆(ν) ≤ −|j|` and `v(ν′!) + v(ν″!) + val₆(ν) ≤ γ_p·|ν| − |j|`.

*Needs:* 2.1, 2.4, 5.1, 5.2.

[ShortProof], `New/Derivatives/Sharpness/Couplings` (`New.IsCouplingFamily`, `New.powerDegree`, `New.partnerDegree`,
`New.pairExponent`, `New.couplingSubst`, `New.IsCouplingFamily.norm_coeff_pairExponent`,
`New.CMLattice.leastValLE_partnerDegree_of_isCouplingFamily`, `New.CMLattice.leastValLE_six_of_isCouplingFamily`)

### 5.4 Near pairs of `b`-places and the losses

*Origin:* particular to this proof: at a prime `p ≤ k` that does not split in `K`, the `b`-places are sparse along the
powers of `−p`, so the near pairs (a `b`-place whose partner for a small exponent is a `b`-place) are disjoint, and every
other term of the prime sum at a place is covered by the valuation of a product of `n♯ = ⌈6b/k⌉` consecutive integers.

*Method of the formal proof:* sparseness of the `b`-places (OneSidedPrimeSumBoundsAndAdmissibleData §3.2), read in the
classes modulo the part of `q₁` prime to `p`; for `p = d` a place and its partner have different classes modulo `q₀`, while
all `b`-places have the same. The losses: `γ_p·Σκ(τ) − S_p = v(π_p)·Σ_τR_τ` with `R_τ = Σ_e min(κ(τ)/p^e, κ(−p^eτ))`, and
off the near pairs each term of `R_τ` is at most the weight `a/x₁` off the `b`-places or a geometric tail; Legendre's
formula bounds `v(n♯!)` and `v(l!)` by `v(B_τ(l))`.

For admissible data, a prime `p`, a place `τ` and `e ≥ 1`, `(τ, e)` is a *near pair* if `e ∈ I_p`, `2e < l₀`, and `τ`
and `−p^eτ` are `b`-places. Put `n♯ := ⌈6b/k⌉`, `B_τ(l) := (l⁻ + 1)(l⁻ + 2)⋯(l⁻ + n♯)` with `l⁻ := (l − n♯)₊`, and
`R_τ := Σ_{e∈I_p} min(κ(τ)/p^e, κ(−p^eτ))`.
(a) If `p ≤ k` does not split in `K` and `0 < i < j < l₀`, then `σ`, `(−p)^iσ`, `(−p)^jσ` are not all `b`-places.
Near pairs occur only for `p` inert, with odd exponent; for `p ≤ k` not split, two near pairs with the same start have the
same exponent, two with the same end are equal, and the end of a near pair is not the start of one.
(b) `v_p(n♯!) ≤ v_p(B_τ(l))` and `v_p(l!) ≤ v_p((l − n♯)₊!) + v_p(B_τ(l))`; `x^{42} ≤ n♯`.
(c) `γ_p·Σ_τκ(τ) − S_p = v(π_p)·Σ_τR_τ`.
(d) If `c ≥ 0` and `e₀` are such that every near pair `(τ, e′)` has `e′ = e₀` and `κ(τ)/p^{e′} ≤ c + 1`, then
`R_τ ≤ c + 1 + l₀·(a/x₁) + 2b/(kp)`. If `p ≤ k`, then for every `l`,
`3(log b + 2) + x^{42} + 1 + l₀·(a/x₁) + 2b/(kp) ≤ v_p(B_τ(l))`; and for `p ≥ 3` and `l = ν′ + ν″ + η` with
`l ≤ 2b`, `v_p(l!) ≤ v_p(ν′!) + v_p(ν″!) + v_p(η!) + 3(log b + 2)`.

*Needs:* 2.1, 2.6 (partners); OneSidedPrimeSumBoundsAndAdmissibleData §2.1 (`l₀`), §3.1 (sparse sets of places),
§3.2 (the weights and the `b`-places, sparse for the primes up to `kt`, hence along the powers of `−p` for `p ≤ k`),
§3.3 (the sizes of the scales), §4.1 (the local prime sum `s_p(y, σ)` and its total `S_p`).

[ShortProof], `New/Derivatives/Sharpness/NearPairs` (`New.Data.notMem_bPlaces_of_two_partners`, `New.Data.IsNearPair`,
`New.Data.IsNearPair.inert_and_odd`, `New.Data.IsNearPair.exponent_unique`, `New.Data.IsNearPair.eq_and_eq_of_partner_eq`,
`New.Data.IsNearPair.end_ne_start`, `New.Data.lossFactorCount`, `New.Data.lossProduct`,
`New.Data.padicValNat_factorial_lossFactorCount_le`, `New.Data.padicValNat_factorial_le_add_lossProduct`,
`New.Data.x_pow_le_lossFactorCount`, `New.Data.padicValNat_factorial_add_add_le`, `New.Data.partnerMinSum`,
`New.Data.mul_sum_weight_sub_localPrimeSumTotal`, `New.Data.partnerMinSum_le`, `New.Data.error_le_padicValNat_lossProduct`)

### 5.5 The valuation bound for every prime

*Origin:* particular to this proof: for a tight frame of length `M` with a form of unit coefficients at `p`, and every
degree `l` near the weights, `v(l!) + val₁₂(l) ≤ S_p + 2Σ_τ v(B_τ(l_τ))`, at every prime `p`.

*Method of the formal proof:* three cases. At a split prime `S_p = 0` and 5.2 (c) on six copies suffices. At an inert
prime `p > k`, every place is coupled with its partner `−pτ` for `e = 1` (a bijection), `j_τ = min(⌊(l_τ − n♯)₊/p⌋, l_{−pτ})`
times; the theta product along the frame has the normal form with unit `λ_{e0}` (the frame divided by `π̄_M` is a
resolution integral above `p`, 2.6 (d)), 5.3 bounds six copies, and the other six supply the remaining degree at
valuation `≤ 0`. At a prime `p ≤ k` that does not split, the couplings follow the near pairs (5.4), the remaining degree is
supplied at the rate `γ_p` (5.2 (c)), and 5.4 (c), (d) compare with `S_p`; `d ≤ k`, so `p = d` falls here.

Let `D` be admissible data, `p` a prime, `w` a tight frame of length `M` with multiplicities `c_i`, and
`μ_i := ι_p(𝔣_E·conj(τ(w_i)))` its linear forms in the variables `z_τ`, `τ ∈ Φ`; suppose that `μ_{i₀}` has unit
coefficients for some `i₀`. Let `val_n` refer to `Θ := ∏_iθ(μ_iz)^{c_i}` for the CM curve `𝓔`. Let `l ∈ ℕ^Φ` with
`κ(τ) ≤ l_τ ≤ κ(τ) + x^{42}` at every `τ`. Then
`Σ_τ v(l_τ!) + val₁₂(l) ≤ S_p + 2·Σ_τ v(B_τ(l_τ))`.
Moreover: the vectors `w_i/π̄_M` with multiplicities `c_i` are a resolution of the identity, integral above every prime
that does not split in `K`; `ι_p(𝔣_Eπ_M)` is a unit at every such prime; `|π_M𝔱_E|² = M/Ω`; and at an inert `p`,
`val₆(ν) ≤ 0` for every `ν`.

**In standard terms.** As in the paragraph *In standard terms* of 4.10,
`Θ = exp(−(s₂/2)·Σ_i c_i·μ_i(z)²)·∏_iσ_{W,t}(μ_iz)^{c_i}` is a Gaussian times the product, along the frame, of
Weierstrass's function `σ_{W,t}` at the half-period `t` of `𝓔` (ThetaFunctionsAndUnitsOfCMLattices §6.2 (a)), and the
series of `𝒪[[y(μz)]]` that the definition of `val₁₂` (5.1) multiplies with `Θ` are functions on products of copies of
the formal group law of `y` (6.1 (a)), pulled back along the forms `μ_i`. So the bound says that one coefficient of
each of twelve products of such series with `Θ` can be chosen, of degrees adding up to `l`, with valuations adding up
to at most `S_p + 2·Σ_τ v(B_τ(l_τ)) − Σ_τ v(l_τ!)`. The rate `γ_p` of 5.2 that the method uses is read on the formal
group of the curve in 6.1.

*Needs:* 1.5, 2.6, 4.2, 4.3, 4.3a, 5.1, 5.2, 5.3, 5.4;
OneSidedPrimeSumBoundsAndAdmissibleData §3.2 (the data), §4.1 (the local prime sums `s_p` and their total `S_p`);
OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (a), (b) (`d ≤ k`).

[ShortProof], `New/Derivatives/Sharpness/Cases` (`New.Parameters.resolutionForms`, `New.Data.resolutionVectors`,
`New.Data.taylorScale`, `New.Data.norm_conj_piMBar_mul_jetScale_sq`, `New.Data.isResolution_resolutionVectors`,
`New.Data.isIntegralAbove_resolutionVectors`, `New.Data.norm_taylorScale`, `New.Data.leastValLE_six_zero_of_inert`,
`New.Data.exists_hasNormalForm_resolutionForms`, `New.Data.IsNearWeights`,
`New.Data.padicValNat_factorial_sub_min_le`, `New.Data.sum_padicValNat_factorial_le_add`,
`New.Data.gammaPrime_mul_degree_sub_le_localPrimeSumTotal_add`, `New.Data.isCouplingFamily_of_isNearPair`,
`New.Data.leastValLE_twelve_of_split`, `New.Data.leastValLE_twelve_of_lt`, `New.Data.leastValLE_six_of_isNearPair`,
`New.Data.leastValLE_twelve_localPrimeSumTotal_of_le`, `New.Data.leastValLE_twelve`)

### 5.6 Sharpness of the valuation bound

*Origin:* particular to this proof: for degrees near the weights, some coefficient of the jet series of an indicator
datum on `12 × 1` matrices has valuation at most `S_p + v_p(t)` at every prime `p`, for one number `t ≠ 0`
whose conjugates are bounded.

*Method of the formal proof:* (a) is 4.5 for `δ = π̄_M`, `a = Ω₀` and the frame `w`, with the monomial section
`θ^{c_i−3e_{b,i}}(yθ³)^{e_{b,i}}`, of degree `c_i`, at the frame index `i` in the copy `b`: at the scale `π_M𝔱_E` the
forms of 4.5 are the `μ_i`, so 4.5 (a) gives the product, and 4.5 (b), (c) give the integral values and the theta
function for `π_M𝔞₀^{12}`. For (b), Fourier inversion along this sublattice
(WeilRepresentationsOnBanachSpacesOfData §4.4 (c), (d)) expresses `M^{12f}F` through translates of the vacuum by points
`u` with `π̄_Mu` integral, with coefficients that are integral once multiplied by `vac(finVec(y))`; each of these
translates is a combination of the `Ψ_{𝔪,y₀}` over the classes `y₀` with root-of-unity coefficients, and the
ultrametric inequality, at a class `y₀` where `|ι_pL(Ψ_{𝔪,y₀})|` is largest, gives (b). (c) puts into (a) the twelve
series that 5.1 (c) gives for `val₁₂(l) ≤ r` (monomials of degree at most `|l|`, so `3e_{b,i} ≤ c_i`) and applies (b)
to `f ↦ c_vac^{12}·coeff_γ J(f)`. (d) follows from the bound of 4.6 (c) for the conjugates of `θ°` and the sizes of the
data. For (e), the frame is that of 4.3a, `t` is `M^{12f}·θ°(finVec(y))·∏_τB_τ(l_τ)²` at a point `y` with
`θ°(finVec(y)) ≠ 0` (4.6 (c)), and 5.5 bounds `val₁₂(l)`.

Let `D` be admissible data, `V₁₂ := Hom(E, E^{12})` with its standard form, `𝔪` a modulus of `E` (a nonzero ideal of
`𝒪_E` that no prime divides together with its complex conjugate) with ideal `(π_M)`,
and for `y₀ ∈ M_{12×1}(𝒪_E/𝔪)` let `Ψ_{𝔪,y₀} ∈ 𝒮(V₁₂)` be the *indicator datum*: the Gaussian at the infinite places,
the indicator of the class `y₀` at the places dividing `𝔪`, and the vacuum at the other finite places. Write
`J(f) := J_{π_M𝔱_E}(f)` for `f ∈ 𝒮(V₁₂)`, the jet series of 4.1, a series in the variables `z_{τ,b}` (`τ ∈ Φ`,
`b < 12`). In (a)–(c), `p` is a prime and `ι_p` is fixed.
(a) *Lifting.* For a tight frame `w` of length `M` with multiplicities `c_i`, its forms `μ_i` (5.5), and exponents
`e_{b,i}` with `3e_{b,i} ≤ c_i`, there is `F ∈ 𝒮(V₁₂)` with `p`-integral values `F(finVec(x))` at all
`x ∈ 𝔸_{E,f}^{12}`, whose theta function is a theta function for `π_M𝔞₀^{12}`, and with
`ι_p J(F) = ∏_{b<12} (∏_iy(μ_iz_b)^{e_{b,i}}·Θ(z_b))`.
(b) *Expansion.* For such `F`, every linear form `L` on `𝒮(V₁₂)` and every `y ∈ 𝔸_{E,f}^{12}`, there is `y₀` with
`v(ι_p L(Ψ_{𝔪,y₀})) ≤ v(ι_p(M^{12f}·L(F)·vac(finVec(y))))`.
(c) *Reduction to the curve.* If `c_i ≥ 3|l|` for all `i` and `val₁₂(l) ≤ r`, then for every `y` there are an exponent
`γ` on `Φ × 12` with `Σ_bγ_{τ,b} = l_τ` and a class `y₀` with
`v(ι_p(c_vac^{12}·coeff_γ J(Ψ_{𝔪,y₀}))) ≤ r + v(ι_p(M^{12f}·θ°(finVec(y))))`.
(d) *Size.* If `l_τ ≤ κ(τ) + x^{42}` for all `τ`, then
`|σ(M^{12f}·∏_τB_τ(l_τ)²·θ°(finVec(y)))| ≤ exp(f·m·b/k)` for every automorphism `σ` of `ℂ` and every
`y ∈ 𝔸_{E,f}^{12}`.
(e) *Sharpness.* For `l` with `κ(τ) ≤ l_τ ≤ κ(τ) + x^{42}` at every `τ` there is `t ∈ ℂ`, `t ≠ 0`, with
`|σ(t)| ≤ exp(f·m·b/k)` for every automorphism `σ` of `ℂ`, such that for every modulus `𝔪` with ideal `(π_M)`, every
prime `p` and every `ι_p` there are `γ` with `Σ_bγ_{τ,b} = l_τ` and `y₀` with
`v(ι_p(c_vac^{12}·∏_τ l_τ!·coeff_γ J(Ψ_{𝔪,y₀}))) ≤ S_p + v(ι_p(t))`.

**In standard terms.** The indicator datum is the datum modulo `𝔪` of the indicator of the class `y₀` with the Fock
vector of the constant polynomial, the image `ℐ_𝒳φ` of a Schwartz–Bruhat function `φ`
(WeilRepresentationsOnBanachSpacesOfData §10.4 (b)). In the notation of the paragraph *In standard terms* of 4.1,
`J(Ψ_{𝔪,y₀})` is the Taylor series at `0` of `z ↦ 𝔠_𝒳·exp(|z′|²/2)·ϑ_𝒳(ϱ_𝒳(z′)φ)` with `z′ = π_M𝔱_E·z`, the constant
`𝔠_𝒳` times the classical theta function of `φ`, made entire, at the scale `π_M𝔱_E` of the Fock coordinates; and (e)
bounds from above, by `S_p + v(ι_p(t))`, the valuation of `c_vac^{12}·∏_τ l_τ!` times one of its coefficients of
degree `l`, the constant `𝔠_𝒳` included. Its input on the curve is 5.5, which rests on the rate `γ_p` of 5.2, read on
the formal group law of `y` in 6.1.

*Needs:* 1.5, 4.3a, 4.5, 4.6, 5.1, 5.5; WeilRepresentationsOnBanachSpacesOfData §4.4 (Fourier inversion in the model of 4.1: for standard `V` of
rank `n`, `δ ∈ E` integral at every finite place with `δδ̄ = N ≠ 0`, and `F ∈ 𝒮(V)` whose theta function is a theta
function for `δ̄𝔞₀^n`, there are finitely many `y_i ∈ E^n` with `δy_i ∈ 𝔞₀^n`, a family of `N^{f·n}` vectors
`γ_j ∈ 𝔞₀^n` and numbers `c_i` such that `Σ_i c_i·ϱ(finVec(α^{−1}y_i))vac_V = N^{f·n}·F` and, for every `i`,
`c_i·vac_V = Σ_j ϱ_f(α^{−1}γ_j)ϱ(finVec(−α^{−1}y_i))F`; and
the integrality that it gives, for any `V`, `φ ∈ 𝒮(V)` and prime `p` with `ι_p`: if the values of `φ` at the points
`finVec(x)`, `x ∈ 𝔸_{E,f}^n`, are integral at `p` and `c·vac_V = Σ_j ϱ_f(a_j)ϱ(finVec(b))φ` for finitely many finite
adelic vectors `a_j` and one `b`, then the values of `c·vac_V` at the points `finVec(x)` are integral at `p`;
[ShortProof]
`Lib/Weil/Construction/FourierInversion.lean` (`New.Space.exists_fourier_coefficients`,
`New.Space.norm_mul_vacElem_le_one_of_eq_sum`)); OneSidedPrimeSumBoundsAndAdmissibleData §3.2 (the data), §3.3 (their size
relations), §4.1 (the total local prime sum `S_p`).

[ShortProof], `New/Derivatives/Sharpness/BoundAttained` (`New.copyEmbedding`, `New.copyExponent`,
`New.Data.twelveSpace`, `New.Data.twelveTaylor`, `New.Data.indicatorDatum`,
`New.Data.exists_integral_isThetaFunction_twelveTaylor_eq`, `New.Data.exists_norm_le_norm_indicatorDatum`,
`New.Data.exists_le_norm_coeff_indicatorDatum`, `New.Data.norm_map_mul_intVacuum_le`,
`New.Data.exists_rpow_neg_localPrimeSumTotal_le_norm_coeff`)

## Layer 6: Comparison with the standard theory

The objects that this roadmap takes from ThetaFunctionsAndUnitsOfCMLattices and
WeilRepresentationsOnBanachSpacesOfData are compared with the standard theory in those roadmaps. In
ThetaFunctionsAndUnitsOfCMLattices: the reduced theta function `σ` with Weierstrass's sigma function (§6.1),
the theta function `θ` of a CM lattice with Weierstrass's function at a half-period and the curve
`y² + a₁xy = x³ + x` with the Weierstrass model (§6.2), the heights of the formal group of the curve with supersingular
reduction and Deuring's criterion (§6.4), complex multiplication with the main theorem and the Artin map (§6.5), and
the Chowla–Selberg formula with a unit with the classical formula (§6.6). In that roadmap the ring `𝒪[[y]]`, its group
law and the formal parameter `T` are the functions, the law and a parameter of the formal group law of the curve
`y² + a₁xy = x³ + x` in the parameter `y`, in the sections that introduce them (its §§1.4, 3.2, 3.6, 4.3). In
WeilRepresentationsOnBanachSpacesOfData: the model `𝒮(V)`, its vacuum and its Heisenberg operators with the
Schrödinger model, its Schwartz–Bruhat functions and its vacuum vector (§10.1, §10.2), the theta
functional with the theta distribution, of which it is a multiple by a constant of absolute value `1` that is not
determined there (§10.6), and the Weil operators with the global Weil representation attached to a splitting character
(§10.7). The sections of this roadmap that other roadmaps use read their statements through those comparisons in their
paragraphs *In standard terms* (2.1, 4.1, 4.2, 4.6, 4.7, 4.8, 4.10, 4.11, 5.5, 5.6). This layer states what is
particular to this roadmap: the rate `γ_p` of 5.2 as a statement about the invariant derivatives of functions on the
formal group of the curve over `𝒪`, through the formal group law of the coordinate `y` (6.1). The route does not use
this layer.

### 6.1 The formal group law of `y` and the rate `γ_p`

*Origin:* comparison of 5.2 with the divisibility of the invariant derivatives of functions on a formal group, the
subject of Katz (1981) named in 5.2; not part of the formal proof.

*Method:* (a) ThetaFunctionsAndUnitsOfCMLattices §1.4 defines `Ê^y_C` as the change of coordinate by `𝔶_C` of the
formal group law `Ê_C` of the curve, a formal group law over `ℤ[a₁]`; its §1.4 (g) gives
`y(z₀ + z₁) = Ê^y_C(y(z₀), y(z₁))`, that `y` is the exponential of `Ê^y_C` and that substitution of `y` carries its
invariant derivation to `d/dz`; its §3.2 (c) gives the integrality at `ι_p` and that `d/dz` maps `𝒪[[y]]` into itself.
Substituting `y(z₀), y(z₁)` for the variables is injective on series over `ℂ_p`, because `y = z + O(z²)` has a
compositional inverse; so `F_y` is the only series with this identity, and `F_y(Y₀, Y₁) = F_y(Y₁, Y₀)` follows from
the commutativity of the addition of `z₀` and `z₁`. (b) The upper bound is
5.2 (a). For the lower bound, `h^{(n)}` lies in `𝒪[[y]]` and the constant term of a series of `𝒪[[y]]` is integral
(ThetaFunctionsAndUnitsOfCMLattices §3.2 (a), (b)), so `v(h^{(n)}(0)) ≥ 0`; and ThetaFunctionsAndUnitsOfCMLattices
§4.3 (f), for some `ϖ′` with `v(ϖ′) = ρ_p`, makes `h(ϖ′z)` integral, so `v(coeff_n(h)) ≥ −n·ρ_p`; Legendre's bound
`v(n!) ≥ n/(p − 1) − ⌊log_p max(n, 1)⌋ − 1` and `γ_p = 1/(p − 1) − ρ_p` (2.1) give
`v(n!·coeff_n(h)) ≥ n·γ_p − ⌊log_p max(n, 1)⌋ − 1`. (c)
ThetaFunctionsAndUnitsOfCMLattices §3.2 (c) gives `𝒪[[ξ̂]] = 𝒪[[y]]` and the integrality of `𝔶_C` and of its
compositional inverse. By §1.4 (g) of that roadmap `log_{Ê_C}(ξ̂) = z`, so substituting `ξ̂` for
`ξ` carries the invariant derivation of `Ê_C`, the one dual to the expansion of `dx/(2y + a₁x)` (its §1.4 (g)), to
`d/dz`, and the series of `𝒪[[ξ]]` onto those of `𝒪[[y]]`; then (b) applies. The heights are its §4.3 (h) and the
reduction is its §6.4 (d).

Let `C` be a CM lattice, `p` a prime and `ι_p` fixed, and read `y` in `ℂ_p[[z]]`.

- (a) *The formal group law of `y`.* Let `F_y ∈ 𝒪[[Y₀, Y₁]]` be the formal group law `Ê^y_C` of
  ThetaFunctionsAndUnitsOfCMLattices §1.4 read through `ι_p` (its §3.2 (c)). It is commutative and is the only series
  over `ℂ_p` with `y(z₀ + z₁) = F_y(y(z₀), y(z₁))`; `z ↦ y(z)` is its exponential over `ℂ_p`, its ring of functions
  `𝒪[[Y]]` is `𝒪[[y]]` through `G ↦ G(y)`, and its invariant derivation `(∂F_y/∂Y₀)(0, Y)·d/dY` (Tau Ceti
  `FormalGroup.invariantDerivation` of `F_y`, a Mathlib `FormalGroup` over `𝒪`) is `d/dz` (§1.4 (g) and §3.2 (c) of
  that roadmap). So `z`, as a series in `y`, is its logarithm, `dz` is its invariant differential with derivative `1`
  at the origin, and the `n`-th invariant derivative of `h ∈ 𝒪[[y]]` at the origin is `h^{(n)}(0) = n!·coeff_n(h)`
  (Tau Ceti `FormalGroup.constantCoeff_iterate_invariantDerivation`).
- (b) *The rate `γ_p`.* For every `n ≥ 0`, every `h ∈ 𝒪[[y]]` has
  `v(h^{(n)}(0)) ≥ max(0, n·γ_p − ⌊log_p max(n, 1)⌋ − 1)`, and some `h ∈ 𝒪[[y]]` has `v(h^{(n)}(0)) ≤ n·γ_p`.
- (c) *On the curve.* By ThetaFunctionsAndUnitsOfCMLattices §1.4, `F_y` is the formal group law of the curve
  `W_C : y² + a₁xy = x³ + x`, formed at its origin in the parameter `ξ = −x/y` and written in the parameter
  `Q ↦ y(Q + (0, 0))`, the coordinate `y` translated by the point `(0, 0)` of order two; the series `𝔶_C` of that
  section is an isomorphism over `𝒪` (its §3.2 (c)), with linear coefficient `1`, from the formal group law `Ê_C` of
  `W_C` in the parameter `ξ` (Tau Ceti `WeierstrassCurve.formalGroup` of `W_C`, as in that section) onto `F_y`. Along
  the uniformisation, `ξ` becomes the Taylor series `ξ̂` of `x/(y + a₁x)` and `𝒪[[ξ̂]] = 𝒪[[y]]` (§1.4 (g), §3.2 (c)
  and §6.4 (a) of that roadmap), and the invariant differential `dx/(2y + a₁x)` of `W_C` becomes `dz` (its §1.4 (g)).
  So (b) holds on the formal group of `W_C` over `𝒪` at its origin: for every `n ≥ 0`, the least valuation of the
  `n`-th derivatives at the origin of the series of `𝒪[[ξ]]`, for the invariant derivation dual to `dx/(2y + a₁x)`,
  lies between `max(0, n·γ_p − ⌊log_p max(n, 1)⌋ − 1)` and `n·γ_p`. The reduction of `W_C` through `ι_p` is an
  elliptic curve whose formal group has height one if `p` splits in `K` and two otherwise (its §4.3 (h)), ordinary if
  `p` splits in `K` and supersingular otherwise (its §6.4 (d)).

So, up to `⌊log_p max(n, 1)⌋ + 1`, `n·γ_p` is the divisibility of the `n`-th invariant derivatives at the origin of
the functions on the formal group of the curve over `𝒪`, at every prime `p` and for every `ι_p`. At the primes of
supersingular reduction the formal group has height two, and `γ_p = p/(p² − 1)` for `p` inert in `K`,
`γ_p = 1/(2d − 2)` for `p = d` (2.1). At the primes of ordinary reduction, those that split in `K`, among them `2`,
`3` and the other primes dividing `q₀`, the formal group has height one and `γ_p = 0`: the least valuation is `0` for
every `n`.

*Needs:* 2.1, 5.2; ThetaFunctionsAndUnitsOfCMLattices §1.4 (g) (the formal group law `Ê^y_C` over `ℤ[a₁]`, the change
of coordinate by `𝔶_C` of the formal group law `Ê_C` of `W_C`; `log_{Ê_C}(ξ̂) = z`; `y` is the exponential of
`Ê^y_C`, `y(z₀ + z₁) = Ê^y_C(y(z₀), y(z₁))`, substitution of `y` carries the invariant derivation of `Ê^y_C` to
`d/dz`, and the invariant differential of `Ê_C` is the expansion of `dx/(2y + a₁x)`), §3.2 (for a CM lattice and `d` a
prime `≡ 7 (mod 8)`: `y = z + O(z²)`, the map `G ↦ G(y)` is injective, the constant term of a series of `𝒪[[y]]` is
integral, and `d/dz` maps `𝒪[[y]]` into itself; by (c), `Ê^y_C`, `𝔶_C` and its inverse are integral at `ι_p` and
`𝒪[[y]] = 𝒪[[ξ̂]]`), §4.3 (f), (h) (`h(ϖ′z)` is integral for every `h ∈ 𝒪[[y]]` and every `ϖ′ ∈ ℂ_p` with
`|ϖ′| ≤ p^{−ρ_p}`; the formal group of the reduction of `W_C` has height one if `p` splits in `K` and two otherwise),
§6.4 (a), (d) (`ξ̂` is the expansion along the uniformisation of the parameter `−x/y`; the reduction of `W_C` is an
elliptic curve, supersingular exactly at the primes that do not split in `K`);
TaylorBoundsAndDepthsOnHeightTwoFormalGroups §4.1 (Legendre's bound
`v_p(κ!) ≥ |κ|/(p − 1) − #ι·(⌊log_p max(|κ|, 1)⌋ + 1)`, the sharper form of (e)); Tau Ceti
`FormalGroup.invariantDerivation`, `FormalGroup.derivative_subst_exp`,
`FormalGroup.constantCoeff_iterate_invariantDerivation`, `WeierstrassCurve.formalGroup`.

## Downstream consumers

- OneSidedPrimeSumBoundsAndAdmissibleData §3.1 takes the different of `E` (1.1) and the constant of the bound for the
  integral vacuum (4.6 (b)); its §3.3 takes the size of the different at the infinite places (1.7 (a)) and 1.1 (c), and
  states the bounds for admissible data that follow; its
  §3.4 takes the splitting character (1.4), the chosen places and the residue characters `ω` (1.5) and the characters
  `χ₀`, `χ_M` (1.6).
- ThetaLiftChainsAndTheSeesawIdentity takes the Weil data (1.4), the scale `𝔱_E` (4.2), the integral vacuum (4.6),
  standard data (4.8), the integrality and the divisibility of their jets (4.10, 4.11), and the predicted divisibility
  `D_p(κ)` (3.1).
- CompositeThetaLiftsAndShortForms takes the numbers at a prime (2.1), `D_p(κ)` (3.1), standard data (4.8) and the
  divisibility of their jets (4.11).
- NormsOfThetaLiftsAndExchangeIdentities takes 1.1, 1.4–1.6, the Weil model (4.1), the scale (4.2), the integral vacuum
  (4.6), the conjugates of jets (4.7), the integrality of jets (4.10) and the valuation bound with its sharpness (5.5,
  5.6).
- DeterminantsOfThetaLiftChains, SecondMomentsOfPoincareSeries, RemainingAndMainTermsOfSecondMoments,
  CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists take the field arithmetic of Layer 1: the
  different (1.1), the Weil data (1.4), the chosen places (1.5) and the pairs (1.6).

## Scope and ownership

### Owned here

- the arithmetic of `E = K(ζ)` beyond OneSidedPrimeSumBoundsAndAdmissibleData §2.3: its integers and different, the
  decomposition of primes, its Weil data, the chosen places with the residue characters `ω`, the characters `χ₀`,
  `χ_M` and the pairs, and the size of the different at the infinite places (Layer 1);
- CM lattices in the normalisation of 2.1, the numbers `π_p`, `q_p`, `ρ_p`, `γ_p` and the sets `I_p°`, `I_p` at a prime,
  the Frobenius congruence, the exponent of `θ` on one curve, couplings and the normal form, resolutions of the
  identity and the normal form of products of copies of `θ` (Layer 2);
- products of minors, the predicted divisibility `D_p(κ)`, the change of directions, the count, and the passage from
  Schur matrices to products of minors (Layer 3);
- the Weil model of a hermitian space over `E` as used by the family, tight frames, the scale `𝔱_E`, jet series, the
  integral vacuum, standard data, and the integrality and divisibility of their jets (Layer 4);
- least valuations of products of copies and the sharpness of the valuation bound (Layer 5);
- the rate `γ_p` for the invariant derivatives of the functions of the formal group law of `y` (Layer 6).

### Not owned here

- the parameters, the field `E` with its places, the admissible data and their sizes, the constant `C_P`, and the local
  prime sums `s_p` with their total `S_p`: OneSidedPrimeSumBoundsAndAdmissibleData §§2.1–2.3, 3.1–3.3, 4.1;
- the Schur matrices of families of matrices, and the bases of products of minors of dual Weyl modules over every
  commutative ring, among them the standard bideterminants: IntegralRepresentationsOfGeneralLinearGroups
  §§1.1 (f), 1.2 (d), (f), 1.3 (a);
- Legendre's bound for the valuation of a factorial, and the integrality of the exponential of a series whose
  coefficients have valuation at least `1/(p − 1)`: TaylorBoundsAndDepthsOnHeightTwoFormalGroups §4.1;
- the Chowla–Selberg formula, as a class mean and with a unit: ThetaFunctionsAndUnitsOfCMLattices §§5.4, 5.5 (its
  class-mean form is the case `D = d` of ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5 (a));
- the formal group law of the curve in the parameter `y`, its exponential `y`, its invariant derivation `d/dz`, its ring
  of functions `𝒪[[y]]` and its parameter `T`: ThetaFunctionsAndUnitsOfCMLattices §§1.4, 3.2, 3.6, 4.3; the comparison
  of its heights with supersingular reduction: its §6.4;
- the comparison of the reduced theta function `σ`, the theta function `θ` of a CM lattice, complex multiplication and
  the Chowla–Selberg formula with a unit with the standard theory: ThetaFunctionsAndUnitsOfCMLattices Layer 6
  (Comparison with the standard theory); the comparison of
  the model `𝒮(V)`, its vacuum and its theta functional with the Schrödinger model and the theta distribution:
  WeilRepresentationsOnBanachSpacesOfData Layer 10 (Comparison with the standard theory);
- the results named `ShortGRH background (…)` on the *Needs:* lines, which [ShortProof] proves in its folder `src/Lib`
  (the exponential of a power series over `ℂ_p` with its additivity and its divisibility and root criteria, and the
  integrability of `exp(C‖w‖ − |w|²/2)`): each names the form used and the declaration of [ShortProof], and is not a
  target of this roadmap.

## Exact supplier contracts

### From OneSidedPrimeSumBoundsAndAdmissibleData

§2.1 (the parameters `q₀`, `d`, the numbers `l₀`, `q₁`, `q₂`, and that the primes dividing `q₁` split in `K`); §2.2 (the
field `E`, the group `Φ` of its infinite places, the place `[ν]` of an integer, written `u(ν)` here, and `rd_E`); §3.1
(sparse sets of places and the constant `C_P`, of which 1.7 (a) uses the cyclotomic term); §3.2 (admissible data: the
scales, the ranks, the weights, the `b`-places, the level primes and `π̄_M`); §3.3 (their sizes: (a), (b) for `d ≤ k`,
(c) for `x^{10} ≤ |δ_E|_v`, (e) for `p_i ≡ 1 (mod q₁d)` and `q₂² | p_i − 1`); §4.1 (the local prime sum `s_p(y, σ)`
and its total `S_p`).

### From other roadmaps

IntegralRepresentationsOfGeneralLinearGroups §1.1 (f), §1.3 (a) (the Schur matrix `S_κ(z)` and the expansion
`b′_{i′}(zy) = Σ_i S_κ(z)_{i′,i}·b_i(y)·Det_κ(y)`; used in 3.4); its §1.2 (d), (f) (the products of minors of the chosen
standard fillings, or of the semistandard ones (the standard bideterminants), times powers of the determinants are a
basis of the semi-invariants of their weight over every commutative ring; used in 3.4 over the residue field of `𝒪`);
TaylorBoundsAndDepthsOnHeightTwoFormalGroups §4.1 (`v_p(κ!) ≥ |κ|/(p − 1) − #ι·(⌊log_p max(|κ|, 1)⌋ + 1)`; used in 3.3;
and (c) at radius `0` in its form up to `κ`: the coefficients of `exp(B)` up to `κ` are integral when `B(0) = 0` and
those of `B` up to `κ` have valuation at least `1/(p − 1)`; used in 2.4).

## References

- [ShortProof] The shorter Lean formalization of the Riemann hypothesis and of the Riemann hypothesis for Dirichlet
  L-functions: the folder `grh` of github.com/lsernau/grh-lean at commit `72fead1`; paths are relative to its directory
  `src/`. It is the reference of every target whose origin is particular to this proof.
- K. Bannai, S. Kobayashi, *Algebraic theta functions and the p-adic interpolation of Eisenstein–Kronecker numbers*,
  Duke Math. J. 153 (2010), 229–295: integral expansions of theta functions of CM elliptic curves at ordinary primes
  (2.3, and the integrality of sections used in 4.5).
- K. Bannai, S. Kobayashi, S. Yasuda, *The radius of convergence of the p-adic sigma function*, Math. Z. 286 (2017),
  751–781: the sigma function at supersingular primes (2.3).
- S. Chowla, A. Selberg, *On Epstein's zeta-function*, J. reine angew. Math. 227 (1967), 86–110: 4.2.
- N. M. Katz, *Divisibilities, congruences, and Cartier duality*, J. Fac. Sci. Univ. Tokyo Sect. IA Math. 28 (1981),
  667–678: 5.2, 6.1.
- J. Lubin, J. Tate, *Formal complex multiplication in local fields*, Ann. of Math. 81 (1965), 380–387: the formal
  parameter and its scaling (2.1, 2.3).
- J. Neukirch, *Algebraic Number Theory*, Springer (1999): Chapter I §§9, 10 and Chapter III §2 (1.1–1.3).
- G. Shimura, *Introduction to the arithmetic theory of automorphic functions*, Princeton University Press (1971),
  Theorem 5.4: the main theorem of complex multiplication (4.7: the section without the reciprocity law; its paragraph
  *In standard terms* with it, through ThetaFunctionsAndUnitsOfCMLattices §6.5).
- J. H. Silverman, *The Arithmetic of Elliptic Curves*, Springer, Chapters IV and VI: formal groups and the sigma
  function (2.1).
- A. Weil, *On a certain type of characters of the idèle-class group of an algebraic number-field*, Proceedings of the
  international symposium on algebraic number theory, Tokyo and Nikko 1955, Science Council of Japan (1956), 1–7: 1.6.

The sources other than Neukirch and Weil are those named in the heads of the files of [ShortProof] that this roadmap
covers; its `REFERENCES.md` says which citations were compared with their sources.
