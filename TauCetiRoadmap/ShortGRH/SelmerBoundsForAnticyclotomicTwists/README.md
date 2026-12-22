# Roadmap: Selmer bounds for anticyclotomic twists

**Summary.** The argument proves a one-sided bound for a sum over primes, and that bound gives a half-plane free of zeros. The bound
comes from comparing an upper and a lower bound for the covolume of a lattice of theta lifts. The lower bound needs, at
each prime `ℓ`, that the orthogonal projection of integral forms onto the lifts has small `ℓ`-adic denominators. By
Ribet's method (CongruencesOfTwistedThetaLifts) such a denominator is bounded by three kinds of quantities: lengths of
Selmer groups of twisted main summands, a local loss at the places above `ℓ`, and valuations of ratios of twisted to
untwisted Hecke `L`-values. This roadmap bounds all three.

It proves two things. First, for finitely many `ℓ`-adic representations of main-summand type there is one tame
anticyclotomic character `τ` of `U(1)` such that every power `τ^j`, `1 ≤ j ≤ m`, has small ramification, makes all the
twisted Selmer groups short, and keeps the ratios of `L`-values barely divisible by `ℓ` (Layers 1, 2 and 5). These
Selmer groups are the Bloch–Kato Selmer groups of the twisted lattices with divisible coefficients, relaxed at the
places above the level primes `p₀`, `p₁` that do not lie above `ℓ` and at the places where the twist ramifies. The
route bounds them modulo `ℓ^M`, where an inertial element that acts by a scalar `ζ` with `ζ − 1` a unit gives each
class a value at every element of the Galois group. Auxiliary primes are added one at a time, each with a tie: a local
condition that relates the value of a class at a tame generator to its value at a Frobenius element (the descent).
All twists are then written as one system of equations over a polynomial ring. Restricting to a line and specialising at
roots of unity of `ℓ`-power order gives the twist. The `L`-values enter through Stickelberger systems: integral elements
of group rings of class groups of `U(1)` with Euler-factor norm relations. Second, at a place above `ℓ`, it bounds the
length of the Bloch–Kato group `H¹_f` of the dual of a summand modulo the classes whose reductions modulo each power of
`ℓ` have zero local Tate cup product with those of `H¹_f` of every lattice of a class, under every pairing that is
equivariant modulo that power; the lattices of the class have Hodge–Tate jumps in windows near `0` and near large
weights (Layers 3 and 4). Pairings that are equivariant integrally contribute nothing, by the orthogonality of the
Bloch–Kato conditions. The bound is explicit, linear in the rank of the lattice and uniform in `ℓ`; the power of `ℓ`
that makes the cup products vanish does not depend on the rank in the essential cases. The proof uses Breuil–Kisin
modules over Kummer charts: for a lattice `L`, the Breuil–Kisin module of `L` restricted to the subgroup of the chart,
in the sense of CrystallineRepresentationsAndKisinModules §5.6, and its localisation (3.3a). Both are submodules of
`W(ℂ_p^♭) ⊗ L`, and §5.8 there characterises the first as the elements of its `A_inf`-span on which every equivariant
`A_inf`-linear map to `B_dR` takes values in the value field of the chart.

The statements are on the standard objects: Selmer groups of classes in continuous Galois cohomology, with the
Bloch–Kato conditions above `ℓ`, and the Bloch–Kato groups `H¹_f` of lattices at a place above `ℓ`, with the local
Tate pairing. Ties, dual defects and classes of lattices are the route's own notions, defined on these objects. Layer
6 states the facts about cocycles that the proofs use: which cocycles represent the classes of a Selmer group, how
linear relations on cocycles cut out the Bloch–Kato conditions, and how cup products of cocycles compute the local
Tate pairing; and it compares the classes of lattices, given by sets of allowed Hodge–Tate jumps and by polynomials
that kill inertia, with the inertial types of potentially crystalline representations. The comparison of
crystalline representations, Hodge–Tate jumps and the linear Frobenius with Fontaine's theory, on which Layers 3 and
6 rest, is that of CrystallineRepresentationsAndKisinModules.

## Conventions and notation

The data of the argument are those of OneSidedPrimeSumBoundsAndAdmissibleData §2.1 (the parameters), §2.2 (the field and
its infinite places), §3.2 (admissible data: ranks, weights, places, level), §3.3 (sizes) and §3.4 (tame characters and
twists); the letters below follow it, except where the table says otherwise. Layers 1–3 and 6 do not use the data:
they hold for
any CM field and any prime, and there letters such as `M`, `N`, `m`, `r`, `b`, `d`, `K` have the meaning given in the
section that uses them. Sections 4.1, 4.2, 4.6, 4.8 (b) and Layer 5 are stated on the data; 4.3–4.5, 4.7 and
4.8 (a) are general statements about lattices over a local Galois group, placed in Layer 4 because the local loss is
their use.

**Galois groups and cohomology.** `Ω` is an algebraic closure of `ℚ`, and every number field is a subfield of `Ω`. For a
CM field `E`, `G_E = Gal(Ω/E)`, `c` is a fixed complex conjugation, `g^c = cgc`, and `g^{−c} = (g^c)^{−1}`. For a finite
place `v` of `E`, `D_v` and `I_v` are the decomposition and inertia groups of a chosen place of `Ω` above `v`. A
*Frobenius element* at a place `A` of `Ω` above `v` stabilises `A` and acts on residues as `x ↦ x^{Nv}`. A *tame
generator* is a chosen element of `I_v` that multiplies some `n`-th root of some uniformiser by a primitive `n`-th root
of unity, for every `n` prime to `v`. `[g, h] = g h g^{−1} h^{−1}`. A matrix representation `ρ : G_E → M_n(O)` acts on
`B^n` for every `O`-module `B`. When every element of `Bⁿ` is fixed by an open subgroup of `G_E` (as for `B = O/a`,
`a ≠ 0`, or `B = Frac(O)/O`, when the reductions of `ρ` modulo every `ℓ^M` are locally constant), `Bⁿ` is a discrete
`G_E`-module, `H^i(E, Bⁿ)` is its continuous cohomology (ProfiniteCohomology §2.1), and `H^i(E_v, Bⁿ)` is that of the
decomposition group `D_v`, the absolute Galois group of `E_v` (IdelicReciprocityCountsAndCyclotomicClassGroups §1.3);
for the lattice `Oⁿ`, with the continuous action given by such a `ρ`, `H^i(E_v, Oⁿ)` is the continuous cohomology of
`D_v` with coefficients in the compact module `Oⁿ` (ArithmeticGaloisDuality §R02.1.3). Unramified classes, local
conditions (`O`-submodules of `H¹(E_v, Bⁿ)`), Selmer structures and their Selmer groups are those of
GaloisRepresentationsOfUnitaryEigenforms §9.2. In this roadmap a *Selmer structure* `F` is one whose set of places of
allowed ramification is finite and contains the places above `ℓ` and those at which the action is ramified; `Σ(F)`
consists of these places, of the finitely many places that carry a local condition, and of the infinite places; a place
of allowed ramification with no assigned condition has the *relaxed* condition (everything); and `H¹_F(E, Bⁿ)` is the
Selmer group of `F`: the classes unramified outside `Σ(F)` whose restriction at each place of `Σ(F)` lies in the local
condition (SelmerIwasawaCohomology §§2.9, 2.13). At a place that carries a local condition and is not a place of allowed
ramification, the local condition is taken inside the unramified classes. For a class `x` and `g` in the group,
`ev_g(x) ∈ Bⁿ/(ρ(g) − 1)Bⁿ` is the common image of `z(g)` for the cocycles `z` of `x`
(IdelicReciprocityCountsAndCyclotomicClassGroups §3.1 (1)); it is written `x(g) ∈ Bⁿ` when `ρ(g) = 1` on `Bⁿ`. For
`g, h` in the group, the *joint value* `ev_{g,h}(x)` is the common image of `(z(g), z(h))` in
`(Bⁿ ⊕ Bⁿ)/{((ρ(g) − 1)b, (ρ(h) − 1)b) : b ∈ Bⁿ}`. Statements count classes; where a proof counts cocycles, the count is
derived from that of the classes (ProfiniteCohomology §2.1, *Cocycle counts from class counts*).

**Frobenius elements, the cyclotomic character and Hodge–Tate jumps.** Frobenius elements in this roadmap are
arithmetic, as just defined; CongruencesOfTwistedThetaLifts uses the inverse, the geometric Frobenius element, and says
so where it matters. The `ℓ`-adic cyclotomic character is written `χ` here (1.1); CongruencesOfTwistedThetaLifts writes
`cyc` for it and `χ` for its inverse. The sign of Hodge–Tate jumps is the one of 3.1: the jump `u` is counted by the
semilinear maps `f` with `f(gx) = χ(g)^{−u}·g(f(x))`, so the cyclotomic character has the jump `−1` and its inverse the
jump `1`. Both roadmaps use this sign.

**Characters for a modulus.** For sets `S`, `Q` of finite places of `E`, a homomorphism `χ` from `G_E` to a
commutative monoid is a *character for `Q` relative to `S`* if it is locally constant and `χ(Art x) = η(x/x̄)` for a
character `η` of the finite ideles that is trivial on `E^×` and on the ideles that are units off `S ∪ S̄` and `≡ 1`
at the places of `Q ∖ (S ∪ S̄)`: the condition *comes from `U(1)`* of GaloisRepresentationsOfUnitaryEigenforms §9.2
for `S` and `I = Q`. Such a `χ` is anticyclotomic, unramified outside `Q ∪ Q̄`, and trivial on the decomposition
groups above `S` (IdelicReciprocityCountsAndCyclotomicClassGroups §7.4 (a)–(c)). "A character for `Q`" means
relative to the places above `ℓ`.

**Coefficients, lengths, valuations.** `ℓ` is a prime. A *coefficient ring* is the ring of integers `O` of a finite Galois
extension of `ℚ_ℓ` inside `ℚ̄_ℓ`, with residue field `k_O`. "For all large `O`" means for all coefficient rings containing a
given one. `len_O` is the length over `O`, possibly infinite. `len_ℓ = len_O / len_O(O/ℓ)` is the normalised length, so
that `O/ℓ` has length `1`. `len(X/Y)` for submodules `X, Y` means `len(X/(X ∩ Y))`. `v_O` is the normalised valuation of
`O`. For a prime `p`, `ℚ̄_p` is an algebraic closure of `ℚ_p`, `ℂ_p` its completion and `G_{ℚ_p} = Gal(ℚ̄_p/ℚ_p)`;
`G_ℓ = G_{ℚ_ℓ}`. `|·|` on `ℚ̄_ℓ` is the absolute value that extends that of `ℚ_ℓ`, with `|ℓ| = 1/ℓ`: the norm of
Mathlib's `PadicAlgCl ℓ` (`PadicAlgCl.norm_extends`); on `ℂ`, `|·|` is the usual absolute value. `v` on `ℚ̄_ℓ` is the
`ℓ`-adic valuation `v(x) = −log_ℓ |x|`, so `v(ℓ) = 1` and `v(0) = ∞`. `ℤ̄_ℓ` is the ring of integral elements of
`ℚ̄_ℓ`. [ShortProof] uses `max(v, 0)`, which agrees with `v` on `ℤ̄_ℓ`; every statement here applies `v` to elements
of `ℤ̄_ℓ`, bounds it above by a nonnegative number or bounds it below by a positive number, and in each of these cases
the two valuations give the same statement. For rational `ρ ≥ 0` the *Gauss valuation* of a polynomial
`g = Σ_i y_i Y^i` over `ℤ̄_ℓ` is `v_ρ(g) = −log_ℓ` of its Gauss norm at `c = ℓ^{−ρ}`, the largest `|y_i|·c^i`
(Mathlib's `Polynomial.gaussNorm` for `|·|` and `c`), with `v_ρ(0) = ∞`; so `v_ρ(g) = min_i (v(y_i) + ρi)`, and
`v_ρ` is additive on products (`Polynomial.gaussNorm_mul`, for a nonarchimedean absolute value and `c > 0`).
`ι : ℂ ≅ ℚ̄_ℓ` is a fixed isomorphism when `ℓ`-adic avatars or `ℓ`-adic sizes of complex numbers occur.

| Symbol | Meaning |
|---|---|
| `E` | a CM field in `Ω` (in Layers 4–5 the field of the data, `E = K(ζ)` with `K = ℚ(√−d)`) |
| `S₀`, `g₀` | a finite set of finite places, and an element of `G_E` inertial at a place of `S₀` not above `ℓ` |
| `T = (ρ, S_T, (L_w), γ_*, ζ_*)` | a Selmer datum (1.1) |
| `𝓛_w(B)` | the local condition of a Selmer datum at `w ∣ ℓ` with coefficients `B` (1.1) |
| `β_T` | the number of a Selmer datum: global term plus local terms (1.1) |
| `H_T` | the group generated by all `[g, γ_*]` and `[g, γ_*^c]` (1.1) |
| `J`, `P₀` | a set of tied primes and its first prime (1.1) |
| `φ_v`, `γ_v`, `λ_v`, `s_v(i)` | Frobenius element, tame generator, character to `ℤ/ℓ^N` and slopes at `v ∈ J` |
| `ψ_X`, `Sel(x)` | the polynomial twist `∏_j(1 + X_j)^{h_j}` and the Selmer group of the twist at a point `x` (2.1) |
| `Θ_Q`, `ϑ`, `β_Y` | the elements, the character and the number of a Stickelberger system `Y` (2.3) |
| `Cl_Q` | norm-one finite ideles modulo `E^×` and the units `≡ 1` at `Q` (2.3) |
| `v_ρ` | Gauss valuation `v_ρ(Σ_i y_i Y^i) = min_i (v(y_i) + ρ i)`, from Mathlib's `Polynomial.gaussNorm` |
| `Γ`, `j` | a group with a homomorphism `j : Γ → G_{ℚ_p}` of open image (Layer 3) |
| `H¹_f(K_Γ, X)`, `H¹_f(K_Γ, X_B)` | the Bloch–Kato condition on a lattice `X` and on `X ⊗ O/a`, `X ⊗ Frac(O)/O` (3.1; 4.1 and Layer 6) |
| `H¹_{f,S}(E, Bⁿ)` | the Bloch–Kato Selmer group relaxed at the places of `S` not above `ℓ` (6.1) |
| `𝒞(F, K, U)` | a class of lattices: admissibility, allowed jumps, polynomials killing inertia (3.1) |
| `H¹_f(K_Γ, L)^{⊥𝒬}`, `δ_𝒬(L)` | the cup-orthogonal classes and the dual defect (3.1) |
| `k`, `e`, `f`, `d` | a Kummer chart, its ramification index, residue degree and `d = 0` if `e = 1`, `v_p(e) + 1` otherwise (3.2) |
| `m`, `r`, `k_D`, `t` | the number of lifts, the rank, `k_D = r + 1 − m`, `t = 5r` (OneSidedPrimeSumBoundsAndAdmissibleData §3.2, there `k` for `k_D`) |
| `b`, `G_off` | the weight at the b-places, and the weight `a/x₁` at the other places (OneSidedPrimeSumBoundsAndAdmissibleData §3.2, the weight `κ`) |
| `h₂`, `Δ` | half the gap, `h₂ = r^8`, and the gap `Δ = 2h₂` (OneSidedPrimeSumBoundsAndAdmissibleData §3.2, there `Δ/2` for `h₂`) |
| `w_j(σ)` | the weight of the `j`-th lift at the infinite place of `σ` (OneSidedPrimeSumBoundsAndAdmissibleData §3.2, there `κ_j`) |
| `p₀`, `p₁`, `M`, `N` | the two level primes, `M = p₀p₁`, and the level (OneSidedPrimeSumBoundsAndAdmissibleData §3.2) |
| `f_D` | the number of infinite places of `E` (OneSidedPrimeSumBoundsAndAdmissibleData §2.2, there `f`) |
| chosen places | the places dividing the fixed element `π_M` of `E` (DivisibilityOfThetaDerivatives §1.5) |
| bad places | the places dividing `ℓ p₀ p₁ N` (CongruencesOfTwistedThetaLifts §1.1, which fixes the notion of its Conventions) |
| `n_GL` | the order of `∏ GL_{rt}` over the residue fields of the chosen places (so named in the Conventions of CongruencesOfTwistedThetaLifts; the product occurs in ThetaLiftChainsAndTheSeesawIdentity §2.10 (b)) |
| `e'_ℓ` | `(4f_D + 3) r v_ℓ(n_GL) + 2^{−ℓ}` (CongruencesOfTwistedThetaLifts §1.5, the twist allowance) |
| `ε(σ)` | `+1` if the complex embedding `σ` of `E` lies in the CM type, `−1` otherwise (4.1) |

A *pair* `(ν, z)` is a character `ν` of `U(1)(𝔸)` of weight `−c`, with tame part trivial off the chosen places, and an
integer `1 ≤ z ≤ t` with `z ≤ c(v) ≤ 4b` at every infinite place `v` (DivisibilityOfThetaDerivatives §1.6 (b)); it is
*ramified* if its tame part is nontrivial exactly at the chosen places (DeterminantsOfThetaLiftChains §1.1 (a)). Its *ratio* at a tame character `ϑ` and a sign `s` is
`|L(z, (νϑ^s)^{−1})| / |L(z, ν^{−1})|`, a quotient of partial `L`-values (DeterminantsOfThetaLiftChains §1.1 (b)): with
`𝒞` the set of chosen places and `Q_ϑ` the modulus of `ϑ`, the denominator is taken without the Euler factors over
`𝒞 ∪ 𝒞̄`, and the numerator without those over `𝒞 ∪ Q_ϑ ∪ 𝒞̄ ∪ Q̄_ϑ`. Tame characters of `U(1)`, twists and `m`-fold
twists are those of OneSidedPrimeSumBoundsAndAdmissibleData §3.4.

## Layer 1: Selmer data and the descent

A Galois lattice over a CM field with local conditions above `ℓ` and an inertial element acting by a scalar. Auxiliary
primes are added one at a time, each with a tie between the values of a class at its tame generator and at its
Frobenius element, until the tied Selmer groups modulo `ℓ^M` of finitely many lattices are bounded by their global and
local terms.

### 1.1 Selmer data, tied primes and tied Selmer groups

*Origin:* definitions and conventions.

Let `E` be a CM field, `ℓ` a prime, `O` the ring of integers of a finite extension of `ℚ_ℓ`, `S₀` a finite set of finite
places of `E` and `g₀ ∈ G_E`.

- For `ρ : G_E → M_n(O)` and `a ∈ O ∖ {0}`, let `W_a = (O/a)^n` and let `W_a^{*c}` be `Hom(W_a, ℚ/ℤ)` with `g` acting by
  `y ↦ χ(g^c)·y∘ρ((g^c)^{−1})`, where `χ` is the `ℓ`-adic cyclotomic character. The *global term* of `ρ` is
  `sup_{a≠0} len_O Hom_{G_E}(W_a, W_a^{*c})`. When the reductions of `ρ` modulo every `ℓ^M` are locally constant, the
  *local term* at a finite place `v ∤ ℓ` is the supremum over `a ≠ 0` of `len_O H¹(E_v, W_a) − len_O H⁰(E_v, W_a)`; by
  the local Euler characteristic formula and local duality
  (IdelicReciprocityCountsAndCyclotomicClassGroups §3.2 (b)) it is the supremum of `len_O H⁰(E_v, W_a^*)`, where
  `W_a^* = Hom(W_a, μ_{ℓ^∞})`. For a finite set `S`, the *places term* is the sum of the local terms at the places of
  `S` not above `ℓ`. The *first-prime term* for `g₀` is `v_O(det(ρ(g₀) − 1)) + v_O(det(ρ(g₀^{−c}) − 1))`.
- A *Selmer datum* `T` for `(S₀, g₀)` consists of the following. A homomorphism `ρ : G_E → M_n(O)`, `n ≥ 1`, whose
  reductions modulo every `ℓ^M` are locally constant. A finite set `S_T ⊆ S₀` that contains the places above `ℓ`, such
  that `ρ` is trivial on the inertia groups above the places outside `S_T`. For each `w | ℓ`, an `O`-submodule
  `L_w ⊆ H¹(E_w, Oⁿ)` with torsion-free quotient, that is, the inverse image of a subspace of `H¹(E_w, Oⁿ) ⊗ Frac(O)`
  (a saturated local condition, SelmerIwasawaCohomology §2.6). An element `γ_*` inertial at a place of `S_T` not above
  `ℓ`, and `ζ_* ∈ O`. These are subject to five conditions: the `O`-span of `ρ(G_E)` is `M_n(O)`;
  `Σ_{w|ℓ} (rank_O L_w − rank_O H⁰(E_w, Oⁿ)) ≤ f·n`, where `f` is the number of infinite places of `E`;
  `ρ(γ_*) = ρ(γ_*^{−c}) = ζ_*·1`; `ζ_*² − 1` is a unit; and the global term, the places term of `S_T` and the
  first-prime term are finite. The *number* of `T` is `β_T = ` global term `+` places term `+` first-prime term.
- For a coefficient ring `O′ ⊇ O` and `B = O′/a` with `a ≠ 0` or `B = Frac(O′)/O′`, the *local condition of `T` at
  `w | ℓ` with coefficients `B`* is `𝓛_w(B) ⊆ H¹(E_w, Bⁿ)`, the image of `L_w ⊗_O O′` under reduction modulo `a`,
  respectively of `L_w ⊗_O Frac(O′)`: the forward propagation of `L_w` (SelmerIwasawaCohomology §2.5). It is used for
  every action on `Bⁿ` that agrees with `ρ` on `D_w`. By GaloisRepresentationsOfUnitaryEigenforms §9.3 (*Propagated
  conditions are induced*), `𝓛_w(O′/a)` is the inverse image of `𝓛_w(Frac(O′)/O′)` under the map induced by
  `x ↦ a^{−1}x`. `H_T` is the subgroup of `G_E` generated by all `[g, γ_*]` and `[g, γ_*^c]`.
- An *auxiliary set* for `S` is a finite set `I` of finite places of prime norm with `v ∉ S`, `v̄ ∉ S` and `v̄ ∉ I` for `v ∈ I`.
- *Auxiliary prime data* at a prime `P`, for an integer `q` and a set `T'` of places, are a place of `Ω` above `P`, a
  Frobenius element `φ`, the tame generator `γ` at that place, and a homomorphism `λ : G_E → ℤ/q`. They satisfy:
  `NP ≡ 1 (mod q)`, `P ∉ T'`, `P̄ ≠ P`, `λ(γ) = 1`, and `λ` is a character for `{P}` relative to `T'`.
- A *set of tied primes* for `S₀`, a family of conditions `U_i` on `G_E` (one for each datum `i` of a finite family), a
  set `W ⊆ G_E` and a level `N` is a finite set `J` of places with a first prime `P₀ ∈ J`. Each `v ∈ J` carries auxiliary
  prime data `(φ_v, γ_v, λ_v)` for `q = ℓ^N` relative to the places above `ℓ`, and slopes `s_v(i) ∈ O`. They satisfy:
  `J` is auxiliary for `S₀`; for `v ≠ P₀` in `J` and `w ∈ J`, `λ_w(φ_v) = 1` if `w = P₀` and `0` otherwise;
  `φ_{P₀} ∈ W` and `s_{P₀} = 0`; no place of `S₀` and no `v ∈ J ∖ {P₀}` divides `NP₀`; and where `s_v(i) ≠ 0`, `U_i`
  holds at `φ_v` and at `φ_v^{−c}`.
- *Ties.* Let `v ∈ J`, `s = s_v(i)`, `A` the place of `Ω` of the data at `v`, so that `γ_v, φ_v ∈ D_A` and
  `γ_v^{−c}, φ_v^{−c} ∈ D_{cA}`, and let `Bⁿ` be a discrete module with an action of `G_E` for which `γ − 1 = s(φ − 1)`
  on `Bⁿ` for `(γ, φ) = (γ_v, φ_v)` and for `(γ, φ) = (γ_v^{−c}, φ_v^{−c})`. The *tie defects* of index `i` at `v` and
  `v̄` are the `O`-linear maps `H¹(D_A, Bⁿ) → Bⁿ` and `H¹(D_{cA}, Bⁿ) → Bⁿ`, `x ↦ z(γ) − s·z(φ)` for any cocycle `z` of
  `x`: a coboundary `g ↦ (g − 1)b` has the value `(γ − 1)b − s(φ − 1)b`, so the hypothesis says exactly that this does
  not depend on `z`. The *tie conditions* of index `i` at `v` and `v̄` are the kernels of the tie defects. The
  hypothesis holds for `Bⁿ = W_a` with the action `ρ_i` of a Selmer datum `T_i` for `(S₀, g₀)` and `a | ℓ^M`, when
  `U_i(g)` implies `ρ_i(g) ≡ 1 (mod ℓ^M)`: `γ_v` and `γ_v^{−c}` act trivially, `v` and `v̄` lying outside `S₀`, and so
  do `φ_v` and `φ_v^{−c}` where `s ≠ 0`. If `s` acts as `0` on `Bⁿ`, the hypothesis says that `γ_v` and `γ_v^{−c}` act
  trivially, and the tie conditions at `v` and `v̄` are `{x : x(γ_v) = 0}` and `{x : x(γ_v^{−c}) = 0}`. Where moreover
  `I_A` acts trivially on `Bⁿ`, the first is the unramified condition: the restriction of a class to `I_A` is then a
  continuous homomorphism to the discrete `O`-module `Bⁿ`, its image is finite and killed by a power of `ℓ` (an integer
  prime to `ℓ` is a unit of `O`), and by IdelicReciprocityCountsAndCyclotomicClassGroups §1.4 (c), applied to that
  finite image, `v` being prime to `ℓ`, each of its values is a multiple of its value at `γ_v`; likewise at `v̄`, with
  `I_{cA}` and `γ_v^{−c}`, where `γ_v^{−c}` multiplies `c(y)` by a primitive `n`-th root of unity when `γ_v` multiplies
  `y` by one. When `a | ℓ^M`, `D_A` acts trivially on `W_a` and `ℓ^M | Nv − 1`, the tie condition at `v` is the graph
  `{x : x(γ_v) = s·x(φ_v)}` in `H¹(D_A, W_a) = Hom(D_A, W_a) ≅ W_a ⊕ W_a`, of the length of `W_a`; it depends only on
  the image of `s` in `O/a`.
- For a Selmer datum `T`, a set of tied primes `(J, P₀)` whose condition `U_i` implies `ρ(g) ≡ 1 (mod ℓ^M)`, a subset
  `J′ ⊆ J`, a finite set `R` of finite places and `a | ℓ^M`, the *tied Selmer group* `Sel_{R,J′}(T, i; a)` is
  `H¹_F(E, W_a)` for the Selmer structure `F` whose places of allowed ramification are those of `S_T ∪ R ∪ R̄`, with the
  conditions `𝓛_w(O/a)` at the places `w | ℓ` and the tie conditions of index `i` at the places of `J′ ∪ J̄′`, and no
  other. So the places of `S_T ∪ R ∪ R̄` that are not above `ℓ` and not in `J′ ∪ J̄′` are relaxed, a place of `J′ ∪ J̄′`
  outside `R ∪ R̄` carries the tie condition inside the unramified classes, and the classes are unramified at the other
  places. `Sel(J) = Sel_{J,J}`.
- For an auxiliary set `Q` for `S₀`, a coefficient ring `O′ ⊇ O`, a character `ψ : G_E → O′^×` for `Q`, and
  `B = O′/a` with `a ≠ 0` or `B = Frac(O′)/O′`, the *twisted Selmer group* `Sel_Q(Tψ; B)` is `H¹_F(E, Bⁿ)` for the
  action `ψρ` and the Selmer structure `F` whose places of allowed ramification are those of `S_T ∪ Q ∪ Q̄`, with the
  conditions `𝓛_w(B)` at the places `w | ℓ` (`ψ` is trivial on `D_w`) and no other. Write `len_ℓ Sel_Q(Tψ) ≤ b` if, for
  all large coefficient rings `O′`, `ψ` takes values in `O′` and `len_ℓ Sel_Q(Tψ; Frac(O′)/O′) ≤ b` (here `O` is a
  coefficient ring, `ψ` has values in `ℚ̄_ℓ`, and large `O′` contain `O`).
- Given tied primes `(J, P₀)` and an index `i`, a *new auxiliary prime* for `i` is a prime `P` of prime norm with auxiliary
  prime data `(φ, γ, λ)` for `ℓ^N`. It satisfies: `P, P̄ ∉ J ∪ S₀`; `P ∤ NP₀`; the data are auxiliary prime data at `P`
  relative to every set contained in `(J ∖ {P₀}) ∪ {w | ℓ}`; `λ(φ) = 0`; `λ_v(φ) = 1` for `v = P₀` and `0` for the other
  `v ∈ J`; and `U_i` holds at `φ` and `φ^{−c}`.

The names follow the route. A *Selmer datum* here is a lattice with local data, whereas the Selmer data of
SelmerIwasawaCohomology §2.1 (Compact and rational Selmer data) are a global module with local modules, localisation
maps and local conditions. The rank condition is one-sided: `Σ_{w|ℓ} (rank_O L_w − rank_O H⁰(E_w, Oⁿ))` need not
equal `f·n`. The element `γ_*` acts on every coefficient module of the groups of this section by a scalar `ζ` with
`ζ − 1` a unit (`ψ(γ_*) = 1`, `γ_*` being inertial at a place of `S_T`), so `H⁰(E, Bⁿ) = 0`, and every class has the
normalised values of 1.3 (a).

**In standard terms.** When `L_w = H¹_f(E_w, Oⁿ)` is the Bloch–Kato condition of 4.1 at every `w | ℓ` (a *Bloch–Kato
datum*, as in 5.1), `Sel_Q(Tψ; B)` is the Bloch–Kato Selmer group of `ψρ` with coefficients `B`, relaxed at the places
of `S_T ∪ Q ∪ Q̄` not above `ℓ` (6.1 (c)). The tie condition is the route's own: when `a | ℓ^M`, `D_A` acts trivially on
`W_a` and `ℓ^M | Nv − 1`, it is the unramified condition if the image of the slope in `O/a` is `0`, and if it is the
image of a unit `u` of `ℤ_ℓ` it is the transverse condition of EulerSystemsAndKolyvaginSystems §1.5 for the cyclic
totally tamely ramified extension of `E_v` of degree `ℓ^M` cut out by the quotient of `D_A` in which wild inertia,
`γ_v^{ℓ^M}` and `φ_vγ_v^{−k}` are trivial, `k ≡ u^{−1} (mod ℓ^M)`; the slopes of the descent are chosen in `O` by their
residue classes in `k_O`, and are not of either kind in general.

*Needs:* IdelicReciprocityCountsAndCyclotomicClassGroups §§1.1, 1.4, 2.1, 2.2 (the Artin map of a number field `K`, in the geometric normalisation: the continuous
homomorphism `Art` from the finite ideles of `K` to the abelianised Galois group of `Ω/K` such that, for every
continuous character `χ` of that group with values in `ℚ/ℤ` and every finite idele `a`, `χ(Art(a))` is the finite sum over
the finite places `v` of the values of `χ` at the local Artin symbols of the components `a_v`; the local Artin map at
`v` sends a uniformiser to the class of the inverse of a Frobenius element and a unit to the class of an element of
the inertia group, at the chosen place of `Ω` above `v`. At a place `A` of `Ω` above a finite place `w` of `K`: the
decomposition group and the inertia group; the Frobenius elements, which lie in the decomposition group and act on
the residue field as `x ↦ x^{Nw}`; and a chosen *tame generator*, an element `γ` of the inertia group such that for
every `n` prime to the residue characteristic there are a uniformiser `π ∈ K` at `w` and `y ∈ Ω` with `y^n = π` and
`γ(y)/y` a primitive `n`-th root of unity; by §1.4 (c) there, a homomorphism with open kernel from the inertia group
to a monoid, whose values have order dividing such an `n`, takes values in the powers of its value at `γ`);
IdelicReciprocityCountsAndCyclotomicClassGroups §3.1 (1) (the value of a class at an element of the group), §3.2 (b)
(the local Euler characteristic formula and local duality at a place not above `ℓ`, for `B` of finite length killed by
a power of `ℓ`);
GaloisRepresentationsOfUnitaryEigenforms §9.2 (the Selmer group of a Selmer structure on a discrete module `Bⁿ`, over
any commutative ring: the classes unramified at the places outside a set of allowed ramification whose restriction at
each place that carries a local condition lies in it; [ShortProof] `Lib/GaloisRep/Main/SelmerModules.lean`
(`New.selmerModule`) for the modules of the cocycles); GaloisRepresentationsOfUnitaryEigenforms §9.3 (*Propagated
conditions are induced*: for a saturated
condition on a lattice over a discrete valuation ring, the propagated condition modulo `a` is the inverse image of
the one with divisible coefficients); SelmerIwasawaCohomology §2.5 (Propagating local conditions), §2.6 (From `V` to
`T` and `W`; saturation).

[ShortProof], `New/Congruences/Selmer/SelmerData.lean` (`New.Selmer.SelmerDatum`, `New.Selmer.SelmerDatum.tiedSelmer`,
`New.Selmer.IsNewAuxiliaryPrime`, `New.Selmer.SelmerDatum.sahGroup`), `New/Congruences/Selmer/AuxiliaryPrimes.lean`
(`New.IsAuxPrimeDataAt`, `New.IsAuxiliary`, `New.Selmer.IsTiedPrimes`, `New.Selmer.tieRelations`),
`New/Congruences/Selmer/Line.lean` (`New.Selmer.SelmerDatum.twistedSelmer`, `New.Selmer.SelmerDatum.divisibleSelmer`,
`New.Selmer.SelmerDatum.TwistedLengthLe`)

### 1.2 Auxiliary primes with a prescribed Frobenius element

*Origin:* adapted from Gras and Munnier (1998), Théorème 1.1: a cyclic extension of degree `p^M`, totally ramified at one
place and unramified elsewhere, exists exactly when the place splits completely in a governing field; here a degree-one
prime with a Frobenius element near a given element of the normal closure of inertia, with an anticyclotomic character
of order `ℓ^N` ramified only at it and its conjugate.

*Method of the formal proof:* take a finite set `T` of places that contains `S`, its conjugate and the places above `ℓ`,
but no other place of `R`, and whose ideles generate the idele classes together with `E^×`. The open subgroup fixing the
`ℓ^N`-th roots of the `T`-units contains `z`. Chebotarev's theorem gives `P` with Frobenius elements in that subgroup and in
`W`. There every `T`-unit is an `ℓ^N`-th power modulo `P`, so the discrete logarithm at `P` descends to idele classes and,
read through `y ↦ y/ȳ`, gives `λ`. The Frobenius element is then corrected by tame inertia so that `λ` vanishes on it.

Let `E` be a CM field, `ℓ` a prime, `N ≥ 0`, `S` a finite set of finite places and `R` a finite set of places of `E`. Let
`z` lie in the normal closure in `G_E` of the union of the inertia groups above the places of
`R ∖ (S ∪ S̄ ∪ {w | ℓ})`, and let `W` be a neighbourhood of `z`. Prove that there are a prime `P ∉ R ∪ R̄` of prime norm and
data `(φ, γ, λ)` with `λ : G_E → ℤ/ℓ^N`, such that `φ ∈ W`, `λ(φ) = 0`, and the data are auxiliary prime data at `P` for
`ℓ^N` relative to every set `T′ ⊆ S ∪ {w | ℓ}`.

*Needs:* 1.1; ArithmeticGaloisRepresentations §5.1 (Chebotarev's density theorem for the Frobenius elements above a
set of places of Dirichlet density one, applied to the places of prime norm: for every nonempty open set `W ⊆ G_E`
and every finite set `S` of finite places, some place `v ∉ S` of prime norm has a place `A` of `Ω` above it all of
whose arithmetic Frobenius elements lie in `W`); Tau Ceti `TauCeti.hasDirichletDensity_compl_higherDegreePrimes` (the
places of residue degree one over `ℚ`, that is of prime norm, have Dirichlet density one);
IdelicReciprocityCountsAndCyclotomicClassGroups §2.3 (c) (existence, for the totally complex field `E`: if a continuous
homomorphism `θ` of the finite ideles into a `T₁` group kills `E^×`, then `θ(x) = μ(g)` whenever `g` represents
`Art(x)`, for some continuous homomorphism `μ` on `G_E`).

[ShortProof], `New/Congruences/Selmer/AuxiliaryPrimes.lean` (`New.Selmer.exists_isAuxPrimeDataAt`,
`New.Selmer.exists_anticyclotomicChar_of_frob_fixes_roots`)

### 1.3 Sah's lemma for Selmer data

*Origin:* adapted from Sah's lemma, which is classical (a class of a group on whose coefficients an element acts by a
scalar `ζ` with `ζ − 1` a unit is determined by its values on the commutators with that element): here for the element
`γ_*` of a Selmer datum and its conjugate, with detection by restriction to the subgroup `H_T` and a spanning statement
modulo `a`; (e) is a consequence of the formula of Greenberg and Wiles (ArithmeticGaloisDuality §R02.5.1) and of
Chebotarev's theorem.

*Method of the formal proof:* `γ_*` acts by `ζ_*`, so every commutator with `γ_*` or `γ_*^c` acts trivially; the identity
`[g, γ_*]·γ_*g = gγ_*` and the cocycle rule give (a); `ζ_* − 1` is a unit since `ζ_*² − 1` is, which gives (b). For (c),
reduce to the residue field and apply (b); then the span of `z(H_T)` is stable under `G_E`, because
`z(ghg^{−1}) = ρ(g)z(h)` for `h ∈ H_T` and `H_T` is normal, and it contains a vector with a unit coordinate; since `ρ(G_E)`
spans all matrices, it is everything. [ShortProof] states (a)–(c) for the cocycles `z : G_E → Bⁿ` with `z(γ_*) = 0`,
for every `O`-module `B`, and does not state (e).

*Proof route:* (a) Let `z` be a cocycle of `x` and `b = (ζ_* − 1)^{−1}z(γ_*)`. The pair
`(z(γ_*), z(g)) − ((ζ_* − 1)b, (ρ(g) − 1)b)` is `(0, z′(g))` for the cocycle `z′ = z − ∂b` of `x`, which vanishes at
`γ_*`; a second pair `(0, w′)` of the same coset differs from it by `((ζ_* − 1)b′, (ρ(g) − 1)b′)` with
`(ζ_* − 1)b′ = 0`, so `b′ = 0`; and `z′([g, γ_*]) = (1 − ζ_*)z′(g)` by the identity of the method line. So the
normalised values of `x` are the values of its cocycle that vanishes at `γ_*`, and (b), (c) are the statements of
[ShortProof] read on that cocycle: its reduction modulo `ϖ` is the cocycle vanishing at `γ_*` of the reduced class.
(e) Let `M = W_a` and `M^* = Hom(M, μ_{ℓ^∞})`. The element `γ_*`, inertial at a place not above `ℓ`, acts on `M^*` by
the scalar `ζ_*^{−1}`, and `ζ_*^{−1} − 1` is a unit; its image in the finite group `Gal(E(M^*)/E)` is central, so
`H¹(Gal(E(M^*)/E), M^*) = 0` (Sah's lemma), and by inflation–restriction (ProfiniteCohomology §5.4) a nonzero class
of `H¹(E, M^*)` restricts to a nonzero homomorphism on `G_{E(M^*)}`. Let `Σ₀` consist of `v`, the places above `ℓ`
and the places at which `M` is ramified. The classes of `H¹(E, M^*)` unramified outside `Σ₀` form a finite group
(ArithmeticGaloisDuality §R02.5.1). For each nonzero `y` in it, Chebotarev's theorem gives a place `u_y ∉ Σ₀` with a
Frobenius element in the open set of the `g ∈ G_{E(M^*)}` with `y(g) ≠ 0`; the restriction of `y` at `u_y` is then
not `0`. Let `S′` consist of the `u_y` and of the places of `Σ₀` other than `v`, let `F` be relaxed at the places of
`S′`, with the condition `0` at `v` and unramified elsewhere, and let `F′` be the same structure relaxed at `v`. The
dual Selmer group of `F` (ArithmeticGaloisDuality §R02.5.1) consists of classes unramified outside `Σ₀` that vanish
at every `u_y`, so it is `0`, and so is the smaller one of `F′`. *Changing one local condition* (there) gives
`#H¹_{F′}(E, M)/#H¹_F(E, M) = #H¹(E_v, M)`; as localisation injects `H¹_{F′}(E, M)/H¹_F(E, M)` into `H¹(E_v, M)`, it
is onto. With (e), for a Selmer datum the local term of 1.1 is the supremum of `len_O C_v(W_a) − len_O W_a`, where
`C_v(W_a)` is the module of the restrictions to `D_v` of the locally constant cocycles `G_E → W_a`, the form in which
[ShortProof] defines it: `C_v(W_a)` contains the coboundaries of `D_v`, a module of length
`len_O W_a − len_O H⁰(E_v, W_a)`, and its quotient by them is the image of the localisation.

Let `T` be a Selmer datum and `B` an `O`-module such that every element of `Bⁿ` is fixed by an open subgroup of `G_E`
(as for `B = O/a`, `a ≠ 0`, and `B = Frac(O)/O`). Prove:

1. (a) `ρ(h) = 1` for `h ∈ H_T`, so that `x(h) ∈ Bⁿ` is defined for every class `x ∈ H¹(E, Bⁿ)`; and for every `x` and
   every `g ∈ G_E` the joint value `ev_{γ_*,g}(x)` contains exactly one pair of the form `(0, w)`, and
   `w = (1 − ζ_*)^{−1}·x([g, γ_*])`. This `w` is written `x_*(g)`, the *normalised value* of `x` at `g`;
2. (b) restriction to `H_T`, `H¹(E, Bⁿ) → Hom(H_T, Bⁿ)`, is injective;
3. (c) for `a ∈ O` nonzero and not a unit, and a class `x ∈ H¹(E, (O/a)ⁿ)` whose image in `H¹(E, k_Oⁿ)` is not zero,
   the `O`-span of `x(H_T)` is `(O/a)ⁿ`;
4. (d) if a set `R` of places contains `v` and `v̄` for every `v ∈ S_T` not above `ℓ`, then `H_T` lies in the normal
   closure of the union of the inertia groups above `R`;
5. (e) for every finite place `v` and every `a ≠ 0`, the localisation `H¹(E, W_a) → H¹(E_v, W_a)`, on all classes with
   no condition on ramification, is onto.

*Needs:* 1.1; ProfiniteCohomology §5.4 (Inflation-restriction); ArithmeticGaloisDuality §R02.5.1 (The Greenberg–Wiles
formula: for a finite discrete module over a number field and local conditions unramified at almost every place, the
Selmer group and the dual Selmer group are finite, with the formula for their orders; *Changing one local condition*);
ArithmeticGaloisRepresentations §5.1 (Chebotarev's density theorem: for every nonempty open set `W ⊆ G_E` and every
finite set of finite places, some place outside it has a place of `Ω` above it all of whose Frobenius elements lie in
`W`).

[ShortProof], `New/Congruences/Selmer/SelmerData.lean` (`New.Selmer.SelmerDatum.cocycle_commutator_γ`,
`New.Selmer.SelmerDatum.cocycle_eq_zero_of_sahGroup`, `New.Selmer.SelmerDatum.ρ_eq_one_of_mem_sahGroup`,
`New.Selmer.SelmerDatum.span_image_sahGroup_eq_top`,
`New.Selmer.SelmerDatum.sahGroup_le_normalClosure`)

### 1.4 Adding auxiliary primes

*Origin:* particular to this proof: a new prime with a chosen slope keeps a set of tied primes tied, and new primes
exist whose Frobenius element is close to any element of `γ_{P₀}H_T`.

*Method of the formal proof:* (a) and (b) are checked field by field: a character of a prime in `J` is unramified at the
other primes of `J` and their conjugates, and the character of the new prime vanishes on the decomposition groups at the
old primes other than `P₀`. For (c), `γ_{P₀}h` lies in the normal closure of inertia above a set of places outside
`S₀ ∪ J`, by 1.3 (d), and acts trivially on `T/ℓ^M`. Apply 1.2 to it, with `R` enlarged by the primes of `J`.

Let `(J, P₀)` be a set of tied primes for `S₀`, `(U_i)`, `W` and `N`. Prove:

1. (a) for `v, w ∈ J`, `λ_w(γ_v) = 1` if `w = v` and `0` otherwise;
2. (b) if `P` with data `l` is a new auxiliary prime for `i`, then for every `t ∈ O` the set `J ∪ {P}`, with the data `l`
   and the slope `t` at `P` for `i` and `0` for the other indices, is a set of tied primes with first prime `P₀`;
3. (c) let `T` be a Selmer datum for `(S₀, g₀)` and let `U_i(g)` say that `ρ(g) ≡ 1 (mod ℓ^M)`. For every `h ∈ H_T`, every
   finite set `R` of places and every neighbourhood `X` of `γ_{P₀}h`, there is a new auxiliary prime `P` for `i`, with
   `P, P̄ ∉ R` and Frobenius element in `X`.

*Needs:* 1.1, 1.2, 1.3.

[ShortProof], `New/Congruences/Selmer/SelmerData.lean` (`New.Selmer.IsTiedPrimes.insert_of_isNewAuxiliaryPrime`,
`New.Selmer.IsTiedPrimes.character_tameGenerator_eq_ite`), `New/Congruences/Selmer/Mirror.lean`
(`New.Selmer.SelmerDatum.exists_isNewAuxiliaryPrime`)

### 1.5 The descent

*Origin:* particular to this proof: boundedly many auxiliary primes with ties make the Selmer groups modulo `ℓ^M` of
finitely many Selmer data no longer than their global and local terms; nearest published result: Bertolini and Darmon
(1994), Lemma 2.21 with Definition 2.22 and Lemma 2.23, Chebotarev choices of auxiliary primes that prescribe the
localisation of Selmer classes.

*Method of the formal proof:* start from one prime `P₀` with Frobenius element in `W` and slope `0` (1.2). Let
`ℓ^M = ϖ^e` up to a unit. As long as, for some datum `i`, some level `1 ≤ k ≤ e` and some new auxiliary prime, a tied class
modulo `ϖ^k` has values at `φ, φ^{−c}` that are not the values at `γ, γ^{−c}` of a tied class allowed to ramify at the new
prime, the tilting lemma gives a unit slope. The tilting lemma: for `a` outside at most as many residue classes as the
evaluations have coordinates (`2n` here, the values at an element and at its `−c`-conjugate being taken together), the kernel of
`a·ev_γ − ev_φ` is no longer than the part of the kernel of `ev_γ` that `ev_φ` maps into its image. The size of the residue
field leaves room for this slope. Adding the prime with this slope (1.4 (b)) lowers the total length
`Σ_{i,k} len Sel(J) mod ϖ^k` by at least `1`. [ShortProof] works with the cocycle of each class that vanishes at `γ_*`,
and with relations at split primes in place of dual Selmer classes. When no such prime exists, it passes to the level
given by the exponent of the group, at which the group is no shorter and has a member with a unit coordinate
(1.3 (c)). A Greenberg–Wiles count, the inequality of the formal proof for the relations off a set of primes
(IdelicReciprocityCountsAndCyclotomicClassGroups §4.5, *Method*, and §11.1 (e)), at the modulus `ℓ^N` and with the
integer `NP₀` avoided, bounds the tied group by the number of these relations plus the places term. Reciprocity at one
new prime and its conjugate then bounds the
relations by the global term. The reciprocity law, for the modulus `ℓ^N`, is applied to a new auxiliary prime `P` and
to `P̄` only, with a tame generator `δ` at `P` normalised by the fixed primitive `ℓ^N`-th root of unity and with
`δ^{−c}` at `P̄`, which is again normalised by that root (complex conjugation inverts the root, and the inverse undoes
it); the values of a tied cocycle at `γ`, `γ^{−c}` are one common multiple of its values at `δ`, `δ^{−c}`, and with
that multiple absorbed into the cocycle the law gives `y(φ)(z(γ)) + y(φ^c)(z(γ^{−c})) = 0`, with no weight. For a tied
cocycle `z` with a unit coordinate and a relation `y`, the form `Ψ(h, h′) = ⟨z(h), y(h′)⟩ − ⟨z(h′^c), y(h^c)⟩` vanishes
on `H_T × H_T`: first on the diagonal, by this identity at new primes with Frobenius elements near `γ_{P₀}h` (1.4 (c)),
`z` and `y` vanishing at `γ_{P₀}` and `γ_{P₀}^c`; then everywhere, by antisymmetry and conjugation with `γ_*`,
`ζ_*² − 1` being a unit. As `z(H_T)` spans `W_a` (1.3 (c)), `y` is then determined by a `G_E`-map `W_a → W_a^{*c}`, a
relation that vanishes on `H_T` being `0`. The number of added primes is bounded by the initial total length.

*Proof route:* the descent and the tilting lemma as in the method line, on classes, with the values of 1.3 (a). Let
`a = ϖ^k` divide `ℓ^M`, `F` the tied structure of `Sel(J)(T_i, i; a)` and `W_a^* = Hom(W_a, μ_{ℓ^∞})`.
(1) *Count.* The formula of Greenberg and Wiles (IdelicReciprocityCountsAndCyclotomicClassGroups §4.5 (d)) for
`W_a` and `F` has `H⁰(E, W_a) = H⁰(E, W_a^*) = 0` (`γ_*` acts by `ζ_*` and by `ζ_*^{−1}`); each of the `f` infinite
places, which are complex, contributes `−len_O W_a`; a place `w | ℓ` contributes
`len_O 𝓛_w(O/a) − len_O H⁰(E_w, W_a) = (rank_O L_w − rank_O H⁰(E_w, Oⁿ))·len_O(O/a)` (the image of `L_w` is
`L_w/aL_w`, `L_w` being saturated, and `H⁰(E_w, W_a)` is an extension of the `a`-torsion of `H¹(E_w, Oⁿ)` by
`H⁰(E_w, Oⁿ)/a`); a relaxed place of `S_T` not above `ℓ` contributes `len_O H⁰(E_v, W_a^*)`, at most its local term
(1.1); a tied place contributes `0` (the tie condition has the length of `H⁰(E_v, W_a)`: it is a graph of the length of
`W_a` where the slope is not `0`, and the unramified condition where it is `0`); the unramified places contribute `0`.
By the rank condition of 1.1, `len_O Sel(J)(T_i, i; a) ≤ len_O H¹_{F^⊥}(E, W_a^*) +` places term.
(2) *Level.* As `H⁰(E, k_Oⁿ) = 0`, multiplication by `ϖ` identifies `H¹(E, W_{ϖ^{k−1}})` with the kernel of the
reduction `H¹(E, W_{ϖ^k}) → H¹(E, k_Oⁿ)`, and the tied structure at the level `ϖ^{k−1}` is the inverse image of that
at the level `ϖ^k` (the tie defects are `O`-linear and multiplication by `ϖ` is injective on `W_{ϖ^{k−1}}`; above `ℓ`
the propagated conditions are inverse images, 1.1). So if every class of `Sel(J)(T_i, i; ϖ^k)` is zero modulo `ϖ`,
the group at the level `ϖ^{k−1}` is isomorphic to it; descending from `ℓ^M`, one reaches a level at which the group
is `0` or has a class `z` that is not zero modulo `ϖ`, with the same length.
(3) *Dual.* At a level `a` at which the descent has stopped and that admits a tied class `z` not zero modulo `ϖ`,
the dual length is at most the global term. For `y ∈ H¹_{F^⊥}(E, W_a^*)` and `t ∈ O` put
`Ψ_t(h, h′) = ⟨t·z(h), y(h′)⟩ − ⟨t·z(h′^c), y(h^c)⟩`, a biadditive form on `H_T × H_T`; the subgroup `H_T` is normal,
stable under `h ↦ h^c`, and acts trivially on `W_a` and on `W_a^*`. For `h ∈ H_T` take a new auxiliary prime `P` whose
Frobenius element `φ` has the image of `γ_{P₀}h` in a finite quotient of `G_E` through which `z`, `y` and their
conjugates under `c` factor (1.4 (c)), and, the descent having stopped, a tied class `z′` allowed to ramify at `P` and
`P̄` with `z′(γ) = t·z(φ)` and `z′(γ^{−c}) = t·z(φ^{−c})`. Reciprocity (IdelicReciprocityCountsAndCyclotomicClassGroups
§4.5 (ii)) for the modulus `ℓ^N`, at the places of `P` and `P̄` with a tame generator `δ` of order `ℓ^N` at `P` and with
`δ^{−c}` at `P̄`, which is one for the same root of unity, gives `⟨y(φ), z′(δ)⟩ + ⟨y(φ^c), z′(δ^{−c})⟩ = 0`. The
restriction of `z′` to the inertia groups at `P`, `P̄` factors through the tame character, and `γ^{−c}` has the same
exponent as `γ` with respect to the root, so the values of `z′` at `γ`, `γ^{−c}` are one common multiple of its values
at `δ`, `δ^{−c}`, and `⟨y(φ), z′(γ)⟩ + ⟨y(φ^c), z′(γ^{−c})⟩ = 0` with no weight; with an independently chosen generator
at the conjugate place, the unweighted identity can fail. Substitute the matching Frobenius values into this two-term
equation: `z(φ^{−c}) = −z(φ^c)`, the decomposition group fixing `W_a`; `z(φ) = z(h)` and `z(φ^c) = z(h^c)`, by the tie
of slope `0` at `P₀`; and `y(φ) = y(h)`, `y(φ^c) = y(h^c)`, `y` being unramified at `P₀` and `P̄₀`
(ArithmeticGaloisDuality §R02.4.2, *Unramified classes are exact annihilators*). This gives `Ψ_t(h, h) = 0`. By
biadditivity `Ψ_t(h, h′) = −Ψ_t(h′, h)`. Conjugation by `γ_*` multiplies `z(h)` by `ζ_*`, `z(h^c)` by `ζ_*^{−1}`,
`y(h′)` by `ζ_*^{−1}` and `y(h′^c)` by `ζ_*`, so `Ψ_t(γ_*hγ_*^{−1}, h′) = Ψ_{ζ_*t}(h, h′)` and
`Ψ_t(h, γ_*h′γ_*^{−1}) = Ψ_{ζ_*^{−1}t}(h, h′)`; with the antisymmetry, `Ψ_{(ζ_* − ζ_*^{−1})t} = 0`, and `ζ_* − ζ_*^{−1}`
is a unit, so `Ψ_t = 0` for every `t`. As `z(H_T)` spans `W_a` (1.3 (c)), `z(h) ↦ y(h^c)` is a well-defined `O`-linear
map `W_a → W_a^*`, equivariant for the action of `g` on `W_a` and of `g^c` on `W_a^*`: an element of
`Hom_{G_E}(W_a, W_a^{*c})`. It determines `y`, a class of `H¹(E, W_a^*)` that vanishes on `H_T` being `0` (1.3 (a), (b),
whose proof applies to `W_a^*`, on which `γ_*` acts by `ζ_*^{−1}`). So
`len_O H¹_{F^⊥}(E, W_a^*) ≤ len_O Hom_{G_E}(W_a, W_a^{*c})`, at most the global term.

Let `E` be a CM field, `ℓ` a prime, `O` the ring of integers of a finite extension of `ℚ_ℓ`, `S₀` a finite set of finite
places, `g₀` inertial at a place of `S₀` not above `ℓ`, and `W` a neighbourhood of `g₀`. Let `T_i` (`i` in a finite set)
be Selmer data for `(S₀, g₀)` of ranks `n_i`, and `M ≥ 0` with `#k_O > 2n_i·v_O(ℓ^M) + 1` for all `i`. Prove that there is
`s ≥ 0` such that for every `N > M` there is a set of tied primes `(J, P₀)` for `S₀`, for the conditions
`U_i(g) : ρ_i(g) ≡ 1 (mod ℓ^M)`, for `W` and for `N`, with `#J ≤ s` and

`len_O Sel(J)(T_i, i; ℓ^M) ≤ ` global term of `T_i` `+` places term of `T_i` for every `i`.

*Needs:* 1.1, 1.2, 1.3, 1.4; IdelicReciprocityCountsAndCyclotomicClassGroups §4.1 (tame generators of order `m`: an
element `γ` of the inertia group at a place with `γ(y)/y = ζ_m`, for some uniformiser `π` and some `y` with
`y^m = π`, `ζ_m` a primitive `m`-th root of unity fixed once for all places);
IdelicReciprocityCountsAndCyclotomicClassGroups §4.5 (global duality for a finite Galois
module `M` over a number field `K`. A *relation setting* modulo `m ≥ 1` is: a module `M` killed by `m` and fixed by
the complex conjugations; an open normal subgroup `U` of `G_K` that fixes `M` and the `m`-th roots of unity and
contains no complex conjugation; a finite set `S` of finite places outside which `M` is unramified; and for each
`v ∈ S` a subgroup `ℒ_v ⊆ H¹(K_v, M)`. Its Selmer group `H¹_𝓛(K, M)` has the conditions `ℒ_v` on `S`, the unramified
condition at the other finite places and `0` at the real places; its dual Selmer group `H¹_{𝓛^⊥}(K, M^*)`,
`M^* = Hom(M, μ_m)`, has the annihilators of these conditions under the local Tate pairing. (i) The restriction to
`U` of a dual Selmer class is a continuous `G_K`-equivariant homomorphism `U → M^*`, and the class is unramified
outside `S` and the places dividing `m`. (ii) Reciprocity: `Σ_P w(φ_P)(x(γ_P)) = 0` for a dual Selmer class `w`,
distinct places `P ∉ S` not dividing `m`, each with a Frobenius element `φ_P ∈ U` and a tame generator `γ_P` of order
`m`, all for the one fixed primitive `m`-th root of unity, and every class `x` of the Selmer group relaxed at these
places. (iii) The dual Selmer classes that restrict to `0` on `U` are those inflated from `G_K/U`; there is none but
`0` if some `σ ∈ G_K` that is central modulo `U` fixes no nonzero element of `M^*`. (d) The formula of Greenberg and
Wiles: `#H¹_𝓛(K, M)·#H⁰(K, M^*)·#M^{r_∞}·∏_{v∈S} #H⁰(K_v, M) = #H¹_{𝓛^⊥}(K, M^*)·#H⁰(K, M)·∏_{v∈S} #ℒ_v`, `r_∞`
the number of infinite places of `K`; ArithmeticGaloisDuality §R02.5.1); ArithmeticGaloisDuality §R02.4.2 (*Unramified
classes are exact annihilators*: at a finite place, for a finite unramified module of order prime to the residue
characteristic).

[ShortProof], `New/Congruences/Selmer/Descent.lean` (`New.Selmer.exists_isTiedPrimes_card_le_and_length_le`,
`New.Selmer.tilting`, `New.Selmer.exists_slope_totalTiedLength_lt`), `New/Congruences/Selmer/Count.lean`
(`New.Selmer.SelmerDatum.exists_length_tiedSelmer_le`), `New/Congruences/Selmer/Mirror.lean`
(`New.Selmer.SelmerDatum.length_dualSelmer_le`)

## Layer 2: Twists of Selmer data and Stickelberger systems

All twists by products of powers of the characters of the auxiliary primes are written as one system of equations over a
polynomial ring. The lengths of their Selmer groups are read off as valuations of polynomials at the points
`(ζ_𝔮 − 1)_𝔮`. Group-ring elements with Euler-factor norm relations are treated in the same way. A restriction to a line,
followed by a specialisation at roots of unity of `ℓ`-power order, gives one character all of whose first `m` powers are
good.

### 2.1 Polynomial twists and one system of equations

*Origin:* adapted from Mazur and Rubin (2005), building on Nekovář (2006), §6.1 and Theorem 7.8.6: Selmer modules
presented by a matrix; here one matrix over the polynomial ring `O[X_j]`, not square and possibly with infinitely many
rows, whose specialisations present the Selmer groups modulo `ℓ^M` of all twists `∏_j(1 + x_j)^{h_j}` at once, with
lengths read off as least valuations of polynomials; (b) is a consequence of ArithmeticGaloisDuality §R02.4.4.

*Method of the formal proof:* on an open normal subgroup on which all `h_j` vanish and `ρ ≡ 1 (mod ℓ^M)`, every cocycle of
every twist is determined by its values on a finite quotient. The cocycle rule, unramifiedness and the relations are
linear equations over `O[X]` in these values. This gives one matrix `A`, and `Sel(x)` is the kernel of `A(x)`. Over a
discrete valuation ring, the length of the kernel of a matrix on a power of `O′/ℓ^M` is the least valuation of a family of
polynomials built from its maximal minors and `ℓ^M`, which gives (c); a member of that family that attains the least value
at `x₀` gives (d). [ShortProof] states (b)–(d) for the modules of the locally constant functions
`z : G_E → (O′/ℓ^M)ⁿ` with `z(gh) = z(g) + ρ_x(g)z(h)` that vanish on the inertia groups outside `S` and obey a set of
relations; `A` is the matrix of these equations, and in its uses the relations include `z(γ) = 0`.

*Proof route:* write `A_g = ρ_x(g)` on `(O′/ℓ^M)ⁿ` and let `z` be a function of the method line for the relations
supported on the decomposition groups above `ℓ` that hold on the cocycles of the classes of the `L_w`, the equations
of the ties on its values, and `z(γ) = 0`. Computing `z(ghk)` as `z((gh)k)` and as `z(g(hk))` gives
`(A_gA_h − A_{gh})z(k) = 0`, and `A_gA_h − A_{gh} = (ψ_x(g)ψ_x(h) − ψ_x(gh))·e(ρ(gh))` with `e(ρ(gh))` invertible, so
the values of `z` lie in `B_xⁿ`. `B_xⁿ` is stable under the scalars `ψ_x(g)` and under the `e(ρ(g))`, and on it
`ψ_x(g)ψ_x(h) = ψ_x(gh)` and `ψ_x(1) = 1`; so `ρ_x` is a locally constant homomorphism to the automorphisms of `B_xⁿ`,
with `ρ_x(γ) = ζ`. Hence `z` is the cocycle vanishing at `γ` of a class `c ∈ H¹(E, B_xⁿ)`, with `z(g) = c_γ(g)`. The
inertia groups outside `S` act trivially on `B_xⁿ`, so `z` vanishes on them exactly when `c` is unramified there; on
`D_w`, `w | ℓ`, where `ψ_x = 1`, `z` obeys the relations exactly when the restriction of `c` lies in `𝓛_w(B_x)`. Indeed
the module `Z_w` of the continuous cocycles of the classes of `L_w` contains the coboundaries, is finitely generated,
as `H¹(E_w, Oⁿ)` is (ArithmeticGaloisDuality §D7.3), and is saturated in the maps `D_w → Oⁿ`, `L_w` being saturated:
if `a·c ∈ Z_w` with `a ≠ 0`, then `c` is a continuous cocycle and `a[c] ∈ L_w`, so `[c] ∈ L_w`. So its reduction
modulo a uniformiser injects into the maps `D_w → k_Oⁿ`, and evaluation on some finite `F ⊆ D_w` embeds `Z_w` as a
direct summand `P` of `(Oⁿ)^F`. The relations supported on `F` that hold on `Z_w` are the `O`-linear maps
`(Oⁿ)^F → Oⁿ` that vanish on `P`; so a map `D_w → B_xⁿ = Oⁿ ⊗_O B_x` obeys them exactly when it agrees on `F` with one
element of `Z_w ⊗_O B_x`. The same holds on `F ∪ {g}` for every `g ∈ D_w`, with the same element; so the map obeys
every relation that holds on `Z_w` exactly when it is given by an element of `Z_w ⊗_O B_x`, that is, when it is a
continuous cocycle whose class lies in the image `𝓛_w(B_x)` of `L_w ⊗_O B_x` (a coboundary with values in `B_xⁿ` is
given by coboundaries of `Oⁿ`, which lie in `Z_w`). The ties are the equations on the normalised values. Conversely the
cocycle vanishing at `γ` of a class of `Sel(x)` is such a function. So `z ↦ [z]` is an isomorphism from the module of
these functions onto `Sel(x)`, at every point, and (c), (d) are the statements of
[ShortProof] for that module. For the matrix, first impose unramifiedness outside `S`; on the common open kernel of
the `h_j` and of the action of `G_E` on `(O/ℓ^M)ⁿ`, the functions then factor through its finite abelian quotient of
exponent `ℓ^M` with this restricted ramification (ArithmeticGaloisDuality §R02.4.4), so finitely many values
determine them, and the cocycle rule, the relations and the ties are linear equations over `O[X_σ]` in these values.
At a pair `(e, x)` that is not a point of the family, the operator identity of some tie fails on `B_xⁿ`: its defect
does not descend to classes, and the equation on normalised values need not be a local condition. (b) is the
finiteness of the cohomology with restricted ramification (ArithmeticGaloisDuality §R02.4.4).

Let `σ` be a finite set, `q ≥ 1`, `h_j : G_E → ℤ/q` (`j ∈ σ`) locally constant homomorphisms, `ρ : G_E → M_n(O)` a
homomorphism whose reductions modulo every power of `ℓ` are locally constant, `M ≥ 0` an integer, and `S` a finite set
of finite places that contains the places above `ℓ` and every place at which `ρ` or some `h_j` is ramified. Let
`γ ∈ G_E` with `ρ(γ) = ζ·1`, `ζ − 1` a unit of `O`, and `h_j(γ) = 0` for all `j`. Put
`ψ_X(g) = ∏_j(1 + X_j)^{h_j(g)} ∈ O[X_σ]`, the exponents read in `[0, q)`. For a ring map `e : O → O′` and `x ∈ O′^σ`
put `ρ_x(g) = ψ_x(g)·e(ρ(g))`, which need not be multiplicative. Let `𝔡_x` be the ideal of `O′/ℓ^M` generated by the
elements `ψ_x(g)ψ_x(h) − ψ_x(gh)`, `g, h ∈ G_E`, and `B_x ⊆ O′/ℓ^M` the submodule killed by `𝔡_x`. Then `ρ_x` is a
representation of `G_E` on `B_xⁿ` with open stabilisers, on which `γ` acts by `ζ`, and `B_x = O′/ℓ^M` exactly when `ψ_x`
is multiplicative modulo `ℓ^M`. For a class `c ∈ H¹(E, B_xⁿ)` and `g ∈ G_E`, the *normalised value* `c_γ(g) ∈ B_xⁿ` is
the one element with `(0, c_γ(g)) ∈ ev_{γ,g}(c)` (as in 1.3 (a), `ζ − 1` being a unit).

A *family of local conditions* `𝔏` consists of: for each `w | ℓ`, on whose decomposition group every `h_j` vanishes,
a saturated `O`-submodule `L_w ⊆ H¹(E_w, Oⁿ)` (1.1); and finitely many *ties* `(v, γ_t, φ_t, s_t)` with `v ∈ S`,
`γ_t`, `φ_t` in the decomposition group `D_t` of one place of `Ω` above `v`, and `s_t ∈ O`. `Sel(x)` is the module of
the classes `c ∈ H¹(E, B_xⁿ)` that are unramified outside `S`, whose restriction at each `w | ℓ` lies in the image
`𝓛_w(B_x)` of `L_w ⊗_O B_x`, and whose normalised values satisfy `c_γ(γ_t) = e(s_t)·c_γ(φ_t)` for every tie. The pair
`(e, x)` is a *point of the family* if `ρ_x(γ_t) − 1 = e(s_t)(ρ_x(φ_t) − 1)` on `B_xⁿ` for every tie. The equation of a
tie then says that the restriction of `c` to `D_t` lies in the kernel of the tie defect `x ↦ z(γ_t) − e(s_t)z(φ_t)` (as
in 1.1), and `Sel(x)` is the Selmer group `H¹_F(E, B_xⁿ)` (GaloisRepresentationsOfUnitaryEigenforms §9.2, over the ring
`O′/(ℓ^M, 𝔡_x)`) of the structure `F` with the places of `S` as places of allowed ramification, the conditions
`𝓛_w(B_x)` at the places `w | ℓ` and these kernels at the places of the ties. For a family without ties every point is a
point of the family. The unramified condition at a place `v ∈ S`, `v ∤ ℓ`, at which `ρ` and every `h_j` are unramified
is the tie `(v, γ_v, φ_v, 0)`, `γ_v` a tame generator and `φ_v` a Frobenius element there (1.1). Prove:

1. (a) for `q`-th roots of unity `ζ_j`, `ψ_{ζ−1}(g) = ∏_j ζ_j^{h_j(g)}`; and for a set of tied primes `J` at a level
   `N ≥ 1`, with characters `h_v = λ_v` (so `σ = J` and `q = ℓ^N`), `ψ_X(φ_v) = ψ_X(φ_v^{−c}) = 1 + X_{P₀}` for `v ≠ P₀`
   and `ψ_X(γ_v) = ψ_X(γ_v^{−c}) = 1 + X_v`;
2. (b) for `a | ℓ^M` with `O/a` finite and the action `ρ`, the group of the classes of `H¹(E, (O/a)ⁿ)` unramified
   outside `S` is finite, and with it every Selmer group `H¹_F(E, (O/a)ⁿ)` whose places of allowed ramification lie in
   `S`;
3. (c) there is a matrix `A` over `O[X_σ]` with finitely many columns `k` such that `Sel(x) ≅ ker(A(x) : (O′/ℓ^M)^k → ⋯)`
   for every `e : O → O′` and every `x ∈ O′^σ`; and there is a set `𝓜 ⊆ O[X_σ]` such that, for every discrete valuation
   ring `O′` of characteristic `0`, every `e` and every `x`, `len_{O′} Sel(x) = min_{P ∈ 𝓜} v_{O′}(e(P)(x))`;
4. (d) for every `(O₀, e₀, x₀)` of this kind there is `P ∈ O[X_σ]` with `v_{O₀}(e₀(P)(x₀)) = len Sel(x₀)` and
   `len_{O′} Sel(x) ≤ v_{O′}(e(P)(x))` at every point over every such `O′`.

*Needs:* 1.1, 1.3; GaloisRepresentationsOfUnitaryEigenforms §9.2 (Selmer groups of Selmer structures over any
commutative ring); ArithmeticGaloisDuality §R02.4.4 (Finiteness, cohomological dimension and the Euler
characteristic: for a finite set `S` of places of a number field containing the archimedean places, an open subgroup
`U` of `G_S` and `m ≥ 1`, `Hom_cont(U, ℤ/m)` is finite, and `H¹(G_S, M)` is finite for a finite module `M`);
ArithmeticGaloisDuality §D7.3 (*Cohomological finiteness and perfect amplitude*: for a finite extension `K_v` of `ℚ_ℓ`
and a module `T` of finite type over `O` with continuous action, `H¹(K_v, T)` is of finite type);
ShortGRH background (for a matrix `A` over a discrete valuation ring `O` and `a ≠ 0`, the length of the
kernel of `A` on `(O/a)^k` is the least valuation of a maximal minor of the matrix made of the rows of `A` and of
`a·1`; [ShortProof] `Lib/General/Algebra/SharpMinors.lean` (`New.Selmer.isLeast_length_matrixKernel`)).

[ShortProof], `New/Congruences/Selmer/OneSystem.lean` (`New.Selmer.exists_matrix_selmerAtPoint_equiv`,
`New.Selmer.exists_isLeast_length_selmerAtPoint`, `New.Selmer.exists_sharp_polynomial`, `New.Selmer.finite_selmerModule`,
`New.Selmer.IsTiedPrimes.universalChar_frob`, `New.Selmer.IsTiedPrimes.universalChar_tame_gen`)

### 2.2 The failure to be tied

*Origin:* particular to this proof: on the line `X_{P₀} = Y`, `X_v = s_v Y`, the ties at the primes other than the first
cost at most the valuation of `∏ det((1 + Y)ρ(φ_w) − 1)`, and the ties at the first prime cost at most the first-prime term.

*Method of the formal proof:* at a prime of norm `≡ 1 (mod ℓ^N)`, a Frobenius element and a tame generator commute up to
wild inertia and `ℓ^N`-th powers of inertia. Where these act trivially and the cocycle vanishes on them,
`z(γφ) = z(φγ)`, that is, `(φ − 1)z(γ) = (γ − 1)z(φ)` for the twisted action. On the line, `γ_w` acts by `1 + s_v y` times
`ρ(γ_w)` and `φ_w` by `(1 + y)ρ(φ_w)`. So the defect of the tie `z(γ_w) − s_v z(φ_w)` lies in the kernel of
`(1 + y)ρ(φ_w) − 1`, whose length is at most the valuation of its determinant. At `y = 0` the same argument puts
`z(γ_w)`, `w = P₀, P̄₀`, in the kernel of `ρ(φ_w) − 1`. [ShortProof] states (a) and (b) for the modules of functions
of 2.1, as the loss of length when the equations of the ties are added to a set of relations.

*Proof route:* (a) The hypothesis on `y` makes `ψ_x` multiplicative modulo `ℓ^M`, since
`α^{ℓ^N} − 1 = (α − 1)Σ_{j<ℓ^N} α^j` for `α = 1 + x_v ≡ 1 (mod y)`; so `B_x = O′/ℓ^M`. At `v ∈ J ∖ {P₀}`, by 2.1 (a),
`γ_v` and `γ_v^{−c}` act by `1 + e(s_v)y` (as `ρ(γ_v) ≡ 1`, `v` lying outside `S₀`) and `φ_v`, `φ_v^{−c}` by `1 + y`
times `ρ(φ_v)`, `ρ(φ_v^{−c})`, which are `≡ 1 (mod ℓ^M)` where `s_v ≠ 0`; so the operator identity of the added ties
holds at `x`. At `P₀` the slope-zero identity holds precisely when `y` acts by zero on the coefficients, equivalently
`y ∈ ℓ^M O′` on `(O′/ℓ^M)ⁿ` for `n ≥ 1`, as `γ_{P₀}` acts by `1 + y`; this is why (a) adds the ties on `J ∖ {P₀}` only,
and the ties already in `𝔏` are compatible at `x` by hypothesis. The quotient injects, through the tie defects of the
added ties, into a sum of submodules of `(O′/ℓ^M)ⁿ`: for the cocycle `z` of a class that vanishes at `γ` and a place
`w` of a tie, `z` vanishes on the wild inertia group and on the `ℓ^N`-th powers of inertia at `w` (an inertial `u`
acts by some `α ≡ 1 (mod y)`, and `z(u^{ℓ^N}) = Σ_{j<ℓ^N} α^j·z(u)`), so `z(γφ) = z(φγ)`, that is
`(φ − 1)z(γ) = (γ − 1)z(φ)` for the twisted action, and
`((1 + y)ρ(φ_w) − 1)·(z(γ_w) − s_v z(φ_w)) = s_v(1 + y)(1 − ρ(φ_w))z(φ_w) = 0`. The defect lies in the kernel of
`(1 + y)ρ(φ_w) − 1`, whose length is at most the valuation of its determinant. The bound is on the length of the
quotient: for `O′` of characteristic `ℓ`, both Selmer groups can have infinite length. (b) At the origin
`ρ(γ_{P₀}) = 1`, the added ties are compatible, and their conditions are the unramified ones (1.1). The same argument
puts the tie defect `z(γ_w)`, `w = P₀, P̄₀`, in the kernel of `ρ(φ_w) − 1`; equivalently, the quotient injects into the
singular quotients `H¹(E_w, W)/H¹_ur(E_w, W)`, `W = (O/ℓ^M)ⁿ`, which EulerSystemsAndKolyvaginSystems §1.2 identifies
with the Frobenius invariants of `W` (`W` is unramified at `P₀`, over `O/ℓ^M`, and killed by `NP₀ − 1` as `M ≤ N`).
These are the kernels of `ρ(g₀) − 1` and `ρ(g₀^{−c}) − 1` on `W`.

Let `(J, P₀)` be a set of tied primes for `S₀`, `(U_i)`, `W` and `N ≥ 1`, with characters `λ_v` and slopes `s_v = s_v(i)`.
Let `ρ`, `S`, `γ` and `𝔏` be as in 2.1 for the characters `λ_v` (`v ∈ J`), with `S ⊇ J ∪ J̄`, and let `ρ` be trivial
modulo `ℓ^M` on the inertia groups above the places outside `S₀` and at every `g` with `U_i(g)`. Prove:

1. (a) let `e : O → O′` with `O′` a discrete valuation ring, let `y ∈ O′` be such that `ℓ^M` divides `Σ_{0≤j<ℓ^N} α^j`
   for every `α ≡ 1 (mod y)`, and let `x` be the point `x_{P₀} = y`, `x_v = e(s_v)y` (`v ≠ P₀`). If `x` is a point of
   `𝔏`, then it is a point of the family `𝔏⁺` obtained from `𝔏` by adding the ties `(v, γ_v, φ_v, s_v)` and
   `(v̄, γ_v^{−c}, φ_v^{−c}, s_v)` of index `i`, `v ∈ J ∖ {P₀}`, and the quotient of the Selmer group of `𝔏` at `x` by
   that of `𝔏⁺` has `len_{O′} ≤ v_{O′}(e(P¹)(y))`, where
   `P¹(Y) = ∏_{v ∈ J∖{P₀}} ∏_{g ∈ {φ_v, φ_v^{−c}}} det((1 + Y)ρ(g) − 1)`;
2. (b) let `g₀ ∈ G_E`, `M ≤ N`, and `ρ(φ_{P₀}) ≡ ρ(g₀)`, `ρ(φ_{P₀}^{−c}) ≡ ρ(g₀^{−c}) (mod ℓ^M)`. If the origin (`e` the
   identity, `x = 0`) is a point of `𝔏`, then it is a point of the family `𝔏⁰` obtained by adding the ties
   `(P₀, γ_{P₀}, φ_{P₀}, 0)` and `(P̄₀, γ_{P₀}^{−c}, φ_{P₀}^{−c}, 0)`, whose conditions are the unramified conditions at
   `P₀` and `P̄₀`, and the quotient of the Selmer group of `𝔏` at the origin by that of `𝔏⁰` has
   `len_O ≤ v_O(det(ρ(g₀) − 1)) + v_O(det(ρ(g₀^{−c}) − 1))`.

*Needs:* 1.1, 2.1; EulerSystemsAndKolyvaginSystems §1.2 (Finite and singular parts at an unramified prime: for `T`
unramified, of finite type over a complete noetherian local ring with finite residue field of characteristic different
from that of the residue field `𝔽` of the place, with `|𝔽^×|·T = 0`, the singular quotient is `Hom(𝔽^×, T^{Fr=1})`).

[ShortProof], `New/Congruences/Selmer/Untied.lean` (`New.Selmer.IsTiedPrimes.relLength_tied_le`,
`New.Selmer.IsTiedPrimes.relLength_tieRelations_le_sum_addVal_det`, `New.Selmer.sub_one_smul_eq_of_tame`)

### 2.3 Stickelberger systems

*Origin:* definitions and conventions.

Let `E` be a CM field, `ℓ` a prime, `S₀` a finite set of finite places and `g₀ ∈ G_E`.

- For a finite set `Q` of finite places, `Cl_Q` is the group of finite ideles `u` with `uū = 1`, modulo the norm-one
  elements of `E^×` and the norm-one units that are `≡ 1` at the places of `Q`. The map `y ↦ [y/ȳ]` from finite ideles onto
  `Cl_Q` is surjective (Hilbert 90). For `c ∈ Cl_Q`, fix `g_c ∈ G_E` lifting `Art(y)` for a chosen `y` with `[y/ȳ] = c`. A
  function `F` on `G_E` is evaluated on `Θ = Σ_c a_c[c] ∈ ℤ̄_ℓ[Cl_Q]` by `F(Θ) = Σ_c a_c F(g_c)`. For a character `ψ` for `Q`,
  `ψ(Θ)` does not depend on the choices.
- For a list `ε₁, …, ε_r` of integers, `a ∈ ℚ̄_ℓ` and an integer `q`, the *Euler factor* is
  `Eul(a, q) = ∏_{i ≤ r} ∏_{δ = ±1} (1 − a^δ q^{−ε_i})`.
- A *Stickelberger system* `Y` for `(S₀, g₀)` consists of a continuous character `ϑ : G_E → ℚ̄_ℓ^×` unramified outside `S₀`
  with `ϑ(g₀) ≠ 1`, a list of integers `ε₁, …, ε_r` (the exponents), and for every finite set `Q` an element
  `Θ_Q ∈ ℤ̄_ℓ[Cl_Q]`. These satisfy `1(Θ_∅) ≠ 0` for the trivial character `1`, and the norm relation:
  `ψ(Θ_{Q∪{P}}) = ψ(Θ_Q)·Eul(ϑ(φ)ψ(φ), NP)` whenever `P ∉ Q`, `Q ∪ {P}` is auxiliary for `S₀`, `ψ : G_E → ℚ̄_ℓ` is a
  character for `Q`, and `φ` is a Frobenius element at a place above `P`.
- The *number* of `Y` is `β_Y = v(1(Θ_∅)) + 2r·v(ϑ(g₀) − 1)`; it is finite.

A *Stickelberger system* is any family with these properties. In the literature a Stickelberger element is one
particular element of the rational group ring of the Galois group of an abelian extension, for `ℚ(ζ_m)/ℚ` the element
`Σ_a (a₀/m)σ_a^{−1}` (`a₀` the representative of `a` in `[0, m)`); nothing in the definition here asks `Θ_Q` to be of
that kind. The systems the route uses are those of 5.3, made from the `L`-values of a ramified pair.

*Needs:* 1.1; IdelicReciprocityCountsAndCyclotomicClassGroups §2.2 (the Artin map on finite ideles);
GaloisRepresentationsOfUnitaryEigenforms §5.3 (Hilbert's Theorem 90 for the finite ideles, applied to the conjugation
of a CM field: a finite idele of norm one to the totally real subfield is `x/x̄`).

[ShortProof], `New/Congruences/Selmer/StickelbergerSystems.lean` (`New.Selmer.StickelbergerSystem`,
`New.Selmer.StickelbergerSystem.β`, `New.Selmer.U1ClassGroup`, `New.Selmer.groupRingEval`, `New.Selmer.eulerFactor`)

### 2.4 Stickelberger systems on a line

*Origin:* particular to this proof: the value of the polynomial character `ψ_X` at the element of a Stickelberger system
for a set of tied primes has, at some point whose coordinates have valuation at least `ρ`, valuation at most
`β_Y + s₀ρ`.

*Method of the formal proof:* on the line where every variable but `X_{P₀}` vanishes, the norm relation at the primes of
`J ∖ {P₀}`, whose Frobenius elements have `λ_{P₀} = 1` and `λ_v = 0` for the others, shows that `P(X, 0)` is congruent to
`R₀R₁` up to a power of `1 + X` modulo `(1 + X)^{ℓ^N} − 1`. `R₀` comes from `Θ_{{P₀}}` and has `v(R₀(0)) ≤ β_Y` by (b).
`R₁` comes from the Euler factors and has Gauss valuation at most `2r·#(J ∖ {P₀})·ρ`. When `v_ρ(R₀R₁) < Nρ`, the
congruence and a count of roots give a point `y` with `v(y) ≥ ρ` and `v(P(y)) ≤ v_ρ(R₀R₁)`.

Let `Y` be a Stickelberger system for `(S₀, g₀)` with `r` exponents, and `(J, P₀)` a set of tied primes for `S₀` (any
conditions, any `W`) at level `N`. Let `P = ψ_X(Θ_J) ∈ ℤ̄_ℓ[X_v : v ∈ J]` for `ψ_X = ∏_{v∈J}(1 + X_v)^{λ_v}`. Prove:

1. (a) for disjoint `Q`, `I` with `Q ∪ I` auxiliary for `S₀`, a character `ψ` for `Q` and Frobenius elements `φ_v` at places
   above the `v ∈ I`: `ψ(Θ_{Q∪I}) = ψ(Θ_Q)·∏_{v∈I} Eul(ϑ(φ_v)ψ(φ_v), Nv)`;
2. (b) if `β_Y < M ≤ N` and `v(ϑ(φ_{P₀}) − ϑ(g₀)) ≥ M`, then `v(1(Θ_{{P₀}})) ≤ β_Y`;
3. (c) if `v(ϑ(φ_{P₀}) − ϑ(g₀)) ≥ M`, `β_Y + 1 < M ≤ Nρ`, `s₀ ≥ 1`, `2r·#J ≤ s₀` and `s₀ρ < 1` (`ρ > 0` rational), then
   there is `y ∈ ℤ̄_ℓ^J` with `v(y_v) ≥ ρ` for all `v` and `v(P(y)) ≤ β_Y + s₀ρ`.

*Needs:* 1.1, 2.1, 2.3; ShortGRH background (the Gauss valuation `v_ρ` of a polynomial over `ℤ̄_ℓ`: `v(g(y)) ≥ v_ρ(g)`
for `y ∈ ℤ̄_ℓ` with `v(y) ≥ ρ`, with equality at one such point for finitely many polynomials at once; `v_ρ` is
additive on products (Conventions) and is given by `v₀(g)` and the valuations of the integral roots; [ShortProof]
`Lib/General/NumberTheory/GaussValuation.lean` (`New.Selmer.gaussVal`, `New.Selmer.gaussVal_le_eval`,
`New.Selmer.exists_forall_ellVal_eval_eq_gaussVal`, `New.Selmer.gaussVal_eq_add_sum_roots`)).

[ShortProof], `New/Congruences/Selmer/StickelbergerLine.lean`
(`New.Selmer.StickelbergerSystem.exists_point_ellVal_universalChar_le`,
`New.Selmer.StickelbergerSystem.ellVal_one_element_singleton_le`,
`New.Selmer.StickelbergerSystem.exists_congruence_lineChar_element`), `New/Congruences/Selmer/StickelbergerSystems.lean`
(`New.Selmer.StickelbergerSystem.groupRingEval_element_union`)

### 2.5 Restriction to a line

*Origin:* particular to this proof: for finitely many Selmer data and Stickelberger systems there are `s₀` and, for every
radius `r` with `s₀r < 1` and all large `N`, auxiliary primes with characters to `ℤ/ℓ^N` and, for each datum and system, a
polynomial that controls its twists at `ℓ^N`-th roots of unity and has, at a point of radius `r`, valuation at most
`β + s₀r`.

*Method of the formal proof:* a single descent (1.5), run for all the Selmer data together, supplies the tied primes;
its neighbourhood `W` of `g₀` is taken so small that, at the first prime, `ρ_i(φ_{P₀}^{±})` is congruent to
`ρ_i(g₀^{±})` modulo `ℓ^M` and `ϑ_k(φ_{P₀})` to `ϑ_k(g₀)` modulo a large power of `ℓ`. For a datum, two polynomials in
the parameter `Y` of the line of 2.2 are formed. By 2.2 (b) and the bound of the descent, the module with ties at
`J ∖ {P₀}` has length at most `β_T` modulo `ℓ^M`; `P⁰` is a polynomial of 2.1 (d) for that module attaining this length
at the origin, read on the line. `P¹` is the polynomial of 2.2 (a), whose Gauss valuation at radius `r` is at most
`2n·#J·r`. Choose `y` with `v(y) ≥ r` such that `P⁰(y)` and `P¹(y)` have the valuations that the Gauss valuations
predict, and let `x⁰` be the point of the line with parameter `y`. The polynomial `P` of the datum is a polynomial of
2.1 (d) for the module that carries no ties, exact at `x⁰`; the bound of 2.1 (d) for the tied module and 2.2 (a) give
`v(P(x⁰)) ≤ v(P⁰(y)) + v(P¹(y))`, which is at most `β_T + s₀r`. For the systems, 2.4 (c) gives the polynomial and the
point. As `M > β_T + 1`, a length below `β_T + 1` modulo `ℓ^M` bounds the length with divisible coefficients as well.

*Proof route:* the method line, on the Selmer groups of 2.1; `λ_v(γ_*) = 0` because `γ_*` is inertial at a place of
`S_T` and `λ_v` is unramified outside `v` and `v̄`. In the step, `Sel_{J, J∖{P₀}}(T, i; ℓ^M)` is the Selmer group of
the family with the ties on `J ∖ {P₀}` at the origin, and adding the ties at `P₀` gives `Sel(J)`, so 2.2 (b) and the
bound of 1.5 give the hypothesis of the step; on the line the family without ties is used, every point being a point
of it, and 2.2 (a) passes to the family with the ties on `J ∖ {P₀}`. For the last sentence of the method line, with
`T′` the twisted lattice over `O′` and `a = ℓ^M`: the invariants of `(Frac(O′)/O′)ⁿ` are `0`, `ψρ(γ_*)` being `ζ_*`
with `ζ_* − 1` a unit, and the conditions above `ℓ` modulo `a` are the inverse images of those with divisible
coefficients (1.1), so GaloisRepresentationsOfUnitaryEigenforms §9.3 identifies `Sel_Q(Tψ; O′/a)` with the
`a`-torsion of `X = Sel_Q(Tψ; Frac(O′)/O′)`. If `len_ℓ X[ℓ^M] < M`, then `X` has corank `0` and no cyclic summand of
order larger than that of `O′/ℓ^M`, so `X = X[ℓ^M]`.

Let `E`, `ℓ`, `S₀`, `g₀` be as in 1.5, `O` a coefficient ring, `T_i` (`i` in a finite set) Selmer data for `(S₀, g₀)` over
`O`, and `Y_k` (`k` in a finite set) Stickelberger systems for `(S₀, g₀)`. Let `M` be a *torsion level*:
`len_ℓ β_{T_i} + 1 < M` and `#k_O > 2n_i·v_O(ℓ^M) + 1` for all `i`. Prove that there is `s₀ ≥ 1` such that for every rational
`r > 0` with `s₀r < 1` and all large `N` there are:

- an auxiliary set `Q` for `S₀` with `2#Q ≤ s₀`, and for each `𝔮 ∈ Q` a character `λ_𝔮 : G_E → ℤ/ℓ^N` for `{𝔮}` that is onto
  on inertia at `𝔮`;
- for each datum and each system a polynomial `P ∈ ℤ̄_ℓ[X_𝔮 : 𝔮 ∈ Q]` and a point `x⁰` with `v(x⁰_𝔮) ≥ r` and
  `v(P(x⁰)) ≤ β + s₀r`, where `β = len_ℓ β_{T_i}` for a datum and `β = β_{Y_k}` for a system;

such that, for all `ℓ^N`-th roots of unity `ζ_𝔮`, with `ψ = ∏_𝔮 ζ_𝔮^{λ_𝔮}` and `x = (ζ_𝔮 − 1)_𝔮`: `ψ(Θ_Q) = P(x)` for each
system, and `len_ℓ Sel_Q(T_iψ) ≤ v(P(x))` for each datum with `v(P(x)) < len_ℓ β_{T_i} + 1`.

The formal proof states, as a step, the case of one datum `T` of rank `n` and index `i` on a given set of tied primes
`(J, P₀)` at a level `N ≥ 1`, whose condition `U_i(g)` implies `ρ(g) ≡ 1 (mod ℓ^M)`. If `len_O Sel_{J, J∖{P₀}}(T, i; ℓ^M) ≤ β_T`
(ramification allowed at `J ∪ J̄`, ties at the primes of `J ∖ {P₀}`), and `2n·#J ≤ s₀`, `r ≤ 1`, `M ≤ Nr`, then there are
`P ∈ O[X_v : v ∈ J]` and a point `x⁰ ∈ ℤ̄_ℓ^J` with `v(x⁰_v) ≥ r` and `v(P(x⁰)) ≤ len_ℓ β_T + s₀r`, such that
`len_{O′} Sel(x) ≤ v_{O′}(e(P)(x))` at every point `x` over every discrete valuation ring `O′` of characteristic `0` with
`e : O → O′`. Here `Sel(x)` is as in 2.1 for the characters `λ_v`, the places `S_T ∪ J ∪ J̄`, the conditions `L_w` of
`T`, no tie, and `γ = γ_*`: a Selmer group of classes at every point, the family having no tie.

*Needs:* 1.1, 1.5, 2.1, 2.2, 2.4; GaloisRepresentationsOfUnitaryEigenforms §9.3 (Torsion and divisible coefficients:
for a Selmer structure over a discrete valuation ring and the structure it induces modulo `a`, the map to the
`a`-torsion of the Selmer group with divisible coefficients is onto with kernel `(Bⁿ)^{G_E}/a·(Bⁿ)^{G_E}`, an
isomorphism when the invariants vanish).

[ShortProof], `New/Congruences/Selmer/Line.lean` (`New.Selmer.exists_twistPolynomials`,
`New.Selmer.exists_boundsSelmer_ellVal_eval_le`, `New.Selmer.TwistPolynomials`, `New.Selmer.IsTorsionLevel`)

### 2.6 Roots of unity at which polynomials are hardly more divisible than at given points

*Origin:* adapted from the classical Newton polygon estimate for the value of a polynomial at `ζ − 1`, `ζ` a root of
unity of `p`-power order, which reads the valuation of the value off the Gauss valuation at the radius `v(ζ − 1)` and
the roots of that valuation: here one tuple of roots of unity of bounded `ℓ`-power order at which each of
finitely many polynomials in at most `s₀` variables loses at most `ε` against its value at a given point of radius `ρ`,
whatever their degrees and number.

*Method of the formal proof:* in one variable, among the exponents `h ≤ h₀` with `ρ_h ≤ ρ`, where `ρ_h = 1/φ(ℓ^h)`, one has
few roots of valuation `ρ_h`. This follows from a harmonic sum: `δ·Σ_h 1/(h + 1)` exceeds `B`. A root of unity of order
`ℓ^h` whose `ζ − 1` is far from those roots then loses at most `δ`. In several variables, one coordinate of all points is
moved at a time, each time with loss `δ = min(ε, 1)/(s₀ + 2)`.

Let `ρ_h = 1/φ(ℓ^h)` and `v_ρ` the Gauss valuation. Prove:

1. (a) let `δ < 1`, `B ≥ 0`, `h₀ ≥ 0` and rational `ρ > 0` with `B < δ·Σ 1/(h + 1)`, the sum over `1 ≤ h ≤ h₀` with `ρ_h ≤ ρ`. If
   `g ∈ ℤ̄_ℓ[Y]` has `v_ρ(g) ≤ B`, then for one such `h` and some primitive `ℓ^h`-th root of unity `ζ`,
   `v(g(ζ − 1)) ≤ v_{ρ_h}(g) + δ`;
2. (b) given `s₀ ≥ 0`, rational `ρ > 0`, `β ≥ 0` and `ε > 0`, there is `h₀` with the following property. For any finite
   families of polynomials `P_i ∈ ℤ̄_ℓ[X_1, …, X_s]`, `s ≤ s₀`, and points `x_i ∈ ℤ̄_ℓ^s` with all coordinates of valuation at
   least `ρ` and `Σ_i v(P_i(x_i)) ≤ β`, there are `ζ_1, …, ζ_s` with `ζ_j^{ℓ^{h₀}} = 1`, `v(ζ_j − 1) ≤ ρ` and
   `v(P_i((ζ_j − 1)_j)) ≤ v(P_i(x_i)) + ε` for every `i`.

*Needs:* ShortGRH background (the Gauss valuation `v_ρ` of a polynomial over `ℤ̄_ℓ`: `v(g(y)) ≥ v_ρ(g)` for
`y ∈ ℤ̄_ℓ` with `v(y) ≥ ρ`, with equality at one such point for finitely many polynomials at once; `v_ρ` is additive
on products (Conventions) and is given by `v₀(g)` and the valuations of the integral roots; [ShortProof]
`Lib/General/NumberTheory/GaussValuation.lean` (`New.Selmer.gaussVal`, `New.Selmer.gaussVal_le_eval`,
`New.Selmer.exists_forall_ellVal_eval_eq_gaussVal`, `New.Selmer.gaussVal_eq_add_sum_roots`)).

[ShortProof], `New/Congruences/Selmer/RootsOfUnity.lean` (`New.Selmer.exists_rootsOfUnity_ellVal_eval_le_add`,
`New.Selmer.exists_rootOfUnity_eval_le_gaussVal_add`)

### 2.7 The twisting theorem, general form

*Origin:* particular to this proof: one anticyclotomic character of `ℓ`-power order, tamely ramified at an auxiliary set,
whose first `m` powers all make the Selmer groups of finitely many Selmer data no longer than `β_T + ε`, keep the values
at finitely many Stickelberger systems of valuation at most `β_Y + ε`, and have values within `ε` of `1` at the tame
generators.

*Method of the formal proof:* take `s₀` from 2.5, then `r` with `s₀r ≤ ε/2`, then `h₀` from 2.6 applied, at radius `r/m`,
to the polynomials of all data and systems composed with `X ↦ (1 + X)^j − 1` for `1 ≤ j ≤ m`, so that one tuple of roots
of unity serves all powers. Then take a level `N ≥ h₀` with its polynomials from 2.5. The character is
`ψ = ∏_𝔮 ζ_𝔮^{λ_𝔮}`. Its `j`-th power is ramified at every `𝔮`, because `v(ζ_𝔮^j − 1) ≤ r < ∞`. The tame values add up to
at most `2#Q·r ≤ ε`.

Let `E`, `ℓ`, `O`, `S₀ ⊇ {w | ℓ}`, `g₀`, `T_i`, `Y_k` and a torsion level `M` be as in 2.5, and let `m ≥ 1` and `ε > 0`. Prove
that there are an auxiliary set `Q` for `S₀` and a character `ψ : G_E → ℚ̄_ℓ` such that each `χ = ψ^j`, `1 ≤ j ≤ m`:

1. (a) is a character for `Q`, has `ℓ`-power order, and is ramified at every place of `Q`;
2. (b) satisfies `len_ℓ Sel_Q(T_iχ) ≤ len_ℓ β_{T_i} + ε` for every `i`;
3. (c) satisfies `v(χ(Θ_Q)) ≤ β_{Y_k} + ε` for every `k`;
4. (d) satisfies `Σ_{w ∈ Q ∪ Q̄} v(χ(γ_w) − 1) ≤ ε` for any tame generators `γ_w` at any places above the `w`.

**In standard terms.** For a Bloch–Kato datum (1.1), (b) bounds the Bloch–Kato Selmer group of `χρ_i` with
coefficients `Frac(O′)/O′`, relaxed at the places of `S_{T_i} ∪ Q ∪ Q̄` not above `ℓ` (6.1 (c)).

*Needs:* 2.5, 2.6.

[ShortProof], `New/Congruences/Selmer/GeneralTheorem.lean` (`New.Selmer.exists_anticyclotomic_twist`,
`New.Selmer.IsSmallTwist`, `New.Selmer.exists_rootsOfUnity_ellVal_eval_le`)

## Layer 3: Bloch–Kato classes, cup products and lifting in large weight

Local theory at one place above a prime `p`. The central quantities are the dual defect, which is the length of the
Bloch–Kato classes of a lattice modulo those whose cup products with the Bloch–Kato classes of a class of lattices
vanish, and the cup exponent, a power of `p` that carries all Bloch–Kato classes into the cup-orthogonal ones. The
jumps of the lattices lie in a low window `[−η, η]` and in far windows of opposite signs near large weights. The
bounds are proved for sides of a Kummer chart and then passed to lattices.

### 3.1 Lattices over a local Galois group, Bloch–Kato classes, classes of lattices and cup-orthogonality

*Origin:* definitions and conventions.

Let `p` be a prime and `Γ` a group with a homomorphism `j : Γ → G_{ℚ_p} = Gal(ℚ̄_p/ℚ_p)` of open image. "Near `1`" is the
filter of preimages of neighbourhoods of `1`. `O` is the ring of integers of a finite extension of `ℚ_p`, and `χ` is the
cyclotomic character, through `j`. A *lattice* is a finite free `O`-module `L` with an `O`-linear action of `Γ`. `B_max` is
Colmez's period ring, and `Γ` acts on `B_max ⊗_{ℤ_p} L` diagonally, through `j` on the first factor.

- `L` is *admissible along* a filter `F` on `Γ` if the elements of `B_max ⊗ L` fixed by `F`-almost all `g` span
  `B_max ⊗ L` over `B_max`. `L` is *potentially crystalline* if it is admissible along "near `1`". The *finite part*
  `H¹_f(Γ, L) ⊆ H¹(Γ, L)`, in the cohomology of the group `Γ`, is that of CrystallineRepresentationsAndKisinModules
  §3.1: a class lies in it exactly when its image in `H¹(Γ, B_max ⊗ L)` is zero, that is, when for one, equivalently
  every, cocycle `c` representing it some `y ∈ B_max ⊗ L` has `1 ⊗ c(g) = gy − y` for all `g` (§4.1 (e) there).
- For a `ℤ_p`-algebra map `γ : O → ℂ_p` and `u ∈ ℤ`, the *jump multiplicity* `j_γ(L, u)` is the dimension over `ℚ̄_p` (`0`
  if infinite) of the space of `γ`-semilinear maps `f : L → ℂ_p` with `f(gx) = χ(g)^{−u}·g(f(x))` for `g` near `1`. `L` *has
  the jumps* `J` at `γ`, a multiset of integers, if `j_γ(L, u)` is the multiplicity of `u` in `J` for every `u`.
- For `s ∈ Γ` with `j(s)` in the inertia group and a potentially crystalline `L`, `s` acts on the periods of `L` (the
  elements of `B_max ⊗ L` fixed near `1`) by a `B_max`-linear operator `β_s`. A polynomial `Q` over `O` *kills* `s` on `L` if
  `Q(β_s) = 0`.
- For a filter `F` on `Γ`, a relation `K(s, Q)` between elements of `Γ` and polynomials over `O`, and finite sets `U(γ) ⊂ ℤ`
  for the embeddings `γ`, the *class* `𝒞(F, K, U)` consists of the lattices that are admissible along "near `1`" `⊔ F`,
  whose jumps at every `γ` lie in `U(γ)`, and on which `Q` kills `s` whenever `K(s, Q)` holds and `j(s)` is inertial.
  `𝒞(⊤, ⊥, U)` is the class of lattices crystalline over `Γ` (`F`-almost all means all) with jumps in `U`, with no condition
  on inertia.
- A property `K` of polynomials over `O` is a *tame type* for `(p, r, N)` if `K(X^e − 1)` holds for
  `e = lcm_{1≤i≤r}(p^i − 1)` and `K(q)` holds for the image in `O[X]` of some monic `q ∈ ℤ_p[X]` of degree at most
  `N`. Here a tame type is a property of polynomials, those allowed to kill an inertia element on the periods, and the
  tame inertial types of 3.7 are classes of lattices given by such properties; in the literature a tame inertial type
  is the isomorphism class of a representation of the inertia group, with open kernel and extending to the Weil group,
  that is trivial on wild inertia, and the tame inertial type of a potentially crystalline representation gives a tame
  type in the sense here (6.3 (c)). The set of lattices of one tame inertial type does not serve in place of such a
  class, because one class is used for lattices whose ranks and inertial types need not agree: the lattices of all
  the `u_x ∘ η` and of `ρ ∘ η` in 4.7, the lattices `L_∗` and `L_c` of 4.6 in its tame case, and all the `u_x` with
  the summands of a block-diagonal lattice in CongruencesOfTwistedThetaLifts §6.2 (c). On inertia a class asks only
  that the polynomials allowed by `K` kill each inertia element on the periods of each member.
- `L^∨(1) = Hom_O(L, O(1))` is the Tate dual; it is potentially crystalline when `L` is
  (CrystallineRepresentationsAndKisinModules §3.6 (c)). `Y ⊗ L = Y ⊗_O L` with the diagonal action.
- A *pairing* `P` of `Y` and `L` modulo `p^m` is an exponent `m`, an `O`-linear `ψ : Y ⊗_O L → O(1)` whose reduction
  modulo `p^m` is `Γ`-equivariant, and a `ℤ_p`-linear `f : O → ℤ_p`. Its *bilinear form*
  `b_P(y, x) = f(ψ(y ⊗ x)) mod p^m` is an equivariant map `Y/p^m × L/p^m → ℤ/p^m(1)`.

In the next two bullets, `j` is an open embedding, `K_Γ` is the field fixed by `j(Γ)`, `Γ` carries the
topology of `j(Γ) = G_{K_Γ}`, and `Y`, `L` are potentially crystalline lattices.

- `H¹_f(K_Γ, L) ⊆ H¹(K_Γ, L)` is the Bloch–Kato condition (CrystallineRepresentationsAndKisinModules §3.1, §4.1 (e)),
  `x ↦ x̄` is the reduction `H¹(K_Γ, L) → H¹(K_Γ, L/p^m)`, and
  `∪_P : H¹(K_Γ, Y/p^m) × H¹(K_Γ, L/p^m) → H²(K_Γ, ℤ/p^m(1))` is the cup product through `b_P`, with values in a group
  identified with `ℤ/p^m` by the invariant (ClassFieldTheory §5.1).
- For a class `𝒬`, `H¹_f(K_Γ, L)^{⊥𝒬}`, the module of the *cup-orthogonal* classes, consists of the
  `x ∈ H¹_f(K_Γ, L)` with `ȳ ∪_P x̄ = 0` for every `Y ∈ 𝒬`, every `m ≥ 0`, every pairing `P` of `Y` and `L` modulo
  `p^m` and every `y ∈ H¹_f(K_Γ, Y)`. The *dual defect* is `δ_𝒬(L) = len_O(H¹_f(K_Γ, L)/H¹_f(K_Γ, L)^{⊥𝒬})`. `L` has
  *cup exponent* `e` for `𝒬` if `p^e·H¹_f(K_Γ, L) ⊆ H¹_f(K_Γ, L)^{⊥𝒬}`.
- A finite set `V ⊂ ℤ` *fits the windows* `(η, ε, b, W)`, for `η, b, W ≥ 0` and a sign `ε`, if
  `V ⊆ [−η, η] ∪ ε·[b, b + W]`. The *gap condition* `NoMult(p, n, b)` says that `p` divides no nonzero integer within
  distance `n` of `0`, `b` or `−b`.

Lattices, Tate duals, classes, pairings modulo `p^m`, cup-orthogonality, the dual defect and the cup exponent are
the definitions of IdelicReciprocityCountsAndCyclotomicClassGroups §5.1 (1)–(3), for `O` and `j` as in this
section, repeated here for the reader.

**In standard terms.** Let `j` be an open embedding, so that `Γ` is the absolute Galois group of the field `K_Γ` fixed
by `j(Γ)`. Admissibility, jumps and killing polynomials are compared with crystalline and potentially crystalline
representations, with Hodge–Tate weights and with the Weil–Deligne representation of Fontaine's recipe in
CrystallineRepresentationsAndKisinModules §§3.5, 3.4 and 3.7. The class `𝒞(⊤, ⊥, U)` contains the lattices in
crystalline representations with jumps in `U`, and `𝒞(⊥, K, U)` the lattices in potentially crystalline
representations with jumps in `U` whose Weil–Deligne representation `r` has `Q(r(j(s))) = 0` whenever `K(s, Q)` holds
and `j(s)` is inertial (6.3).

*Needs:* CrystallineRepresentationsAndKisinModules §§1.3, 3.1, 3.7 (Colmez's period ring `B_max = B^+[1/μ]`, where `B^+ = A_max[1/p]`, `A_max` is the
ring supplied there, presented as the `p`-adic completion of `A_inf[X]/(pX − ξ)`, and `μ = [ε] − 1`, with its
actions of `G_{ℚ_p}` and of the Frobenius `φ`;
it is used in place of Fontaine's `B_cris`. Over it, the definitions of this section: admissibility along a filter,
potentially crystalline lattices and the jump multiplicities `j_γ(L, u)`; the finite part `H¹_f(Γ, L)` of §3.1 there,
and its `B_max` criterion. For a potentially crystalline
`L`, `s ∈ Γ` and `m ≥ 0` such that `j(s)^{−1}` is a Frobenius element for `p^m` (for `m = 0`: `j(s)` is inertial),
there is exactly one `B_max`-linear operator `β_{s,m}` of `B_max ⊗ L` that acts as `φ^m s ⊗ s` on the periods of `L`;
`β_{st,m+k} = β_{s,m}β_{t,k}`; and `β_{s,0} = 1` for inertial `s` near `1`. A polynomial `Q` over `O` kills `(s, m)`
on `L` if `L` is potentially crystalline and `Q(β_{s,m}) = 0`; this section uses `m = 0` and writes `β_s = β_{s,0}`;
[ShortProof] `Lib/PadicHodge/PeriodRings/CrystallineRings.lean` (`New.Period.Amax`, `New.Period.BPlus`,
`New.Period.Bmax`), `Lib/PadicHodge/Crystalline/Basic.lean` (`New.Period.IsAdmissible`,
`New.Period.IsPotentiallyCrystalline`, `New.Period.crysCocycles`, `New.Period.jump`, `New.Period.HasJumps`,
`New.Period.IsWeilPair`, `New.Period.linearFrob`, `New.Period.IsPotentiallyCrystalline.linearFrob_eq`,
`New.Period.IsKilledBy`), `Lib/PadicHodge/Crystalline/Regularity.lean` (`New.Period.linearFrob_apply`,
`New.Period.linearFrob_mul`, `New.Period.IsPotentiallyCrystalline.eventually_linearFrob_eq_one`));
CrystallineRepresentationsAndKisinModules §4.1 (The finite condition: saturation, extensions, reduction modulo `p^m`
and the Bloch–Kato condition), (e), for the `B_max` criterion and the Bloch–Kato group `H¹_f(K_Γ, L)` of a lattice
with continuous action; CrystallineRepresentationsAndKisinModules §3.6 (c) (twisted duals: the Tate dual of a
potentially crystalline lattice is potentially crystalline); ClassFieldTheory
§5.1 (Mathematical interface), for `H²(K, μ_n) ≅ ℤ/n`.

[ShortProof], `Lib/ClassField/LocalDuality/CrystallineDuality.lean` (`New.Lift.InClass`, `New.Lift.Pairing`,
`New.Lift.Pairing.IsCupCoboundary`, `New.Lift.cupOrthogonal`, `New.Lift.dualDefect`, `New.Lift.HasCupExponent`),
`New/Congruences/Lifting/SidePoints.lean` (`New.Lift.FitsWindows`, `New.Lift.NoMultipleNear`),
`New/Congruences/Lifting/CupOrthogonalityBounds.lean` (`New.Lift.IsTameType`)

### 3.2 Kummer charts, letters and sides

*Origin:* definitions and conventions.

Let `Γ`, `j` be as in 3.1, `K` the fixed field of `j(Γ)`, `A_inf = W(O_{ℂ_p}^♭)`, `θ : A_inf → O_{ℂ_p}` Fontaine's map, and
`Λ = W(𝔽_{p^f})` inside `A_inf`. `[ε]` is the Teichmüller lift of the element `ε` of `O_{ℂ_p}^♭` given by a fixed
compatible system of primitive `p^n`-th roots of unity, `n ≥ 0`.

- A *Kummer chart* `k` of `Γ` is a subring `Λ[[z]] ⊂ A_inf`, where `z` is a non-unit Teichmüller lift, together with an
  element `E = z^e A + p` (`A` a unit) that generates `ker θ` and a subgroup `Γ′ ⊆ Γ` of index prime to `p`. The subgroup
  `j(Γ′)` fixes `Λ` and `θ(z)` and contains every element of `G_{ℚ_p}` that does; `Γ′` contains all `g` near `1`; and for
  every `l ≥ 0` some `g ∈ Γ′` has `g(z) = [ε]^l z`. Here `e` is the *ramification index*, `f` the *residue degree*, and
  `d = 0` if `e = 1`, `d = v_p(e) + 1` otherwise. The chart is *unramified* if `E = z + p` and `e = 1`.
- The *letters* of `k` are the elements of `𝔽_{p^f}^×`, permuted by `i ↦ i^p`. For `a ≥ 0`, `i^{(−a)}` is the letter whose
  `p^a`-th power is `i`, the letter `a` steps before `i`. For a *letter root* `ζ ∈ O` with `ζ^{p^f − 1} = 1`, an embedding `g : O → ℂ_p` *lies over* the letter
  `i` if `g(ζ) = θ([i])`, the image of the Teichmüller lift. For sets `U(g)`, the *letter jumps* `U_k(i)` at `i` are `{0}`
  together with the union of the `U(g)` over the `g` that lie over `i`.
- A *side* `S` of `k` over `(O, ζ)` consists of the following. A lattice `Y` crystalline over `Γ′`. Finite sets of
  integers, one for each embedding, containing the jumps of `Y` there, and one for each letter, `U_S(i) ∋ 0`, containing
  those of the embeddings over `i`. A lattice `C` with the trivial action (the parameters). An extension of lattices
  `0 → Y → X_S → C → 0` over `Γ`, an exact sequence of `O`-modules with `O`-linear actions of `Γ`, whose connecting
  homomorphism `κ_S : C → H¹(Γ, Y)`, sending `c` to the class of `g ↦ g·s(c) − s(c)` for any `O`-linear section `s`,
  takes values in the finite part `H¹_f(Γ, Y)` (3.1); when `j` is an open embedding this is the Bloch–Kato group
  `H¹_f(K_Γ, Y)` (CrystallineRepresentationsAndKisinModules §4.1 (e)). By §4.1 (c) there, `X_S` is crystalline over
  `Γ′`. The *jump multiplicity* of `S` at `(i, u)` is `Σ_{g over i} j_g(Y, u)`. A *pairing of sides* `S`, `S′` is a
  pairing of their lattices `Y`, `Y′`. For `c ∈ C`, `c′ ∈ C′` and `N ≥ 0`, the pairing has a *scaled cup product zero
  of exponent* `N` at `(c, c′)` if `j` is not injective, or if `j` is injective and, for the topology of
  `j(Γ) = G_{K_Γ}` on `Γ`, `p^N·(κ_S(c)‾ ∪_P κ_{S′}(c′)‾) = 0` in `H²(K_Γ, ℤ/p^m(1))`, `m` the exponent of the pairing.

[ShortProof] gives a side by an `O`-linear map `α_S` from `C` to the crystalline cocycles of `Y` (6.2), with the
extension `Y × C`, `g(y, c) = (gy + α_S(c)(g), c)`, whose connecting homomorphism is `c ↦ [α_S(c)]`; as `C` is free,
every side is isomorphic to one of this form, over `Y` and `C`, and two extensions with the same connecting
homomorphism are isomorphic. Its scaled cup condition asks that the 2-cochain of 6.2 (b) for `α_S(c)` and
`p^N·α_{S′}(c′)` be a coboundary, which 6.2 (b) turns into the condition here.

*Needs:* 3.1; CrystallineRepresentationsAndKisinModules §2.4 (existence of a Kummer chart for every `Γ`, with `ef = [G_{ℚ_p} : j(Γ)]`, unramified
when `j(Γ)` contains inertia); CrystallineRepresentationsAndKisinModules §4.1 (The finite condition: saturation,
extensions, reduction modulo `p^m` and the Bloch–Kato condition), (c) and (e) (an extension of a module with the trivial
action by `Y` whose connecting homomorphism takes values in the finite part is admissible along every filter along which
`Y` is; the finite part of `G_{K_Γ}` is the Bloch–Kato group).

[ShortProof], `Lib/PadicHodge/Kisin/KummerChartExistence.lean` (`New.Lift.KummerChart`,
`New.Lift.KummerChart.IsUnramified`, `New.Lift.KummerChart.differentBound`, `New.Lift.exists_kummerChart`),
`New/Congruences/Lifting/CupProductBound.lean` (`New.Lift.KummerChart.PairingSide`,
`New.Lift.Pairing.IsScaledCupCoboundary`), `New/Congruences/Lifting/CupOrthogonalityBounds.lean`
(`New.Lift.KummerChart.letterJumps`)

### 3.3 Exponent bounds by cuts for paired sides: sparse b-letters

*Origin:* particular to this proof: when the large Hodge–Tate jumps sit at letters no three of which follow one another
closely under Frobenius, an explicit power of `p`, independent of the rank, makes the cup products of the classes of two
paired sides vanish.

*Method of the formal proof:* the scheme of cuts, 3.3a (h), with all shifts `0`. The cuts are the letters followed by `J`
letters that are not b-letters. The sizes are `W = 5η`, `n = G = 10η`, `b + 5η` in place of `b`,
`s₀ = ⌊(b + 10η)/(p − 3)⌋ + 1`, `ω = η` and `κ = 12((J + 1)X + δ) + 1`, so that `51κ ≤ 10³(δ + (J + 1)X)`. Sparseness
gives a cut `1` to `2J + 1` letters back from each letter, and shows that a b-letter after the nearest cut is the letter
itself or lies `J + 1` letters after the cut. So each gap is plain, or, on an unramified chart with `10p^Jη ≤ b`, long.

Let `k` be a Kummer chart of `Γ`, `S`, `S′` sides of `k` over `(O, ζ)` with a pairing, `T` a set of letters (the
b-letters), `ε` a sign for each letter, and `η, V, X, δ, b, J, G ≥ 0` with `η ≥ 1`, `J ≥ 1` and `G + V ≤ η`. Let `U_S(i)` fit
the windows `(η, −ε(i), β(i), V)` and `U_{S′}(i)` fit `(η, ε(i), β(i), V)`, where `β(i) = b` for `i ∈ T` and `β(i) = G`
otherwise. Assume:

- no `i ∈ T` has `i^{p^s} ∈ T` and `i^{p^{s+t}} ∈ T` with `1 ≤ s, t ≤ J`;
- either `k` is unramified, `p ≥ 7` and `10p^Jη ≤ b`, or `ε` is constant and `8e ≤ p^{J+1}`;
- `2e(b + 5η) ≤ p^{J+1}δ` and `20(J + 1 + d)η + ⌊log_p(2(b + 5η))⌋ ≤ X`.

Prove that for all `c ∈ C`, `c′ ∈ C′` the pairing has a scaled cup product zero of exponent `10³(δ + (J + 1)X)`.

*Needs:* 3.1, 3.2, 3.3a (h).

[ShortProof], `New/Congruences/Lifting/CutExponentBounds.lean`
(`New.Lift.KummerChart.PairingSide.SidePairing.isScaledCupCoboundary_sparse_thick`)

### 3.3a The walk: cuts, standard points, stops and safe moves

*Origin:* particular to this proof: the cup product of the classes of two paired sides vanishes, after an
explicit power of `p`, once points of the Breuil–Kisin modules of the two extensions are chosen at a set of letters
(the cuts) and joined along Frobenius orbits by moves whose pairings are small. This section states the objects and
the lemmas of that method which 3.3, 3.4, 3.5, 3.6 and 3.7 use.

*Method of the formal proof:* (a) solves `(φ − 1)y = B(w, φx′ − w′) + B(x, w′ − x′)` in `𝕎 ⊗ ℤ/p^m(1)` and corrects
the natural cochain by `y`; the safe moves make the corrected cochain fixed by `φ` up to small terms, hence constant.
(b) pairs the move and the point at rest with `φ^l` of a point of the Tate dual side, whose first component acts as the
projector to a letter. (c) (ii) uses an operator `p^c + υ·Σ_l (t_l − 1)/(zτ)` with `t_l ∈ Γ′` and `υ ∈ A_inf`. (d)
shows that a power of `z` lifts constants modulo a power of `p` and removes the modulus by Nakayama's lemma. (e) applies
(a) to the sums over the letters of the points, each carried by Frobenius from the last cut. (g) expands in powers of
`E`, multiplies by a monic `f(E)` and takes a Taylor coefficient. (h) takes the points of (c) at the cuts, the stops of
(f) at plain gaps and those of (g) at long gaps, and applies (e). (i) is (e) with a cut at every letter. [ShortProof]
takes the extension `X_S = Y × C` of 3.2, pairs elements of `M(X_S)` through their projections to `M(Y)` (in (a) also
elements that do not lie over `0`), and concludes that the 2-cochain of 6.2 (b) is a coboundary; the conclusions
depend only on the connecting homomorphisms of the sides, and 6.2 (b) turns them into the conditions stated here.

Let `k` be a Kummer chart of `Γ` with ring `Λ[[z]]`, and `(O, ζ)`, `e`, `f`, `d` as in 3.2. Write `𝕎 = W(ℂ_p^♭)`, `φ`
for its Frobenius, `τ = [ε^{1/p}] − 1`, `Fil^n = Fil^n B_dR` for `n ∈ ℤ`, and `[P] = 1` if `P` holds, `0` otherwise.

**Breuil–Kisin modules, orders and depth.** The localised Breuil–Kisin module `𝒩(L)` below consists, like the
Breuil–Kisin module of CrystallineRepresentationsAndKisinModules §5.6, of elements on which every form takes values in
the value field `𝒦₀`; [ShortProof] calls both of them Kisin modules, `𝒩(L)` being
`New.Lift.KummerChart.JumpLattice.kisinLoc`. `𝒩(L)` is obtained from the Breuil–Kisin module of `L` restricted to
`Γ′`, in the sense of that section, by the localisation defined below, which allows products of elements `φ^a(E)`;
§5.8 there characterises that module as the elements of its `A_inf`-span on which every form takes values in `𝒦₀`.
Let `L` be a lattice over `O` that is crystalline over `Γ′`, with a finite set `U_L(i) ⊂ ℤ` for each letter `i` that
contains the jumps of `L` at the embeddings over `i`.

- `M(L) = 𝕎 ⊗_{ℤ_p} L`, on which `φ` acts through `𝕎` and `Γ` diagonally. `M(L)_i`, the *part at the letter* `i`, is
  the submodule on which `1 ⊗ ζ` acts as the Teichmüller lift `[i]`; `M(L)` is the direct sum of the `M(L)_i`, and
  `x ↦ x_i` is the projection.
- A *form* on `L` is an `A_inf`-linear map `μ : M(L) → B_dR` with `μ(1 ⊗ gx) = g·μ(1 ⊗ x)` for `g ∈ Γ′`, `x ∈ L`. It has
  *type* `u` at `i` if `μ((1 ⊗ x)_i) ∈ Fil^{−u}` for all `x ∈ L`.
- `𝒩_A(L)` is the `A_inf`-module of the `x ∈ M(L)` such that, for some product `r` of elements `φ^a(E)`, `a ≥ 0`, some
  power of `τ` multiplies `rx` into `A_inf ⊗ L`, and `μ(φ^n(rx)) ∈ B_dR^+` for all `n ≥ 1` and all forms `μ`. The
  *localised Breuil–Kisin module* `𝒩(L)` is the `Λ[[z]]`-module of the `x ∈ 𝒩_A(L)` with `μ(x) ∈ 𝒦₀` for all forms
  `μ`. Here `𝒦₀` is the subfield of `B_dR` generated, over the subfield of `ℚ̄_p` fixed by `j(Γ′)`, by `Λ[[z]]` and
  by the ring of the elements of `B^+ = A_max[1/p]` whose multiplication commutes with every `Λ[[z]]`-linear
  endomorphism of `B^+` that preserves the image of `A_max`.
- *Orders* are a function `o(a, u) ∈ ℤ` of a *level* `a ≥ 0` (it stands for the prime `φ^a(E)`) and of `u ∈ ℤ`. An
  `x ∈ M(L)` *has orders* `o` at `i` if `x ∈ 𝒩_A(L) ∩ M(L)_i` and `μ(φ^{−a}x) ∈ Fil^{o(a,u)}` for all `a`, all
  `u ∈ U_L(i^{(−a)})` and all forms `μ` of type `u` at `i^{(−a)}`. It *has depth* `o` at `i` if `gx − x` has
  orders `o` at `i` for every `g ∈ Γ′`.
- Particular orders: `r_s(a, u) = s·[a = 0] − u` for `s ∈ ℤ`; the *standard orders of level* `l`, `σ_l(a, u) = 0` for
  `a < l` and `−u` for `a ≥ l`; the *standard depth* `D_{s,η,l}(a, u) = −u + s·[a = 0] + η·[a < l]`; the *stop orders*
  `q_{η,l}(a, u) = max(0, −u − η)` for `a < l` and `−u` for `a ≥ l`; the *rule bound* `R_{l,s}(a, w) = 1` for `a < l`,
  `s − w` for `a = l`, `−w` for `a > l`. For orders `o`, `l ≥ 0` and `n ∈ ℤ`, the *shift* `o[l, n]` is `n` at the levels
  `a < l` and `o(a − l, u)` at the levels `a ≥ l`.
- The *cost* of the step `n ∈ ℤ` at the level `a` is `c_a(n) = v_p(n) + d + 3a`, with `v_p(0) = 0`.

**Points of a side.** Let `S` be a side of `k` over `(O, ζ)`, with lattice `Y`, sets `U_S(i)`, parameters `C` and
extension `X_S` (3.2).

- The *extension* of `S` is its lattice `X_S`, with the sets `U_S(i)`; `C` is taken with the sets `{0}`.
  `pr : M(X_S) → M(C)` is induced by `X_S → C`, and its kernel is `M(Y)`. The *constant* of `c ∈ C` at `i` is
  `(1 ⊗ c)_i`.
- A *point of `S` over `p^e c` at `i` with orders `o` and depth `o′`* is an `x ∈ 𝒩(X_S)` with `pr(x) = p^e(1 ⊗ c)_i`
  that has orders `o` and depth `o′` at `i`. A *standard point* for `(e, s, η, l)` is one with orders `r_{−η}` and depth
  `D_{s,η,l}`. A *stop* for `(e, η, l)` is one with orders `q_{η,l}` and depth `q_{η,l}`. A vector `w ∈ M(X_S)` *lies
  over `0` with orders `o` at `i`* if `pr(w) = 0` and `w` has orders `o` at `i`.
- `p^κE^s` *kills the cokernel of `S` at `i`* if, for every `c ∈ C`, `p^κE^s(1 ⊗ c)_i = pr(x)` for some `x ∈ M(X_S)`
  with orders `σ_0` at `i`.
- An additive map `A : 𝒩(X_S) → 𝒩(X_S)` is an *operator of cost* `e` if, for every letter `i`, all orders `o` and every
  `x ∈ 𝒩(X_S)` of depth `o` at `i` whose image `pr(x)` is a constant at `i`, the vector `Ax − p^e x` lies over `0` with
  orders `o` at `i`.

**Pairings.** Let `P` be a pairing of sides `S`, `S′` (3.2), with exponent `m`, form `ψ` and map `f`.

- The *Tate dual side* of `P` has the lattice `(Y ⊗ Y′)^∨(1)`, the parameters `O`, the extension
  `(Y ⊗ Y′)^∨(1) + O·(p^{−m}ψ, 1) ⊆ (Y ⊗ Y′)^∨(1)[1/p] ⊕ O`, whose connecting homomorphism sends `1` to the class of
  `c_P : g ↦ p^{−m}(gψ − ψ)`, and the sets `{0} ∪ {−u − u′ − 1 : u ∈ U_S(i), u′ ∈ U_{S′}(i)}`.
- `B_P : M(Y) × M(Y′) → 𝕎 ⊗ ℤ/p^m(1)` is the `𝕎`-bilinear extension of `(y, y′) ↦ f(ψ(y ⊗ y′)) mod p^m`. A pair
  `(w, w′) ∈ M(Y) × M(Y′)` is *safe for* `κ` if `p^κ·B_P(w, w′)` lies in `W(𝔪^♭)·(1 ⊗ 1)`, where `𝔪^♭` is the maximal
  ideal of `O_{ℂ_p}^♭`.
- For `v ∈ M(Y)` and `v′ ∈ M(Y′)`, the *move of the first side by `v` with `q′` at rest* is safe for `κ` if the pairs
  `(v, gq′ − q′)`, `g ∈ Γ′`, are, and the *move of the second side by `v′` with `q` at rest* is safe for `κ` if the
  pairs `(gq − q, gv′)`, `g ∈ Γ′`, are. Below, the elements at rest lie over constants, which `Γ′` fixes (`j(Γ′)`
  fixes `Λ`), so that `gq − q` and `gq′ − q′` lie in `M(Y)` and `M(Y′)`; and every move is by an element over `0` or by
  the difference of two elements over the same constant.
- A *safe path for `κ` from `(y, y′)` by `(w, w′)` to `(x, x′)`* consists of four safe moves: of the first side by
  `y − w` with `y′` at rest, of the second by `y′ − w′` with `w` at rest, of the first by `w − x` with `w′` at rest, and
  of the second by `w′ − x′` with `x` at rest.

Let `S`, `S′` be sides of `k` over `(O, ζ)` with a pairing `P`, and `c ∈ C`, `c′ ∈ C′`. Prove:

1. (a) (the pairing lemma) let `x, w ∈ M(X_S)` have `pr(x) = pr(w) = p^{e₁}(1 ⊗ c)` and `x′, w′ ∈ M(X_{S′})` have
   `pr(x′) = pr(w′) = p^{e₂}(1 ⊗ c′)`. If the moves of the second side by `hx′ − x′`, `h ∈ Γ′`, with `x` at rest are
   safe for `e₃`, and there is a safe path for `e₃` from `(φx, φx′)` by `(w, w′)` to `(x, x′)`, then the pairing has a
   scaled cup product zero of exponent `N` at `(c, c′)` for every `N ≥ e₁ + e₂ + e₃`;
2. (b) (the rule) let `l ≥ 0`, and let `ν` be a point of the Tate dual side over `p^κ·1` at `i^{(−l)}` with orders
   `o_ν` that do not increase in `u` at any level, and any depth. Let `w` lie over `0` with orders `o` at `i` in
   `M(X_S)`, and let `x′` be a point of `S′` over `p^{e′}c′` at `i` with any orders and depth `o′`. If
   `o_ν[l, 0](a, −u − u′ − 1) + o(a, u) + o′(a, u′) > 0` for all `a ≥ 0`, `u ∈ U_S(i^{(−a)})` and
   `u′ ∈ U_{S′}(i^{(−a)})`, then the move of the first side by `w` with `x′` at rest is safe for `κ`. In
   particular this holds if `p^κE^t` kills the cokernel of the Tate dual side at `i^{(−l)}` and
   `o(a, u) + o′(a, u′) ≥ R_{l,t}(a, u + u′)` for all such `a`, `u`, `u′`. The same holds with the sides exchanged: for
   a point `x` of `S` of depth `o` and a `w′ ∈ M(X_{S′})` over `0` with orders `o′`, the move of the second side by
   `w′` with `x` at rest is safe for `κ`;
3. (c) (points and depth) (i) if `p^κE^s` kills the cokernel of `S` at `i`, then `S` has a point over `p^κc` at `i`
   with orders `r_{−s}` and depth `r_{−s}`. (ii) (The depth lemma.) For `a ≥ 0` and `n ∈ ℤ` there is an operator `B` of
   cost `c_a(n)` such that, for every `x ∈ 𝒩(X_S)` and every form `μ` on `X_S`, if `μ(φ^{−a}(gx − x)) ∈ Fil^n` for all
   `g ∈ Γ′`, then `μ(φ^{−a}(gBx − Bx)) ∈ Fil^{n+1}` for all `g ∈ Γ′`. Operators of costs `e`, `e′` compose to one of
   cost `e + e′`. For a finite set `I` of steps `(a, n)` there is an operator of cost `Σ_{(a,n) ∈ I} c_a(n)` that sends
   every `x` of depth `o` at a letter `i`, over a constant at `i`, to an element of depth `o′` at `i`, whenever `I`
   contains all `(a, n)` with `o(a, u) ≤ n < o′(a, u)` for some `u ∈ U_S(i^{(−a)})`. (iii) If `S` has a point
   over `p^e c` at `i` with orders `o₁` and depth `o`, `I` is as in (ii) and `e′ ≥ e + Σ_{(a,n) ∈ I} c_a(n)`, then `S`
   has a point over `p^{e′}c` at `i` with depth `o′` and with orders `o′(a, u)` where `o₁(a, u) > 0` and
   `min(o′(a, u), 0)` elsewhere. (iv) If `x` is a point over `p^e c` at `i^{(−l)}` with orders `o` and depth `o′`,
   then `φ^l x` is a point over `p^e c` at `i` with orders `o[l, 0]` and depth `o′[l, 1]`. (v) (The gap rule.) Let `x`
   be a point at `i` whose orders are at least `r_{−t}` and whose depth is at least `r_0` on the sets
   `U_S(i^{(−a)})`, for an integer `t`. If `h ≥ 0` and no element of `U_S(i)` lies in `[−t, −h)`, then `x` has
   orders `r_{−h}`, with the same depth;
4. (d) (killers on an unramified chart) if `k` is unramified, `p ≥ 5` and every element of every `U_S(j)` is at most
   `(p − 3)(s + t)`, then `p^sE^t` kills the cokernel of `S` at every letter;
5. (e) (the walk) let some letters be *cuts*, and for every letter `i` let `l(i) ≥ 1` be least such that
   `i^{(−l(i))}` is a cut. Let `κ, e, e′, η ≥ 0` and `t(i) ≥ 0`, and at each cut `i` let: `p^κE^{t(i)}` kill the
   cokernel of the Tate dual side at `i`; `x(i)` and `x′(i)` be standard points of `S` and `S′` for
   `(e, t(i), η, l(i))` and `(e′, t(i), η, l(i))` over `p^e c` and `p^{e′}c′` at `i`; and either `S` have a stop `q`
   for `(e, η, l(i))` over `p^e c` at `i` such that the move of the second side by
   `φ^{l(i)}x′(i^{(−l(i))}) − x′(i)` with `q` at rest is safe for `κ`, or `S′` have a stop `q′` for
   `(e′, η, l(i))` over `p^{e′}c′` at `i` such that the move of the first side by `φ^{l(i)}x(i^{(−l(i))}) − x(i)`
   with `q′` at rest is safe for `κ`. Then the pairing has a scaled cup product zero of exponent `N` at `(c, c′)` for
   every `N ≥ e + e′ + κ`;
6. (f) (stops at plain cuts) let `l ≥ 1`, let `p^κE^t` kill the cokernel of the Tate dual side at `i`, and for `a < l`
   let every element of `U_S(i^{(−a)})` be at most `η` and every element of `U_{S′}(i^{(−a)})` at least `−η`.
   Let `x` be a point of `S` over `p^e c` at `i` with orders `r_{−η}` and depth `D_{t,η,l}(a, u) + η₀·[a = l]`, and let
   `x′` and `x₀′` be points of `S′` over `p^{e′}c′`, at `i` with orders `r_{−η}` and at `i^{(−l)}` with orders
   `r_{−η₀}`, of any depths. Then `x` is a stop for `(e, η, l)` and a standard point for `(e, t, η, l)`, and the move
   of the second side by `φ^l x₀′ − x′` with `x` at rest is safe for `κ`. The same holds with the sides exchanged;
7. (g) (the long gap lemma) let `k` be unramified, `l, A, κ, s, g, δ ≥ 0` with `3 ≤ p^l` and `A ≤ p^l δ`, let `p^κ`
   kill the cokernel of `S` at `i^{(−l)}` and `E^s` kill it at `i`, and for `a < l` let every element of
   `U_S(i^{(−a)})` be at most `g`. If `N = s + g·Σ_{a<l} p^a < A`, then `S` has a point over `p^{κ+4δ}c` at `i`
   with orders `σ_l(a, u) + A·[a = 0 and u < −N]` and depth `σ_l(a, u) + A·[a = 0]`;
8. (h) (the scheme of cuts) let some letters be cuts, and let a sign `ε(i)`, a *shift* `s(i) ≥ 0` and `β(i) ≥ 0` be
   given at each letter, and `η, V, W, X, δ, κ, b, n, J, s₀, G, ω ≥ 0` with `η ≥ 1` and `V + 4η ≤ W`. Let `U_S(i)` fit
   the windows `(η, −ε(i), β(i), V)` and `U_{S′}(i)` fit `(η, ε(i), β(i), V)`. Assume the size conditions:
   `n + ⌊log_p(2b)⌋ + (J + 1 + d)W + dG ≤ X`; `12((J + 1)X + δ) < κ`; `2eb ≤ p^{J+1}δ`; `8e ≤ p^{J+1}`; `G ≤ (p − 1)n`;
   and, for every letter `i`, `β(i) + s(i) + W ≤ 2b`, `s(i) + W ≤ pn`, and `β(i) + W ≤ (p − 3)s₀` if `p ≥ 5`. Let every
   cut `i` be a *killing cut*: either `s(i) = 0` and `β(i^{p^t}) + W ≤ G` for `1 ≤ t ≤ J`, or `k` is unramified,
   `p ≥ 5`, `s(i) < β(i)` and `s₀ ≤ κ + s(i)`. Then at every cut `i`, `p^κE^{s(i)}` kills the cokernels of `S`, of `S′`
   and of the Tate dual side at `i`, and for `l ≤ 2J + 1` each of `S`, `S′` has a point over `p^{25κ}` times any
   parameter at `i` with orders `r_{−η}` and depth `D_{s(i),η,l+1}` (so a standard point for `(25κ, s(i), η, l)`).
   Assume moreover that every letter `i` has a cut `i^{(−l)}` with `1 ≤ l ≤ 2J + 1`, and that, whenever
   `i^{(−l)}` with `l ≥ 1` is a cut and no `i^{(−a)}` with `0 < a < l` is one, there is `t ≥ 0` such that one
   of the following holds. A *plain gap*: for every `a < l`, `ε(i^{(−a)}) = ε(i^{(−t)})` or
   `β(i^{(−a)}) + V ≤ η`. A *long gap* with pivot `i^{(−t)}`: `k` is unramified, `p ≥ 5`,
   `s(i^{(−l)}) = 0`, `t + J + 1 = l`, `s₀ + ω·Σ_{a≤J} p^a < β(i^{(−t)})`, `η ≤ ω`,
   `β(i^{(−a)}) + V ≤ ω` for `t < a < l`, and for every `a < l` with `a ≠ t`,
   `ε(i^{(−a)}) ≠ ε(i^{(−t)})` or `β(i^{(−a)}) + V ≤ η`. Then the pairing has a scaled cup product zero
   of exponent `N` at `(c, c′)` for every `N ≥ 51κ`;
9. (i) (killers at every letter) let `a, κ, η, W ≥ 0`, and at each letter let `b(i) ≥ 0` and a sign `ε(i)` be given.
   At every letter `i` let `p^κE^a` kill the cokernels of `S`, of `S′` and of the Tate dual side, let
   `NoMult(p, 6(a + η + W), b(i))` hold, and let `U_S(i)` fit `(η, −ε(i), b(i), W)` and `U_{S′}(i)` fit
   `(η, ε(i), b(i), W)`. Assume that no element of any `U_S(i)` or `U_{S′}(i)` lies in `[−a, 0)`, or that `k` is
   unramified and every `U_{S′}(i)` lies in `[−η, 0]`. Then the pairing has a scaled cup product zero of exponent `H` at
   `(c, c′)` for every `H ≥ 3(κ + (48(a + η + W) + 4)d)`.

*Needs:* 3.1, 3.2; CrystallineRepresentationsAndKisinModules §4.1 (c) (an extension of a module with the trivial
action by a lattice whose connecting homomorphism takes values in the finite part is admissible along every filter
along which the lattice is), §4.3 (the Artin–Schreier sequence over the
tilt: on `M = W(C♭) ⊗ ℤ/p^m(1)`, `φ − 1` is onto and `p^m M = 0`; modulo `S_m = W(𝔪♭)·(1 ⊗ 1)`, an `x` with
`φ(x) − x ∈ S_m` is a constant `1 ⊗ k`, which lies in `S_m` only for `k = 0`; and for an action that is
trivial modulo `p^m` near `1`, a `W(C♭)`-linear map to `M` carries `g·v − v` into `S_m` for `g` near `1`);
CrystallineRepresentationsAndKisinModules §§2.3, 5.6, 5.7, 5.8, 5.9 (Breuil–Kisin modules of a
lattice `L` that is crystalline over `Γ′`, over a Kummer chart with ring `Λ[[z]]`, in the notation
of 3.3a. Let `a ≥ 0` be least such that the jumps of `L` over `Γ′` lie in `[−a, a]`; let `N_A(L)`
be the `A_inf`-module of the `x ∈ M(L)` that a power of `τ` multiplies into `A_inf ⊗ L` and with
`μ(φ^n x) ∈ B_dR^+` for all `n ≥ 1` and all forms `μ`, and `N(L)` the `Λ[[z]]`-module of the `x ∈ N_A(L)` with
`μ(x) ∈ 𝒦₀` for all forms `μ`, so that `𝒩_A(L)` and `𝒩(L)` are obtained from them by allowing a product of elements
`φ^b(E)`; a form is *crystalline* if its restriction to `1 ⊗ L` comes from a `ℤ_p`-linear map `L → B_max`; and `𝔅 ⊂ B^+`
is the ring of the elements whose multiplication commutes with every `Λ[[z]]`-linear endomorphism of `B^+` that
preserves the image of `A_max`. The frame theorem: (1) some `rank_{ℤ_p} L` vectors, linearly independent over `A_inf`,
span `N(L)` over `Λ[[z]]` and `N_A(L)` over `A_inf`; in particular `N(L)` is free over `Λ[[z]]` and `N_A(L)` is its
`A_inf`-span; (2) `τ^a` carries `N_A(L)` into `A_inf ⊗ L` and `A_inf ⊗ L` into `N_A(L)`; (3) `E^a·φ` maps `N(L)` into
itself; (4) for a crystalline form `μ` and `y ∈ N(L)`, `E^a·μ(y)` lies in the image of `𝔅`, and `x ∈ M(L)` lies in
`N(L)` exactly when a power of `τ` multiplies it into `A_inf ⊗ L` and, for some `n`, `E^n·μ(x)` lies in the image of `𝔅`
for every crystalline form `μ`; (5) if `d ∈ A_inf` divides `r` whenever it divides some `E^m r` in `B^+`, then an
`x ∈ N_A(L)` with, for one `n`, `E^n·μ(x) ∈ B^+·d` for every crystalline form `μ` lies in `d·N_A(L)`; (6) a
`Λ[[z]]`-linear map `A_inf → Λ[[z]]`, applied to the coefficients, carries relations over `A_inf` among vectors with all
form values in `𝒦₀` to relations; (7) if `3e ≤ p^l` and `eA ≤ p^l δ`, then `p^{4δ}` times an element of `φ^l N_A(L)`
with all form values in `𝒦₀` lies in the `Λ[[z]]`-span of the elements `y` of that kind with `g·μ(y) − μ(y) ∈ Fil^A` for
all forms `μ` and all `g ∈ Γ′`. The bound for the forms of a type: for a letter `i` and
`u ∈ ℤ` there are `r` forms of type `u` at `i`, with `r` at most the sum of the jump multiplicities `j_γ(L, u)` over
the embeddings `γ` over `i`, such that every form of type `u` at `i` is a `ℚ̄_p`-combination of them modulo a form of
type `u − 1` at `i`).

[ShortProof], `New/Congruences/Lifting/SidePoints.lean` (`New.Lift.KummerChart.PairingSide.pointsOver`,
`New.Lift.KummerChart.PairingSide.standardPoints`, `New.Lift.KummerChart.PairingSide.stopPoints`,
`New.Lift.KummerChart.PairingSide.IsOperatorOfCost`,
`New.Lift.KummerChart.PairingSide.pointsOver_nonempty_of_killsCokernel`,
`New.Lift.KummerChart.PairingSide.exists_isOperatorOfCost_mem_hodgeFil_succ`,
`New.Lift.KummerChart.PairingSide.IsOperatorOfCost.comp`,
`New.Lift.KummerChart.PairingSide.exists_isOperatorOfCost_and_mem_deepElements`,
`New.Lift.KummerChart.PairingSide.pointsOver_nonempty_of_costs`,
`New.Lift.KummerChart.PairingSide.phi_pow_smul_mem_pointsOver`), `New/Congruences/Lifting/SafeMoves.lean`
(`New.Lift.KummerChart.PairingSide.SidePairing.isSafeMoveFst_of_orders`,
`New.Lift.KummerChart.PairingSide.SidePairing.isSafeMoveSnd_of_orders`,
`New.Lift.KummerChart.PairingSide.SidePairing.isSafeMoveFst_of_killsCokernel`,
`New.Lift.KummerChart.PairingSide.SidePairing.isSafeMoveSnd_of_killsCokernel`,
`New.Lift.KummerChart.PairingSide.mem_pointsOver_raisedOrdersAtZero_of_gap`,
`New.Lift.KummerChart.PairingSide.SidePairing.isScaledCupCoboundary_of_stops`,
`New.Lift.KummerChart.PairingSide.SidePairing.exists_mem_stopPoints_isSafeMoveSnd`,
`New.Lift.KummerChart.PairingSide.SidePairing.exists_mem_stopPoints_isSafeMoveFst`),
`New/Congruences/Lifting/CupProductBound.lean` (`New.Lift.KummerChart.PairingSide.extensionLattice`,
`New.Lift.Pairing.tateDualSide`, `New.Lift.Pairing.IsSafe`, `New.Lift.Pairing.IsSafePath`,
`New.Lift.KummerChart.PairingSide.KillsCokernel`, `New.Lift.Pairing.IsScaledCupCoboundary.of_isSafePath`,
`New.Lift.KummerChart.PairingSide.killsCokernel_of_isUnramified`), `New/Congruences/Lifting/ExponentLattices.lean`
(`New.Lift.KummerChart.cost`, `New.Lift.KummerChart.JumpLattice.withOrders`,
`New.Lift.KummerChart.JumpLattice.invariantsMod`,
`New.Lift.KummerChart.JumpLattice.exists_valueAt_sub_mem_hodgeFil_succ`), `Lib/PadicHodge/Kisin/Modules.lean`
(`New.Lift.KummerChart.JumpLattice.forms`, `New.Lift.KummerChart.JumpLattice.kisinLoc`),
`New/Congruences/Lifting/LongGap.lean` (`New.Lift.KummerChart.PairingSide.pointsOver_nonempty_of_long_gap`),
`New/Congruences/Lifting/CutExponentBounds.lean` (`New.Lift.KummerChart.CutSizes`,
`New.Lift.KummerChart.Letter.IsKillingCut`, `New.Lift.KummerChart.Letter.IsLongGap`,
`New.Lift.KummerChart.PairingSide.killsCokernel_of_isKillingCut`,
`New.Lift.KummerChart.PairingSide.pointsOver_cutOrders_nonempty`,
`New.Lift.KummerChart.PairingSide.SidePairing.isScaledCupCoboundary_of_cut_windows`),
`New/Congruences/Lifting/DeepPoints.lean`
(`New.Lift.KummerChart.PairingSide.SidePairing.isScaledCupCoboundary_of_killsCokernel`)

### 3.4 Exponent bounds by cuts for paired sides: any pattern of b-letters

*Origin:* particular to this proof: over an unramified chart with `p ≥ 7`, for any placement of the far windows of two
sizes `b ≥ G` among the letters, the cup products of the classes of two paired sides vanish after multiplication by
`p^{10⁴(K + ⌊log_p 2(b + W)⌋)}`, with `b < Kp²`.

*Method of the formal proof:* the scheme of cuts, 3.3a (h), with `J = 1`. A letter whose successor is a b-letter gets the
shift `max(⌊b/p⌋ − 7K, 0)`, the others `0`, and the cuts are the letters whose shift is below their window start: the
b-letters and the letters whose successor is not a b-letter are cuts, so one of the two letters before each letter is a
cut. The sizes are `X = 3K + ⌊log_p(2(b + W))⌋`, `δ = 4K`, `κ = 12(2X + 4K) + 1`, `n = K`, `s₀ = ⌊b/p⌋ + 12K`,
`ω = G + W`, with `b + W` and `G + W` in place of `b` and `G`. A gap is plain, or it is long with the letter itself as
pivot: a b-letter, preceded by a letter of the opposite sign that is not a b-letter, two letters after a cut of shift `0`.

Let `k` be an unramified Kummer chart, `p ≥ 7`, `S`, `S′` paired sides over `(O, ζ)`, `T` a set of letters, `ε` signs, and
`η, V, W, b, G, K` with `η ≥ 1`, `V + 4η ≤ W`, `0 < G ≤ b`, `b < Kp²`, `2G < Kp` and `W ≤ K`. Let the letter jumps of `S` fit
`(η, −ε(i), β(i), V)` and those of `S′` fit `(η, ε(i), β(i), V)`, with `β = b` on `T` and `G` off `T`. Prove that for all
`c, c′` the pairing has a scaled cup product zero of exponent `10⁴(K + ⌊log_p(2(b + W))⌋)`.

*Needs:* 3.1, 3.2, 3.3a (h).

[ShortProof], `New/Congruences/Lifting/CutExponentBounds.lean`
(`New.Lift.KummerChart.PairingSide.SidePairing.isScaledCupCoboundary_any_pattern`)

### 3.5 Few low jumps: a submodule of small colength that cups to zero

*Origin:* particular to this proof: over an unramified chart with `p ≥ 5`, when `p` divides no integer near `0` or the
large weights, the parameters of a side whose classes cup to zero with every opposite side, without any power of `p`,
have colength `O(Σ_i (n_i(a + 1) + r_i(W + 1)))`, where `n_i` counts the low jumps and `r_i` all jumps at the letter `i`.

*Method of the formal proof:* raise the depth of points of the extension when all steps occur at the level of `E`, by the
operators of 3.3a (c), at a cost bounded by the cost function and the gap condition (on an unramified chart a step `n` at
the level `0` with `p ∤ n` or `n = 0` costs `0`), and bound the length of parameters lost to depth at each letter by the
number of low jumps there. Over the parameters whose constants have deep points at every letter, the points of the other
side exist by the window condition and 3.3a (c), the cokernel of the Tate dual side is killed by `E^a` (3.3a (d): its
jumps are at most `(p − 3)a`), and at each letter a stop is found according to the sign, by 3.3a (f) or by the rule
3.3a (b). The walk 3.3a (e), with a cut at every letter, then closes with exponent `0`.

Let `k` be an unramified Kummer chart, `p ≥ 5`, `η ≥ 1`, `a, W ≥ 0`, and for each letter `i` let `b(i) ≥ 0`, a sign `ε(i)` and
`n(i), r(i) ≥ 0`. Let `S` be a side over `(O, ζ)` with, at each letter: `b(i) + W + η ≤ (p − 3)a`; `6(a + η + W) < b(i)`;
`NoMult(p, 6(a + η + W), b(i))`; `U_S(i)` fits `(η, ε(i), b(i), W)`; `f·Σ_{|u|≤η} m_S(i, u) ≤ n(i)` and
`f·Σ_{u ∈ U_S(i)} m_S(i, u) ≤ r(i)`, where `m_S` is the jump multiplicity of `S`. Prove that there is a `ℤ_p`-submodule
`V ⊆ C` with `len_{ℤ_p}(C/V) ≤ 11·Σ_i (n(i)(a + 1) + r(i)(W + 1))` such that, for every side `S″` whose letter jumps fit
`(η, −ε(i), b(i), W)` and every pairing of `S″` and `S`, the pairing has a scaled cup product zero of exponent `0` for
all `c ∈ C″` and `d ∈ V`.

*Needs:* 3.1, 3.2, 3.3a (b), (c), (d), (e), (f).

[ShortProof], `New/Congruences/Lifting/FewLowJumps.lean`
(`New.Lift.KummerChart.PairingSide.exists_relLength_le_and_isScaledCupCoboundary`), `New/Congruences/Lifting/DeepPoints.lean`
(`New.Lift.KummerChart.PairingSide.pointsOver_nonempty_of_noMultipleNear`)

### 3.6 From sides to lattices: dual defects and cup exponents

*Origin:* particular to this proof: for a crystalline lattice over an unramified base whose jumps lie in a low window and
in far windows opposite to those of a class of crystalline lattices, the dual defect vanishes when there is no small
negative jump and is `O(f(m(a + 1) + rank·(W + 1)))·len(O/p)` when there are at most `m` low jumps, and explicit cup
exponents hold for sparse and for arbitrary patterns of large weights.

*Method of the formal proof:* the *universal side* of `L` has the parameters `C = Z_f(L)`, the crystalline cocycles
of `L` (6.2), with the trivial action, the map `α` the identity, and letter jumps `U_k(i)`. Every lattice of the class
`𝒞(⊤, ⊥, U)`, restricted to `Γ′`, is a side with letter jumps from `U`, and every pairing with `L` is a pairing of
sides. A crystalline cocycle `x` is cup-orthogonal as soon as all such pairings have scaled cup products zero at
`(c, x)`. The vanishing in (a) is 3.3a (i) with `κ = 0`, as `E^a` kills the three cokernels by 3.3a (d) and `d = 0`.
Then 3.5 gives the bound in (a) (the `ℤ_p`-colength, times `f`, bounds the `O`-length), and 3.4 and 3.3 give (b) and
(c).

*Proof route:* the method line, with any free `O`-module `C` that maps onto `H¹_f(K_Γ, L)` and the extension of `C`
by `L` with that connecting homomorphism (one exists: lift the images of a basis to cocycles); `C = Z_f(L)` with the
extension given by the identity is such a choice (CrystallineRepresentationsAndKisinModules §4.1 (f): the crystalline
cocycles of `L` are the cocycles of the classes of `H¹_f(K_Γ, L)`). For the bound of (a), the image in `H¹_f(K_Γ, L)` of
the `O`-span of the submodule `V` of 3.5 lies in `H¹_f(K_Γ, L)^{⊥𝒬}`, so `δ_{𝒞(⊤,⊥,U)}(L)` is the length of a
quotient of `C/V·O`.

Let `j` be an open embedding, `O` the ring of integers of a finite extension of `ℚ_p`, `k` a Kummer chart of `Γ`, `ζ` a letter
root in `O`, `U`, `U′` finite sets of integers for the embeddings of `O`, and `L ∈ 𝒞(⊤, ⊥, U′)`. Prove:

1. (a) let `k` be unramified, `p ≥ 5`, `η ≥ 1`, and at each letter `b(i) + W + η ≤ (p − 3)a`, `6(a + η + W) < b(i)` and
   `NoMult(p, 6(a + η + W), b(i))`. Let `U_k(i)` fit `(η, −ε(i), b(i), W)` and `U′_k(i)` fit `(η, ε(i), b(i), W)`. Then
   `δ_{𝒞(⊤,⊥,U)}(L) = 0` if no member of any `U(g)` or `U′(g)` lies in `[−a, 0)`, or if every `U′(g) ⊆ [−η, 0]`. And if
   `Σ_{|u|≤η} j_g(L, u) ≤ m` for every `g`, then `δ_{𝒞(⊤,⊥,U)}(L) ≤ 11f(m(a + 1) + rank_O L·(W + 1))·len_O(O/p)`;
2. (b) let `k` be unramified, `p ≥ 7`, `η ≥ 1`, `V + 4η ≤ M`, `0 < G ≤ b`, `b < Kp²`, `2G < Kp`, `M ≤ K`, and let `U_k(i)` and
   `U′_k(i)` fit opposite windows `(η, ∓ε(i), β(i), V)`, with `β = b` on a set `T` of letters and `G` off it. Then `L` has cup
   exponent `10⁴(K + ⌊log_p(2(b + M))⌋)` for `𝒞(⊤, ⊥, U)`;
3. (c) let `η ≥ 1`, `J ≥ 1` and `G + V ≤ η`, and let `U_k(i)` fit `(η, −ε(i), β(i), V)` and `U′_k(i)` fit
   `(η, ε(i), β(i), V)`, with `β = b` on a set `T` of letters and `G` off it. Under the sparseness of `T` and the alternative
   and size conditions of 3.3 (with `M` in place of `X`), `L` has cup exponent `10³(δ + (J + 1)M)` for `𝒞(⊤, ⊥, U)`.

*Needs:* 3.1, 3.2, 3.3, 3.3a (d), (i), 3.4, 3.5; CrystallineRepresentationsAndKisinModules §4.1 (f) (the cocycles
of the classes of `H¹_f(K, T)` form a free module of finite rank).

[ShortProof], `New/Congruences/Lifting/CupOrthogonalityBounds.lean`
(`New.Lift.KummerChart.dualDefect_eq_zero_and_dualDefect_le`, `New.Lift.KummerChart.hasCupExponent_any_pattern`,
`New.Lift.KummerChart.hasCupExponent_sparse_thick`, `New.Lift.KummerChart.universalSide`)

### 3.7 Tame inertial types over `ℚ_p`

*Origin:* particular to this proof: for potentially crystalline lattices over `ℚ_p` of tame inertial type, with jumps in
two opposite windows small against `p`, a power of `p` that depends on the type and the windows but not on the
ramification makes the Bloch–Kato classes cup to zero with those of the paired lattices; nearest published result:
Caraiani, Emerton, Gee and Savitt (2022), §3.1, extensions of Breuil–Kisin modules with tame descent data in height one.

*Method of the formal proof:* take a tame chart, a Kummer chart with an inertia element `s` acting on `z` by a primitive
`e`-th root of unity modulo `p`, with `e = lcm_{i≤r}(p^i − 1)`. Tame charts exist when `j` is onto and `r < p`. Over its
subgroup, every lattice of the class is crystalline, since `X^e − 1` kills inertia on the periods. A monic `q` of degree at
most `N` that kills `s` on the periods makes `p^κ`, `κ = r²(N + 1)²`, kill the cokernels (3.3a) of the two sides and of
the Tate dual side at every letter. Then 3.3a (i) applies with `a = 0`, and `d ≤ 1` on a tame chart.

Let `j` be a surjective open embedding (so the fixed field of `j(Γ)` is `ℚ_p`), `F` a filter on `Γ`, and `K` a relation
such that `K(s, ·)` is a tame type for `(p, r, N)` for every `s` with `j(s)` inertial. Let `L ∈ 𝒞(F, K′, U′)` with
`K′(s, Q) = K(s^{−1}, Q)`, and let every `U(g)` fit `(η, −ε, b, W)` and every `U′(g)` fit `(η, ε, b, W)` for one sign `ε`. If
`p > b + 6(W + η) + r²(N + 1)² + 2`, prove that `L` has cup exponent `3r²(N + 1)² + 150(η + W + 1)` for `𝒞(F, K, U)`.

*Needs:* 3.1, 3.2, 3.3a (i); CrystallineRepresentationsAndKisinModules §§2.3, 5.9 (the membership criterion for the
Breuil–Kisin module of a lattice `L`
crystalline over `Γ′`, over a Kummer chart, in the notation of 3.3a: with `N(L)` the `Λ[[z]]`-module of the
`x ∈ M(L)` that a power of `τ` multiplies into `A_inf ⊗ L`, with `μ(φ^n x) ∈ B_dR^+` for `n ≥ 1` and `μ(x) ∈ 𝒦₀` for
all forms `μ`, an `x ∈ M(L)` lies in `N(L)` exactly when a power of `τ` multiplies it into `A_inf ⊗ L` and, for some
`n`, `E^n·μ(x)` lies in the image of `𝔅` for every form `μ` whose restriction to `1 ⊗ L` comes from a `ℤ_p`-linear
map `L → B_max`; here `𝔅 ⊂ B^+` is the ring of the elements whose multiplication commutes with every
`Λ[[z]]`-linear endomorphism of `B^+` that preserves the image of `A_max`);
CrystallineRepresentationsAndKisinModules §§3.1, 3.7 (for a potentially crystalline lattice `L` and `s ∈ Γ` with `j(s)` inertial, the `B_max`-linear
operator `β_s` of `B_max ⊗ L` that acts as `s ⊗ s` on the periods of `L` exists and is unique, with
`β_{s^n} = β_s^n`, `β_{st} = β_sβ_t` for inertial `s`, `t`, and `β_s = 1` for inertial `s` near `1`; a polynomial `Q`
over `O` kills `s` on `L` if `L` is potentially crystalline and `Q(β_s) = 0`).

[ShortProof], `New/Congruences/Lifting/CupOrthogonalityBounds.lean` (`New.Lift.hasCupExponent_of_isTameType`),
`New/Congruences/Lifting/TameCharts.lean` (`New.Lift.TameChart.killsCokernel_of_isKilledBy`, `New.Lift.exists_tameChart`)

## Layer 4: The local loss above ℓ

On the data, at a place above `ℓ`: the weights of a main summand, the unit of the local loss, how b-places sit in a
Galois orbit, and the bound for the defect of the dual of each summand of a lift. The bound is uniform in `ℓ`. It is
`O((m/k)(b v_ℓ(M) + λ))` per unit of rank, where `λ` is the `ℓ`-adic valuation of an explicit product of integers near
`b`.

### 4.1 Main summand weights, the crystalline loss and the defect bound

*Origin:* definitions and conventions.

Let `D` be the data, `ℓ` a prime and `ι : ℂ ≅ ℚ̄_ℓ`.

- For a complex embedding `σ` of `E`, `ε(σ) = 1` if `σ` lies in the CM type and `−1` otherwise. For `e : E → ℚ̄_ℓ` and
  `g ∈ G_{ℚ_ℓ}`, `σ_e(g) = ι^{−1} ∘ g^{−1} ∘ e` is a complex embedding of `E`, and `γ_g : O → ℂ_ℓ`, `x ↦ g(x)`, is an embedding
  of a coefficient ring.
- *Main summand weights* `(r′, t′, J)`, with `J(σ)` a multiset of integers for each complex embedding `σ`, satisfy
  `1 ≤ r′ ≤ r`, `t′ ≤ t`, and three conditions. For one `j ≤ m`, every `u ∈ J(σ)` is low, `Δ ≤ 4|u| ≤ 8mΔ`, or high,
  `|ε(σ)u + w_j(σ)| ≤ t`. At most `r′m/k_D` members of `J(σ)` have `|u| ≤ 2h₂²`. At most `r′` members of `J(σ)` and `J(σ̄)`
  together are negative.
- The *crystalline loss* is `λ(h, b, ℓ) = v_ℓ((2b)!·(∏ n)^{h³})`, the product over the integers `n` with
  `max(b − 30h³, 0) < n ≤ b + 30h³`. The *defect bound* is `B_ℓ = 10⁶(m/k_D)(b·v_ℓ(M) + λ(h₂, b, ℓ))`.
- The *far window start* at `σ` for `i ≤ m` is `S_i(σ) = b` if the place of `σ` is a b-place and `G_off` otherwise, plus
  `iΔ + h₂ − 2t`.
- The *summands* of a lift with main summand `T` are `T` itself and, for `0 ≤ c < t′`, the characters `O(−c)`, the `c`-th
  power of the inverse cyclotomic character.
- For a matrix representation `u` of `G_E` over `O` whose reductions modulo every `ℓ^M` are locally constant, and a
  place `v | ℓ`, the decomposition group at the chosen place above `v` is identified with an open subgroup of
  `G_{ℚ_ℓ}` through a chosen embedding `Ω → ℚ̄_ℓ` that induces the place; its restriction to `E` is `e_v : E → ℚ̄_ℓ`.
  `H¹_f(E_v, u) ⊆ H¹(E_v, Oⁿ)` is the Bloch–Kato condition (3.1) of the lattice `Oⁿ` with the action of that group,
  and for `B = O/a`, `a ≠ 0`, or `B = Frac(O)/O`, `H¹_f(E_v, u_B) ⊆ H¹(E_v, Bⁿ)` is the image of `H¹_f(E_v, u)` under
  reduction modulo `a`, respectively of `H¹_f(E_v, u) ⊗ Frac(O)` (CrystallineRepresentationsAndKisinModules §4.1 (d);
  SelmerIwasawaCohomology §§2.5, 4.9). These are the *Bloch–Kato conditions of `u` above `ℓ`*.
- For a finite family of representations `u_x : G → GL_n(O)` and `ρ : G → GL_d(O)`, the *Ribet classes*
  `H¹_u(G, ρ; O/a) ⊆ H¹(G, (O/a)^d)`, in the cohomology of the group `G`, are those of CongruencesOfTwistedThetaLifts
  §3.1 (2); the Ribet cocycles, whose module is written `Rib(u, ρ; a)`, are those of its §8.5 (a), and serve in proofs.

*Needs:* 3.1; CongruencesOfTwistedThetaLifts §3.1 (Ribet classes), §8.5 (Ribet classes, their cocycles and
extensions); CrystallineRepresentationsAndKisinModules §4.1 (The finite condition: saturation, extensions, reduction
modulo `p^m` and the Bloch–Kato condition), (d), for the Bloch–Kato condition modulo `a` of a lattice in a continuous
representation; SelmerIwasawaCohomology §2.5 (Propagating local conditions), §4.9 (The Bloch–Kato local condition on `T`
and `W`); OneSidedPrimeSumBoundsAndAdmissibleData §2.2 (the field `E`, its infinite places and its CM type), §3.2 (the
data: `m`, `r`, `k_D`, `t`, `b`, `G_off`, `h₂`, `Δ`, the lift weights `w_j`, the b-places, `M`).

[ShortProof], `New/Congruences/LocalLoss/Basic.lean` (`New.Selmer.IsMainSummandWeights`, `New.Selmer.crystallineLoss`,
`New.Selmer.defectBound`, `New.Selmer.cmSign`, `New.Selmer.summandRep`, `New.Selmer.crysCocyclesAt`,
`New.Selmer.crysRelations`, `New.Selmer.ribetCocycles`), `New/Congruences/LocalLoss/CrystallineDefect.lean`
(`New.Selmer.farWindowStart`)

### 4.2 b-places in a Galois orbit above ℓ

*Origin:* particular to this proof: two b-places read through one embedding `E → ℚ̄_ℓ` have the same CM sign when `ℓ`
divides `q₁d`, and no three of them follow one another at short distances in an orbit of Frobenius when `ℓ ≤ k_D t`.

*Method of the formal proof:* the infinite places of `E` form the group `(ℤ/q₁)^×` through the action on `ζ`. The ratio of
the places read by `g` and `g′` is `ε(σ)ε(σ′)ℓ^n` modulo the part of `q₁` prime to `ℓ`, when `g′g^{−1}` raises `ζ^{ℓ^a}` to
the power `ℓ^n`. Sparseness of the b-places excludes three of them at exponents `0 < i < n < l₀(s)`. For the signs: b-places
are `≡ −1 (mod q₀)`. If `ℓ | q₁`, `g g′^{−1}` would send `(1 + √−d)/2` to its conjugate, both would have norm `< 1`, and
their sum is `1`. If `ℓ = d`, a similar argument applies.

Let `e : E → ℚ̄_ℓ`, `ζ` the root of unity of order `q₁` of the data, and `g, g′, g₁ ∈ G_{ℚ_ℓ}`. Prove:

1. (a) if `ℓ ≤ k_D t`, `0 < i < n < l₀(s)` and, for some `a ≥ 0`, `g′g^{−1}` raises `e(ζ)^{ℓ^a}` to the power `ℓ^n` and
   `g′g₁^{−1}` raises it to the power `ℓ^i`, and the places of `σ_e(g)` and `σ_e(g′)` are b-places, then the place of `σ_e(g₁)` is not;
2. (b) if `ℓ | q₁d` and the places of `σ_e(g)` and `σ_e(g′)` are b-places, then `ε(σ_e(g)) = ε(σ_e(g′))`.

*Needs:* 4.1; OneSidedPrimeSumBoundsAndAdmissibleData §2.1 (the parameters `q₀`, `d`, and the numbers `q₁`, `l₀`),
§2.2 (the root of unity `ζ`, and the infinite places of `E` as the group of units modulo `q₁`),
§3.1 (sparse sets of places), §3.2 (the exponent `s` of the data, the b-places, their class `−1` modulo `q₀` and their
sparseness for the primes up to `k_D t`).

[ShortProof], `New/Congruences/LocalLoss/Basic.lean` (`New.Selmer.notMem_bPlaces_of_short_arc`,
`New.Selmer.cmSign_eq_of_mem_bPlaces`, `New.Selmer.placeClass_eq_cmSign_mul_pow`)

### 4.3 Equivariant maps on the span of the `u(g) − 1`

*Origin:* adapted from the Artin–Rees lemma, which is classical: here the Ribet classes modulo `a` as the
push-forwards of one class, that of the cocycle `g ↦ (u_x(g) − 1)_x`, along equivariant maps that vanish on a power
of `a`.

*Method of the formal proof:* [ShortProof] states, for a Ribet cocycle `c` (4.1), that there are `k ≥ 0` and a
`G`-stable submodule `Y` of `(∏_x M_n(O)) × (O/a)^d` on which the first projection is injective and which contains
`((u_x(g) − 1)_x + a^k v, c(g))` for every `g ∈ G` and every `v`: the graph of an equivariant map. `Y` is the image
of `(θ, v) ↦ (Σθ_g(u_x(g) − 1) + a^{k+1}v, Σθ_g c(g))`. It is stable under `G` by the cocycle rule. By Artin–Rees for
`(a)`, the elements of the span of the `u(g) − 1` that are divisible by `a^{k+1}` lie in `a` times the span, where the
map vanishes because `a` kills its values; so the first projection is injective on `Y`.

*Proof route:* `ω(g) = (u_x(g) − 1)_x` is a cocycle of `G` in `P` with values in `𝔐`, and by
CongruencesOfTwistedThetaLifts §8.5 (b) the Ribet classes are the classes `c̃_*[ω]` for the `O[G]`-linear maps
`c̃ : 𝔐 → (O/a)^d`. The first assertion is the lemma of Artin and Rees for the finitely generated module `P` over the
noetherian ring `O`, its submodule `𝔐` and the ideal `(a)`: `𝔐 ∩ a^kP = a^{k−k₀}(𝔐 ∩ a^{k₀}P) ⊆ a·𝔐` for `k > k₀`.
For such `k`, a map `c̃` kills `a·𝔐`, hence `𝔐 ∩ a^kP`, and `β(m + a^kp) = c̃(m)` is a well-defined `O[G]`-linear map
on `D_k` that vanishes on `a^kP`, with `β_*(d_k) = c̃_*[ω]`; conversely the restriction of `β` to `𝔐` is such a
`c̃`. The same `k` serves every class. The graph of the method line, for the Ribet cocycle `c̃∘ω`, is the graph of
this extension by zero. For instance, for `O = ℤ_ℓ`, `G` infinite cyclic with generator `σ`, `n = d = 1`,
`u(σ) = 1 + ℓ`, `ρ = 1` and `a = ℓ`: `𝔐 = ℓℤ_ℓ`, the inclusion holds exactly for `k ≥ 2`, and for `k = 2` the map
`β` with `β(ℓ) = 1` gives the generator of `H¹(G, 𝔽_ℓ)`, while for `k = 1` only `β = 0` vanishes on `ℓP = D_1`.

Let `O` be a commutative noetherian ring, `a ∈ O`, `X` a finite set, and `u_x : G → GL_n(O)` (`x ∈ X`) and
`ρ : G → GL_d(O)` representations of a group `G`. Let `P = ∏_x M_n(O)`, with `G` acting by left multiplication by
`(u_x(g))_x`, and `𝔐 ⊆ P` the `O`-span of the families `(u_x(g) − 1)_x`, `g ∈ G`, a `G`-stable submodule. For `k ≥ 0`
let `D_k = 𝔐 + a^kP` and `d_k ∈ H¹(G, D_k)` the class of the cocycle `g ↦ (u_x(g) − 1)_x`. Prove that there is `k ≥ 0`
with `𝔐 ∩ a^kP ⊆ a·𝔐`, and that for such `k` the Ribet classes `H¹_u(G, ρ; O/a)` (4.1) are exactly the classes
`β_*(d_k)`, for the `O[G]`-linear maps `β : D_k → (O/a)^d` that vanish on `a^kP`.

*Needs:* 4.1; CongruencesOfTwistedThetaLifts §3.1 (2) (Ribet classes), §8.5 (a), (b) (the Ribet classes are the
classes of the Ribet cocycles, and the push-forwards of the universal class along the `O[G]`-linear maps on `𝔐`).

[ShortProof], `New/Congruences/LocalLoss/Basic.lean` (`New.Selmer.ribetCocycles.exists_graph_subrepresentation`)

### 4.4 The rank of the Bloch–Kato classes, and defects from cup exponents

*Origin:* adapted from the dimension formula of Bloch and Kato (1990) for `H¹_f`: here the `O`-rank of the
Bloch–Kato group of a lattice at a place of a CM field above `ℓ`, counted by the negative Hodge–Tate jumps at the
complex embeddings read through that place; and the passage from a cup exponent to a bound for the dual defect;
(a) is a consequence of CrystallineRepresentationsAndKisinModules §4.2 (a).

*Method of the formal proof:* (a) is the rank formula over `ℤ_ℓ` for the underlying `ℤ_ℓ`-lattice, with the jumps counted
in two ways and the ranks divided by `[O : ℤ_ℓ]`. For (b), the defect is the length of a quotient of `Z_f(L)/ℓ^k`, which is
free over `O/ℓ^k` of rank `rank Z_f(L)`. By the rank formula this rank is at most `2[G_ℓ : j(Γ)]·rank L`.

*Proof route:* (a) is CrystallineRepresentationsAndKisinModules §4.2 (a) for the underlying `ℤ_ℓ`-lattice, read over
`O`: `ℤ_ℓ`-ranks are `[O : ℤ_ℓ]` times `O`-ranks, and the negative jumps over `ℤ_ℓ` are those of `L` at the embeddings
`γ_g`, counted once for each of the `[K_Γ : ℚ_ℓ]` distinct embeddings `σ_e(g)`. (b) `δ_𝒬(L)` is the length of a
quotient of `H¹_f(K_Γ, L)/ℓ^k`. `H¹_f(K_Γ, L)` is generated by `rank H¹_f(K_Γ, L) + rank L − rank H⁰(K_Γ, L)` elements:
its torsion is the image of `H⁰(K_Γ, L ⊗ Frac(O)/O)` (CrystallineRepresentationsAndKisinModules §4.1 (f)), whose
quotient by its divisible part, of corank `rank H⁰(K_Γ, L)`, needs at most `rank L − rank H⁰(K_Γ, L)` generators. So
`len_ℓ(H¹_f(K_Γ, L)/ℓ^k) ≤ k·(rank H¹_f(K_Γ, L) + rank L − rank H⁰(K_Γ, L))`, which by the rank formula is at most
`k·([K_Γ : ℚ_ℓ] + 1)·rank L ≤ 2k·[G_{ℚ_ℓ} : j(Γ)]·rank L`.

Let `E` be a CM field, `e : E → ℚ̄_ℓ`, `Γ` with `j : Γ → G_{ℚ_ℓ}` an open
embedding onto the elements fixing `e(E)`, `K_Γ` the field fixed by `j(Γ)`, `O` a coefficient ring and `L` a
potentially crystalline lattice. Prove:

1. (a) if for every `g ∈ G_{ℚ_ℓ}` the lattice `L` has the jumps `J(σ_e(g))` at `γ_g`, then
   `rank_O H¹_f(K_Γ, L) = rank_O H⁰(K_Γ, L) + Σ_σ #{u ∈ J(σ) : u < 0}`, the sum over the distinct complex embeddings
   `σ = σ_e(g)`;
2. (b) (for any open embedding `j : Γ → G_{ℚ_ℓ}`) if `L` has cup exponent `k` for a class `𝒬` and `y ≥ 2k·rank L`, then
   `len_ℓ δ_𝒬(L) ≤ [G_{ℚ_ℓ} : j(Γ)]·y`.

[ShortProof] proves (a) in the form `rank_O Z_f(L) = rank_O L + Σ_σ #{u ∈ J(σ) : u < 0}` for its crystalline
cocycles, which is (a), these being the cocycles of the classes of `H¹_f(K_Γ, L)`, a module of rank
`rank_O H¹_f(K_Γ, L) + rank_O L − rank_O H⁰(K_Γ, L)` (CrystallineRepresentationsAndKisinModules §4.1 (f)), and for a CM
field that contains a primitive `5040`-th root of unity, which is the case of the data and the only one used; the rank
formula does not need the root of unity.

*Needs:* 3.1, 4.1; CrystallineRepresentationsAndKisinModules §§3.4, 4.1, 4.2 (the rank formula for the Bloch–Kato
group: for a potentially crystalline `ℤ_ℓ`-lattice `T` with jumps `J` over a group `Γ` of index `n`,
`rank H¹_f(Γ, T) = n·#{u ∈ J : u < 0} + rank T^Γ`; the torsion of `H¹(K, T)` lies in `H¹_f(K, T)` and is the image
of `H⁰(K, V/T)`).

[ShortProof], `New/Congruences/LocalLoss/CrystallineCocycles.lean` (`New.Selmer.finrank_crysCocycles_eq_add_neg_jumps`,
`New.Selmer.normLength_dualDefect_le_of_hasCupExponent`)

### 4.5 The dual defect under crystalline size conditions

*Origin:* particular to this proof: a bound for the normalised dual defect of a crystalline lattice whose jumps lie in
windows at b-letters and at the other letters, in terms of the crystalline loss, uniform in `ℓ`.

*Method of the formal proof:* write `λ = λ(h, b, ℓ)` and `K = ⌊2λ/Q⌋`. If `ℓ ≤ Q`, the b-letters are sparse and 3.6 (c)
gives a cup exponent `10⁴Kx` with `x ≤ m`. If `ℓ > Q`, the chart is unramified. Then if `λ ≥ h³`, 3.6 (b) gives such an
exponent; otherwise `ℓ` divides no integer near the windows, and 3.6 (a) gives the bound directly. Exponents become defects
by 4.4 (b).

Let `j : Γ → G_{ℚ_ℓ}` be an open embedding, `O` a coefficient ring, `L` a lattice, and for each embedding `g` of `O` a
sign `ε(g)` and finite sets `U(g)`, `U′(g)`, and let some of the embeddings be called *thick*. Let `Q, m, h, μ, G, b, δ, η, W ≥ 0` satisfy
the size conditions: `Q > 0`, `99(Q² + (W + 1)Q + Q + W + m) ≤ h`, `99h³ ≤ G`, `99(Gh³ + G) ≤ b`, `2 log(4b) < m` (natural logarithm), `δ < η` and
`99((η + W)Q + η + h) ≤ h³`. Put `a(g) = b + δ` if `g` is thick and `G + δ` otherwise. Assume:

- `U(g)` fits `(η, −ε(g), a(g), W)`, `U′(g)` fits `(η, ε(g), a(g), W)`, and `L ∈ 𝒞(⊤, ⊥, U′)`;
- either every negative member of every `U(g)`, `U′(g)` is at most `−h/2` and `Σ_{|u|≤η} j_g(L, u) ≤ μ` for every `g`, or every
  `U′(g) ⊆ [−η, 0]`;
- `y ≥ 10⁵(rank L·⌊2λ/Q⌋·m + μλ)` with `λ = λ(h, b, ℓ)`;
- `k` is a Kummer chart of `Γ` with `ef = [G_{ℚ_ℓ} : j(Γ)]` and `e ≤ h`, and `ζ` is a letter root in `O`. For thick `g`,
  and for all `g` if `Q < ℓ`, `g` is thick exactly when `T(g(ζ))`, and `ε(g) = s(g(ζ))`, for fixed `T`, `s` on `ℂ_ℓ`. Either
  `k` is unramified and `ℓ ≥ 7`, or `ℓ ≤ Q` and `s` is constant. If `ℓ ≤ Q`, there are no `x` and `1 ≤ a, a′ ≤ log_ℓ h³`
  with `T(x)`, `T(x^{ℓ^a})` and `T(x^{ℓ^{a+a′}})`.

Prove that `len_ℓ δ_{𝒞(⊤,⊥,U)}(L) ≤ [G_{ℚ_ℓ} : j(Γ)]·y`.

*Needs:* 3.1, 3.2, 3.6, 4.1, 4.4.

[ShortProof], `New/Congruences/LocalLoss/CrystallineCocycles.lean`
(`New.Selmer.normLength_dualDefect_le_of_crystallineSizes`, `New.Selmer.CrystallineSizes`, `New.Selmer.LettersReadThick`,
`New.Selmer.HasFewLowJumps`)

### 4.6 The defect of the dual of a summand at a place above ℓ

*Origin:* particular to this proof: at a place above `ℓ`, for lattices of a crystalline class, or of a tame class at the
level primes, adapted to the summands of a lift, the normalised dual defect of the Tate dual of each summand is at most
`[G_ℓ : j(Γ)]·rank·B_ℓ/x`, with `x = 1` for the main summand and `x = t` for the characters.

*Method of the formal proof:* the jumps of the main summand lie, at each embedding, in `[−η, η]` with `η = h₂² + 1` or in
the far window `∓ε(σ)·[S_i(σ), S_i(σ) + 4t]`, and those of the dual are `−u − 1`. The data satisfy the size conditions of
4.5 with `Q = k_D t`, `h = h₂`, `G = G_off` and `W = 4t`. 4.2 provides the reading of thickness and sign through a letter
root for large coefficient rings, with sparse b-letters for small `ℓ`. The main-summand weights give few low jumps. 4.5
then gives a bound that is compared with `B_ℓ`. In the tame case (`ℓ = p₀` or `p₁`), 3.7 gives the exponent, and it is
compared with `b·v_ℓ(M)`.

Let `ι : ℂ ≅ ℚ̄_ℓ`, `e : E → ℚ̄_ℓ`, `j : Γ → G_{ℚ_ℓ}` an open embedding onto the elements fixing `e(E)`, and `(r′, t′, J)` main
summand weights. Prove that for all large coefficient rings `O` the following holds. Let `(L_x)`, `x ∈ {∗} ∪ {0, …, t′ − 1}`,
be lattices over `O`, and `𝒞 = 𝒞(F, K, U)` a class, such that:

- either `ℓ = p₀` or `ℓ = p₁` and `K(s, ·)` is a tame type for `(ℓ, r, (r + t)r)` for every inertial `s`, or `F = ⊤` and
  `K = ⊥`;
- every `u ∈ U(γ)` is a jump at `γ` of some `L_x`;
- `L_∗` has rank `r′` and the jumps `J(σ_e(g))` at `γ_g` for every `g`, and `L_c` has the single jump `c` at every `γ_g`.

Then for every `x` with `L_x ∈ 𝒞`, `len_ℓ δ_𝒞(L_x^∨(1)) ≤ [G_{ℚ_ℓ} : j(Γ)]·rank(L_x)·B_ℓ/x′`, with `x′ = 1` for `x = ∗` and
`x′ = t` otherwise.

**In standard terms.** Let `K_Γ` be the field fixed by `j(Γ)`, the completion of `e(E)`. By 6.2 (d), only pairings
that are not equivariant contribute to `δ_𝒞(L_x^∨(1))`. By 6.3 (a), `𝒞(⊤, ⊥, U)`
contains the lattices in crystalline representations of `G_{K_Γ}` with jumps in `U`, and `𝒞(⊥, K, U)` the lattices in
potentially crystalline representations with jumps in `U` whose Weil–Deligne representation `r` has `Q(r(j(s))) = 0`
whenever `K(s, Q)` holds and `j(s)` is inertial.

*Needs:* 3.7, 4.1, 4.2, 4.4, 4.5.

[ShortProof], `New/Congruences/LocalLoss/CrystallineDefect.lean` (`New.Selmer.summand_defect_le_at_place`,
`New.Selmer.IsSummandClass`, `New.Selmer.crystallineSizes_data`)

### 4.7 Classes outside the Bloch–Kato condition modulo `ℓ^m`, bounded by the Tate dual

*Origin:* particular to this proof: by local Tate duality, the Ribet classes modulo `ℓ^m`, restricted along `η`, lie
in the Bloch–Kato condition of `L` up to a group no longer than the dual defect of `L^∨(1)` for a class that contains
the `u_x` and `L`.

*Method of the formal proof:* [ShortProof] states the bound for the module `Rib(u, ρ; ℓ^m)` of Ribet cocycles (4.1),
modulo its members whose restriction along `η` obeys all relations that hold on `Z_f(L)`. The restriction along `η` of
a cocycle of `Rib(u, ρ; ℓ^m)` comes from a crystalline cocycle of a lattice of the class. 4.3 gives an equivariant
graph, whose lattice is in the class because the class is stable under the operations used. A divisibility of indices
from local Tate duality for crystalline cocycles then bounds the module of such maps modulo the reductions of
`Z_f(L)` by `δ_𝒞(L^∨(1))`. A reduction of `Z_f(L)` obeys the relations that hold on `Z_f(L)`, and the proof uses only
this implication; by 6.1 (a) the members whose restriction obeys these relations are those whose restricted class lies
in `H¹_f(K_Γ, L/ℓ^m)`.

*Proof route:* the lattices of a class are potentially crystalline, hence have continuous action
(CrystallineRepresentationsAndKisinModules §3.5 (g)), so the restriction along `η` of a Ribet cocycle is a continuous
cocycle and the Ribet classes restrict into `H¹(K_Γ, L/ℓ^m)`. By 4.3 for `a = ℓ^m`, every Ribet class is `β_*(d_k)`
for an equivariant `β : D_k → (R/ℓ^m)^d` that vanishes on `ℓ^{mk}∏_x M_n(R)`. The lattice `D_k`, restricted along
`η`, lies in `𝒞` (IdelicReciprocityCountsAndCyclotomicClassGroups §5.1 (a): it maps injectively into a sum of copies
of the lattices of the `u_x ∘ η`), and the restriction of `d_k` is a torsion class of `H¹(K_Γ, D_k)`, hence a class
of `H¹_f(K_Γ, D_k)` (CrystallineRepresentationsAndKisinModules §4.1 (f)): `d_k` is the class of the coboundary of the
identity of `∏_x M_n(R)`, and `ℓ^{mk}` times the identity lies in `D_k`. With `L′ = L^∨(1)`, an `R`-linear lift
`β̃ : D_k → L` of `β`, `ψ(y ⊗ λ) = λ(β̃(y))` and `f₀` the form of IdelicReciprocityCountsAndCyclotomicClassGroups
§5.2 (a′), `(m, ψ, f₀)` is a pairing of `D_k` and `L′` modulo `ℓ^m` (3.1), and the cup product of `β_*(d_k)` with
the reduction of a class `y` of `L′` through the perfect pairing `f₀∘ev` is the cup product of the reduction of `d_k`
with that of `y` under this pairing. So the restricted Ribet classes are orthogonal to the reductions of
`ℋ = H¹_f(K_Γ, L′)^{⊥𝒞}`, and §5.2 (c) there gives that the index of `H¹_f(K_Γ, L/ℓ^m)` in its sum with them divides
`[H¹_f(K_Γ, L′) : ℋ]`; all these groups are `R`-modules, so the bound holds for their lengths over `R`.

Let `j : Γ → G_{ℚ_ℓ}` be an open embedding, `K_Γ` the field fixed by `j(Γ)`, `R` the ring of integers of a finite
extension of `ℚ_ℓ`, `η : Γ → G` a homomorphism, `u_x : G → GL_n(R)` (`x` in a finite set) and `ρ : G → GL_d(R)`
representations. Let the lattices of all `u_x ∘ η` and the lattice `L` of `ρ ∘ η` lie in a class `𝒞 = 𝒞(F, K, U)`.
Prove that, for every `m`, the image under restriction along `η` of the Ribet classes `H¹_u(G, ρ; R/ℓ^m)` (4.1) is a
subgroup of `H¹(K_Γ, L/ℓ^m)` whose image in `H¹(K_Γ, L/ℓ^m)/H¹_f(K_Γ, L/ℓ^m)` has length at most `δ_𝒞(L^∨(1))`;
here `H¹_f(K_Γ, L/ℓ^m)` is the image of `H¹_f(K_Γ, L)` (4.1).

*Needs:* 3.1, 4.1, 4.3; IdelicReciprocityCountsAndCyclotomicClassGroups §5.1 (a) (a lattice with jointly injective
equivariant maps to finitely many lattices of a class is in the class), §5.2 (local duality for the Bloch–Kato
condition modulo `ℓ^m`: (a′) for every lattice `L` over `R` some `ℤ_ℓ`-linear form `f₀` on `R` makes
`(λ, x) ↦ f₀(λ(x))` a perfect pairing `L^∨(1) × L → ℤ_ℓ(1)`; (c) for potentially crystalline lattices `L`, `L′` over
`ℤ_ℓ` in perfect duality under an equivariant pairing with values in `ℤ_ℓ(1)`, a subgroup `ℋ ⊆ H¹_f(K, L′)` and a
subgroup `S̄ ⊆ H¹(K, L/ℓ^m)` orthogonal to the reductions of `ℋ` under the local Tate pairing modulo `ℓ^m`, the index
`[S̄ + H¹_f(K, L/ℓ^m) : H¹_f(K, L/ℓ^m)]` divides `[H¹_f(K, L′) : ℋ]`);
CrystallineRepresentationsAndKisinModules §3.5 (g) (a potentially crystalline action is continuous), §4.1 (f) (the
torsion of `H¹(K, T)` lies in `H¹_f(K, T)`).

[ShortProof], `New/Congruences/LocalLoss/TateDualBound.lean` (`New.Selmer.relLength_ribetCocycles_le`,
`New.Selmer.comesFromClass_of_mem_ribetCocycles`, `New.Selmer.relLength_le_of_comesFromClass`)

### 4.8 Tame classes from roots of unity, and lattices read at a place above ℓ

*Origin:* particular to this proof: polynomial conditions defined by roots of unity of orders `ℓ^a − 1` are tame types,
and a lattice in a conjugate self-dual representation of given level lies, at each place above `ℓ`, in the class given
by its jumps, crystalline away from `p₀p₁` and with the inertia polynomials of the representation at `p₀p₁`.

*Method of the formal proof:* a root of `y^{ℓ^a − 1} = 1` is a Teichmüller lift in the unramified ring of degree `a ≤ r`, so
its minimal polynomial over `ℤ_ℓ` is monic of degree at most `r`; take the product. For the lattices, the jumps,
admissibility and killing polynomials pass from `ℚ̄_ℓ` to a lattice over `O` by an equivariant embedding.

Prove:

1. (a) let `M` be a multiset of at most `N` elements of `ℚ̄_ℓ`, each with `y^{ℓ^a − 1} = 1` for some `1 ≤ a ≤ r`, and let a
   property `K` of polynomials over `O` hold for every polynomial `Q` with `Q(y) = 0` for each element `y` of `M`
   (no multiplicity is asked: `X^e − 1`, which has simple roots, is such a polynomial when its roots include the
   elements of `M`). Then `K` is a tame type for
   `(ℓ, r, Nr)`;
2. (b) let `R` be a conjugate self-dual representation of level `S` with jumps `τ`, in a class `𝓡` of such representations,
   `u` a lattice in `R` over `O`, and `w | ℓ` a place of `E`. Then `u`, restricted to the decomposition group at `w`, has
   at `γ_g` the jumps `τ(ι^{−1} ∘ g^{−1} ∘ e_w)`, with `e_w` as in 4.1. It lies in the class `𝒞(F_w, K_w, U_w)`, where `F_w`
   is `⊤` if `w ∤ p₀p₁` and `⊥` otherwise, `U_w(γ)` is the set of members of `τ(ι^{−1} ∘ g^{−1} ∘ e_w)` for a `g` with
   `γ_g = γ`, and `K_w(s, Q)` says that `w | p₀p₁` and that `Q` kills `s` on
   every member of `𝓡`, restricted to the decomposition group at `w`.

**In standard terms.** (a) is the step by which 6.3 (c) passes from a tame inertial type to a tame type. In (b),
through CrystallineRepresentationsAndKisinModules §3.7 (g), (h), and through the paragraph *In standard terms* of its
§3.7 for the coefficients `ℚ̄_ℓ`, `K_w(s, Q)` says that `w | p₀p₁` and that `Q(r(s)) = 0` for the Weil–Deligne
representation `r` (PadicHodgeTheory §5.3 (Potentially semistable periods and Fontaine's recipe)) of every member of
`𝓡` restricted to the decomposition group at `w`; the membership in a class asserted in (b) is then the case of
6.3 (a) for the lattice `u` of `R ∈ 𝓡`, which is crystalline at the places `w ∤ p₀p₁` above `ℓ` and potentially
crystalline at the others.

*Needs:* 3.1, 4.1; CongruencesOfTwistedThetaLifts §1.1 (the local conditions: finite type, jumps and killing polynomials
at a place), §1.2 (conjugate self-dual representations of given level); CrystallineRepresentationsAndKisinModules §2.4 (the
Witt vectors `W(𝔽_{ℓ^a})` embedded injectively in `ℚ̄_ℓ`); ShortGRH background (Teichmüller lifts under that embedding:
every root of `y^{ℓ^a − 1} = 1` in `ℚ̄_ℓ` is the image of the Teichmüller lift of an element of `𝔽_{ℓ^a}`, and
`W(𝔽_{ℓ^a})` is free of rank `a` over `ℤ_ℓ`; [ShortProof] `Lib/PadicHodge/Kisin/KummerChartExistence.lean`
(`New.Lift.exists_flatFq_teichmuller_eq`), `Lib/PadicHodge/Kisin/Modules.lean`
(`New.Lift.KummerChart.JumpLattice.finrank_wittFq`)).

[ShortProof], `New/Congruences/LocalLoss/LocalLattices.lean` (`New.Selmer.isTameType_of_roots`,
`New.Selmer.hasJumps_and_inClass_localLattice`, `New.Selmer.IsConjSelfDualOfLevel.inClass_localLattice`)

## Layer 5: The twisting theorem on the data

The general twisting theorem of Layer 2 is applied to the lattices of finitely many representations of main-summand type
and to Stickelberger systems built from the `L`-values of the ramified pairs. The character it gives is read as the
`ℓ`-adic avatar of a tame character of `U(1)`.

### 5.1 Main summands are Selmer data

*Origin:* particular to this proof: over all large coefficient rings, a lattice in a representation of main-summand type
is a Selmer datum with the Bloch–Kato conditions above `ℓ`, whose number is at most `(4f_D + 3)·rank·v_ℓ(n_GL)`.

*Method of the formal proof:* the span condition and the scalar `γ_*` are hypotheses on main summands. Conjugate
self-duality on traces makes `γ_*^{−c}` act by the same scalar. [ShortProof] takes for `Z_w` the crystalline cocycles
`Z_f(ρ_T)_w`, with the crystalline relations, and the rank condition on the `Z_w` follows from the rank formula
(4.4 (a)) and the bound on negative jumps. The global term is bounded through an element with cyclotomic
character `p_l^{rank}` acting by a scalar `α`: `α − χ(g^c)α′ = (1 − p_l^d)α` with `d = rank·max(t′, 1) ≤ rt` kills
`Hom_G(W_a, W_a^{*c})`, and `v_ℓ(p_l^d − 1) ≤ v_ℓ(n_GL)`. The local terms at the places above `p₀p₁` are bounded by the
length of the kernel of `ρ(γ) − 1` for an inertial `γ` (evaluation at a tame generator and a Frobenius element), hence by
the determinant bounds of the hypotheses.

*Proof route:* the method line, on classes. The Bloch–Kato conditions are saturated
(CrystallineRepresentationsAndKisinModules §4.1 (f)), and the rank condition of 1.1 for them is
`Σ_{w|ℓ} Σ_σ #{u ∈ J_w(σ) : u < 0} ≤ f_D·n` by 4.4 (a), the bound on negative jumps; the local term at a place
`v ∤ ℓ` is at most `len_O ker(ρ(γ) − 1)` for an inertial `γ` (IdelicReciprocityCountsAndCyclotomicClassGroups
§3.2 (b), cited in 1.1), which gives the bound of the method line.

Let `D` be the data, `ι : ℂ ≅ ℚ̄_ℓ`, and `R` a representation of main-summand type of rank `n` for some `(t′, J)`. Let `w` be
a chosen place not above `ℓ` and `g₀` its tame generator. Prove that for all large coefficient rings `O` there is a Selmer
datum `T` for (the bad places, `g₀`) over `O` such that `ρ_T` is a lattice in `R`, `S_T` is the set of places above `ℓ p₀ p₁`,
the local conditions of `T` above `ℓ` are the Bloch–Kato conditions `L_w = H¹_f(E_w, ρ_T)` (4.1), and
`len_ℓ β_T ≤ (4f_D + 3)·n·v_ℓ(n_GL)`.

*Needs:* 1.1, 4.1, 4.4, 4.8; CrystallineRepresentationsAndKisinModules §4.1 (f) (the quotient of `H¹(K, T)` by the
Bloch–Kato condition is torsion-free); CongruencesOfTwistedThetaLifts §1.3 (main summands: the hypotheses on an `ℓ`-adic
representation of `G_E` under which its Selmer groups are estimated), §1.1 (bad places);
DivisibilityOfThetaDerivatives §1.5 (the chosen places, over whose residue fields `n_GL` is the order of `∏ GL_{rt}`).

[ShortProof], `New/Congruences/Selmer/MainSummands.lean` (`New.Selmer.IsMainSummandLike.eventually_exists_selmerDatum`,
`New.Selmer.IsMainSummandLike.normLength_congruenceTerm_le`)

### 5.2 L-values of a ramified pair as integral measures, and avatars of tame characters

*Origin:* adapted from the `p`-adic `L`-functions of CM fields (Katz (1978)) and from theta elements (Bertolini and
Darmon (1996); Chida and Hsieh (2018)), integral group-ring elements that interpolate twisted Hecke `L`-values, with
Euler-factor norm relations: here, for a pair
ramified at the chosen places, a function of the tame characters of `U(1)` that is, at each modulus, evaluation on a
group-ring element integral at every prime away from the modulus, and gives at twists a power of the absolute value of
the ratio of twisted to untwisted partial `L`-values.

*Method of the formal proof:* for `z ≥ 2` the function is an integral multiple of the algebraic part of the `L`-value, the
squared norm of a theta lift from `U(1)`. For `z = 1` it is a determinant theta period on `U(2)` times its conjugate, which
gives the square of the ratio. Adding a place to the modulus multiplies the element by Euler factors. For the avatars, a
character for `Q` comes from an idele class character `η`. Restricted to `U(1)(𝔸)`, `η` factors through the class group of
tame level `Q`, so it comes from a tame character `μ`, and the Galois character is the avatar of `μ^{−1}`.

Let `D` be the data and `(ν, z)` a ramified pair. Prove:

1. (a) there is a function `F` on the tame characters of `U(1)` with: `F(1) ≠ 0`; at each modulus `Q`, finitely many points
   `u_a ∈ U(1)(𝔸)` and coefficients `c_a ∈ ℂ`, integral at every prime `l` not dividing the norm of `Q` under every
   embedding `ℂ → ℂ_l`, with `F(ϑ′) = Σ_a c_a ϑ′(u_a)` for all `ϑ′` of modulus `Q`; for `v` not in the modulus `Q_ϑ` of `ϑ`
   and `ϑ′` equal to `ϑ` with `v` added to the modulus, `F(ϑ′) = F(ϑ)·∏_{k∈I} ∏_{δ=±1}(1 − (νϑ)_v(ϖ_v)^δ/Nv^k)`, the base
   change of `νϑ` read at a uniformiser at `v`; and `F(ϑ) = F(1)·N(Q_ϑ)^{m₀}·(|L(z, (νϑ)^{−1})|/|L(z, ν^{−1})|)^{m₀+1}`
   at every twist `ϑ`, with `N(Q_ϑ) = ∏_{w∈Q_ϑ} Nw` and the quotient the ratio of the pair at `ϑ` and the sign `+1`
   (Conventions). Here `(I, m₀) = ({z}, 0)` for `z ≥ 2` and `({0, 1}, 1)` for `z = 1`;
2. (b) for an auxiliary set `Q` for the bad places, every character `ψ : G_E → ℚ̄_ℓ` for `Q` is, for some tame
   character `τ` of modulus `Q`, the `ℓ`-adic avatar of the base change of `τ^{−1}` to `E`.

*Needs:* NormsOfThetaLiftsAndExchangeIdentities §§2.5, 2.7, 4.2, 6.1 (Hecke `L`-values as squared norms: from
§2.5 the integral algebraic part, from §2.7 the determinant theta period at `z = 1` and from §4.2 its size, from
§6.1 integral measures);
DivisibilityOfThetaDerivatives §1.6 (pairs); DeterminantsOfThetaLiftChains §1.1 (ramified pairs and the ratio of a
pair); OneSidedPrimeSumBoundsAndAdmissibleData §3.4 (tame characters and twists);
IdelicReciprocityCountsAndCyclotomicClassGroups §9.1 (the `ℓ`-adic avatar of an algebraic Hecke character:
a continuous character of `G_E` whose value at most geometric Frobenius elements is `ι` of the value of the
Hecke character at a uniformiser, and which is given on the image of the Artin map by the Hecke character).

[ShortProof], `New/Congruences/Selmer/ClassSums.lean` (`New.Data.CriticalPair.exists_isTwistMeasure`,
`New.Data.CriticalPair.IsTwistMeasure`, `New.Selmer.exists_tameChar_invAvatar_eq`)

### 5.3 The Stickelberger systems of the L-values

*Origin:* particular to this proof: the integral measure of a ramified pair, mapped to the group rings of the `Cl_Q`, is
a Stickelberger system for the bad places and the tame generator at a chosen place, whose values at twists have the
`ℓ`-adic size of a power of the ratio of `L`-values.

*Method of the formal proof:* the elements are the images of the integral group-ring elements of 5.2 (a), read on `Cl_Q`
through `y ↦ y/ȳ`. The character `ϑ` is the `ℓ`-adic avatar of the base change of `ν^{−δ}`. It is unramified outside the bad
places, and at the tame generator of the chosen place it is a nontrivial root of unity with `v(ϑ(g₀) − 1) ≤ v(Nw − 1)`. The
Euler factors of 5.2 (a) give the norm relation, and the values at twists give the norms.

Let `D` be the data, `ι : ℂ ≅ ℚ̄_ℓ`, `δ = ±1`, `(ν, z)` a ramified pair, `w` a chosen place not above `ℓ` and `g₀` its tame
generator. Prove that there is a Stickelberger system `Y` for (the bad places, `g₀`) with:

1. (a) `β_Y ≤ v(1(Θ_∅)) + 4v(Nw − 1)`;
2. (b) for every twist `ξ` whose modulus `Q` is auxiliary for the bad places and whose inverse avatar `ψ`, the `ℓ`-adic
   avatar of the base change of `ξ^{−1}` to `E`, is a character for `Q`:
   `|ψ(Θ_Q)| = |1(Θ_∅)|·|ι(|L(z, (νξ^δ)^{−1})|/|L(z, ν^{−1})|)|^i`, the quotient being the ratio of the pair at `ξ` and
   `δ` (Conventions, with `Q_ξ = Q`), and `i = 2` if `z = 1`, `i = 1` otherwise;
3. (c) consequently, for such `ξ` and every `c ≥ 0`, `v(ψ(Θ_Q)) ≤ β_Y + c` implies
   `v(ι(|L(z, (νξ^δ)^{−1})|/|L(z, ν^{−1})|)) ≤ 4v(Nw − 1) + c`.

*Needs:* 2.3, 5.2; DivisibilityOfThetaDerivatives §1.5 (the chosen places), §1.6 (pairs); DeterminantsOfThetaLiftChains
§1.1 (ramified pairs and the ratio of a pair); OneSidedPrimeSumBoundsAndAdmissibleData §3.4 (twists);
IdelicReciprocityCountsAndCyclotomicClassGroups §9.1 (the `ℓ`-adic avatar of an algebraic Hecke character: a
continuous character of `G_E` whose value at most geometric Frobenius elements is `ι` of the value of the Hecke
character at a uniformiser, and which is given on the image of the Artin map by the Hecke character).

[ShortProof], `New/Congruences/Selmer/LValueSystems.lean` (`New.Selmer.exists_stickelbergerSystem_β_le_and_norm_eq`,
`New.Selmer.exists_stickelbergerSystem_ellVal_ratio_le`, `New.Data.CriticalPair.stickelbergerChar`)

### 5.4 The twisting theorem

*Origin:* particular to this proof: for finitely many representations of main-summand type, one tame anticyclotomic
character of `U(1)` all of whose first `m` powers have small ramification, make every twisted Bloch–Kato Selmer group
with divisible coefficients of length at most `e'_ℓ`, and keep every ratio of twisted to untwisted `L`-values of a
ramified pair of valuation at most `e'_ℓ`.

*Method of the formal proof:* take a chosen place `w₀` not above `ℓ`, with norm a level prime `p_{i₀}`, and its tame
generator `g₀`. 5.1 gives Selmer data over one large `O` with `len_ℓ β_T ≤ c = (4f_D + 3)r·v_ℓ(n_GL)` at the torsion level
`c + 2`. 5.3 gives one Stickelberger system for each ramified pair and sign. Apply 2.7 with `ε = 2^{−ℓ}`. 5.2 (b) reads the
character as the avatar of the inverse of a tame character `τ`; it is `m`-fold because all `ψ^j` ramify at every prime of
`Q`. The Selmer bound for a datum gives the Bloch–Kato Selmer bound for the twisted representation, and
`4v(p_{i₀} − 1) + 2^{−ℓ} ≤ e'_ℓ`. The twisted lattice is unramified outside the places above `ℓp₀p₁` and those of
`Q ∪ Q̄`: `R_i` is unramified outside the places above `ℓp₀p₁` (CongruencesOfTwistedThetaLifts §§1.2, 1.3), and `ψ`
outside `Q ∪ Q̄`. [ShortProof] states (b) for the module of the locally constant cocycles with values in `Frac(O)/O`
that are unramified outside these places, obey the crystalline relations of the twisted lattice above `ℓ` and vanish
at `γ`; by 6.1 (b) its classes form the Bloch–Kato Selmer group of (b), each with exactly one such cocycle.

*Proof route:* the method line, on classes. For the Selmer datum of 5.1 and a character `ψ` for `Q`, the twisted
Selmer group with coefficients `Frac(O)/O` (1.1) has the Bloch–Kato conditions above `ℓ` (4.1; `ψ` is trivial on the
decomposition groups above `ℓ`), is relaxed at the places of `S_T ∪ Q ∪ Q̄` not above `ℓ`, and is unramified
elsewhere; there the twisted lattice is unramified, and the unramified condition is the Bloch–Kato condition
(SelmerIwasawaCohomology §2.15 (iv)). So it is the Bloch–Kato Selmer group of (b), and the bound of 2.7 (b) is the
bound of (b).

Let `D` be the data, `ℓ` a prime, `ι : ℂ ≅ ℚ̄_ℓ`, and `R_i` (`i` in a finite set) representations of main-summand type
(each for some `t′`, `J`). Prove that there is an `m`-fold twist `τ` such that every `ξ = τ^j`, `1 ≤ j ≤ m`, satisfies:

1. (a) the modulus `Q` of `ξ` is auxiliary for the bad places, the inverse avatar `ψ` of `ξ` (5.3 (b)) is a character for `Q`, and
   `Σ_{w∈Q} v(ψ(γ_w) − 1) ≤ e'_ℓ` for some family of tame generators `γ_w`;
2. (b) for every `i` there are `γ` inertial at a place not above `ℓ` and `ζ ∈ ℤ̄_ℓ` such that, for all large `O`, `R_i` has a
   lattice over `O` on whose twist by `ψ` the element `γ` acts by the scalar `ζ`, with `ζ − 1` a unit; the twisted
   lattice is unramified outside the places above `ℓ p₀ p₁` and those of `Q ∪ Q̄`; and its Bloch–Kato Selmer group with
   coefficients `Frac(O)/O`, relaxed at the places above `p₀p₁` that are not above `ℓ` and at the places of `Q ∪ Q̄`
   (SelmerIwasawaCohomology §§2.9, 4.9), has `len_ℓ ≤ e'_ℓ`;
3. (c) for every ramified pair `(ν, z)` and every sign `s`, its ratio at `ξ` and `s` (Conventions, with `Q_ξ = Q`)
   satisfies `v(ι(|L(z, (νξ^s)^{−1})|/|L(z, ν^{−1})|)) ≤ e'_ℓ`.

*Needs:* 2.7, 5.1, 5.2, 5.3; SelmerIwasawaCohomology §2.9 (Compact and rational Galois Selmer groups), §2.15 (Finite
against unramified classes at bad primes), §4.9 (The Bloch–Kato local condition on `T` and `W`);
CongruencesOfTwistedThetaLifts §§1.2, 1.3 (representations of a level, main summands), §1.5 (the crystalline Selmer
length with divisible coefficients; the number `e'_ℓ`), §4.1 (auxiliary twists); OneSidedPrimeSumBoundsAndAdmissibleData
§3.4 (`m`-fold twists).

[ShortProof], `New/Congruences/Selmer/TwistingTheorem.lean` (`New.Selmer.exists_mFoldTwist_hasDivisibleSelmerLengthLe`,
`New.Selmer.SelmerDatum.TwistedLengthLe.hasDivisibleSelmerLengthLe`)

## Layer 6: Comparison with the standard theory

The statements of Layers 1–5 are on Selmer groups of classes, Bloch–Kato conditions and the local Tate pairing.
`[ShortProof]` states them on modules of cocycles cut out by linear relations, on crystalline cocycles, and on cup
products of cocycles with values in `ℚ̄_p^×`. This layer states the facts about cocycles that the proofs use and that
relate the groups of classes to those modules: which cocycles represent the classes of a Selmer group, and how linear
relations on cocycles cut out the Bloch–Kato conditions (6.1); how cup products of cocycles compute the local Tate
pairing (6.2); and it compares the classes of lattices of 3.1 with the Weil–Deligne representations and inertial
types of potentially crystalline representations (6.3). It rests on two comparisons that other roadmaps state and that
are not restated here: that of crystalline and potentially crystalline lattices, the Bloch–Kato condition, Hodge–Tate
jumps and the linear Frobenius with Fontaine's theory, in CrystallineRepresentationsAndKisinModules §§3.1, 3.4, 3.5,
3.7 and 4.1, and that of Selmer groups of classes with the modules of cocycles of `[ShortProof]`, in
GaloisRepresentationsOfUnitaryEigenforms §10.7 (Cocycles of Selmer classes and the modules of cocycles of the formal
proof).

Throughout, `(Γ, j)` is a group with an open embedding `j` into `G_{ℚ_p}`, `K_Γ` is the field fixed by `j(Γ)`, and `Γ`
carries the topology of `j(Γ) = G_{K_Γ}`, whose continuous cohomology is written `H^i(K_Γ, ·)`. The local statements
6.1 (a) and 6.2 hold, with the same proofs, when `O` is the ring of integers of any finite extension of `ℚ_p`, as in
3.1; 4.7 uses them for such a ring. A potentially crystalline lattice (3.1) has continuous action
(CrystallineRepresentationsAndKisinModules §3.5 (g)), and its Tate dual is potentially crystalline
(CrystallineRepresentationsAndKisinModules §3.6 (c)). For a lattice `X` over `O` with continuous action,
`H¹_f(K_Γ, X)` is the preimage in `H¹(K_Γ, X)` of the Bloch–Kato condition `H¹_f(K_Γ, X[1/p])`
(SelmerIwasawaCohomology §4.9 (The Bloch–Kato local condition on `T` and `W`)). For `B = O/a` with `a ≠ 0`, or
`B = Frac(O)/O`, the module `X_B = X ⊗_O B` is discrete, and its Bloch–Kato condition `H¹_f(K_Γ, X_B)` is the image of
`H¹_f(K_Γ, X)`, respectively of `H¹_f(K_Γ, X[1/p])`, the forward propagation of SelmerIwasawaCohomology §2.5
(Propagating local conditions). `Z_f(X)`, the *crystalline cocycles* of `X`, is the module of `[ShortProof]`: the maps
`c : Γ → X` such that `1 ⊗ c(g) = gy − y` for some `y ∈ B_max ⊗ X` and all `g`. They are the cocycles of the classes of
`H¹_f(K_Γ, X)`, and they are continuous, for every lattice `X` with continuous action
(CrystallineRepresentationsAndKisinModules §4.1 (e), (f)). A *relation* for `X` on `Γ` is a finitely supported function
`f` from `Γ` to the `O`-linear endomorphisms of `X`; a map `z` from `Γ` to `X ⊗_O B`, for an `O`-module `B`, *obeys* it
if `Σ_g f(g)z(g) = 0`, and the relation *holds on* a set of maps `Γ → X` if each of them obeys it. A *relation* on
`G_E` is a finitely supported function `f : G_E → M_n(O)`, obeyed by a map `z : G_E → Bⁿ` if `Σ_g f(g)z(g) = 0`; for
`ρ` as below and `w | ℓ`, the *crystalline relations* of `ρ` are the relations supported on some `D_w` that hold on
`Z_f(ρ)_w = Z_f(X_w)`, `X_w` the lattice `Oⁿ` with the action of `D_w`. For a set `S` of finite places and a set `L` of
relations, `Z¹(ρ, S, L; B)` is the module of GaloisRepresentationsOfUnitaryEigenforms §10.7: the locally constant
cocycles `G_E → Bⁿ` that vanish on the inertia groups above the places outside `S` and obey `L`.

### 6.1 Normalised cocycles and linear relations

*Origin:* adapted from the finite local condition `H¹_f` of Bloch and Kato (1990) and the Selmer groups it defines:
here the presentation of a propagated local condition, the Bloch–Kato condition among them, by linear relations on
cocycles, and of the Selmer groups of Layers 1, 2 and 5 by the cocycles of their classes that vanish at an element
acting by a scalar, which are the modules of cocycles with which `[ShortProof]` works. [ShortProof] states no such
comparison.

*Method:* (a) A relation `f` that holds on `Z_L` holds on the coboundaries of `X`, which are cocycles of the class
`0 ∈ L`; so `Σ_g f(g)(g − 1) = 0` on `X` and on `X_B`, and `λ_f` is defined on classes. `Z_L` contains the
coboundaries, is finitely generated, as `H¹(K_Γ, X)` is (CrystallineRepresentationsAndKisinModules §4.1 (f)), and is
saturated in the maps `Γ → X`: if `a·c ∈ Z_L` with `a ≠ 0`, then `c` is a continuous cocycle and `a[c] ∈ L`, so
`[c] ∈ L`. So its reduction modulo `ϖ` injects into the maps `Γ → X/ϖ`, and evaluation on some finite set `F ⊆ Γ` is
injective on that reduction. The values of `Z_L` on `F` then form a direct summand `P` of `X^F`, and the relations
supported on `F` that hold on `Z_L` are the `O`-linear maps `X^F → X` that vanish on `P`; so a map `z : Γ → X ⊗ B`
obeys them exactly when its restriction to `F` lies in `P ⊗ B`, that is, agrees on `F` with a unique element of
`Z_L ⊗ B`. The same holds on `F ∪ {g}` for every `g ∈ Γ`, with the same element; so the maps that obey every relation
that holds on `Z_L` are the maps given by the elements of `Z_L ⊗ B`, which are continuous cocycles whose classes form
`L(B)`. The instances of the cocycle rule are among these relations, and every cocycle of a class of `L(B)` is given
by an element of `Z_L ⊗ B` (a coboundary of `X ⊗ B` is given by coboundaries of `X`); this gives the common kernel. A
locally constant map into `X ⊗ Frac(O)/O` takes values in `ℓ^{−k}X/X ≅ X/ℓ^k` for some `k`, which reduces
`B = Frac(O)/O` to `B = O/ℓ^k`. For `L = H¹_f(K_Γ, X)`, which has torsion-free quotient, `Z_L = Z_f(X)`
(CrystallineRepresentationsAndKisinModules §4.1 (e), (f)). (b) A coboundary `g ↦ ρ(g)x − x` that vanishes at `γ` has
`(ζ − 1)x = 0`, so `x = 0`; every class has exactly one cocycle vanishing at `γ`, obtained by subtracting the
coboundary of `(ζ − 1)^{−1}z(γ)`. At the finite places outside the places of allowed ramification, and at the places
away from `ℓ` to which `F` assigns the unramified condition with inertia acting trivially on `Bⁿ`, a class is
unramified exactly when its cocycles vanish on the inertia groups. At a place above `ℓ` this is not so in general,
even where the propagated condition is the unramified one; there (a) at `D_w` shows that the cocycles of a class in
`𝓛_w(B)` obey the relations that hold on `Z_{L_w}`, and that a locally constant cocycle obeying them has its class
in `𝓛_w(B)`. The ties are equations on the values of any cocycle of the class (1.1). The third sentence is (a) at each
`D_w` with `L_w = H¹_f(E_w, Oⁿ)` and `Z_{L_w} = Z_f(X_w)`, for every `ρ` whose reductions are locally constant;
without the relation at `γ`, this is the passage between the modules of cocycles and the Selmer groups of
GaloisRepresentationsOfUnitaryEigenforms §10.7, (a) and (b), and with it §10.7 (e) there. (c) `ψ` is unramified
outside `Q ∪ Q̄`, which does not meet `S₀ ⊇ S_T`, and trivial on the decomposition groups above `ℓ` (Conventions). So
`ψρ` is trivial on the inertia groups outside `S_T ∪ Q ∪ Q̄`; `ψ(γ_*) = 1`, `γ_*` being inertial at a place of `S_T`,
so `ψρ(γ_*) = ζ_*` with `ζ_* − 1` a unit; and `ψρ` and `ρ` agree on the decomposition groups above `ℓ`. Over `O′`,
`H¹_f(E_w, O′ⁿ) = H¹_f(E_w, Oⁿ) ⊗_O O′`; if `L_w ⊇ H¹_f(E_w, Oⁿ)`, then `𝓛_w(B)` contains the Bloch–Kato condition with
coefficients `B`, and the Selmer groups grow with their local conditions (SelmerIwasawaCohomology §2.3); outside
`S_T ∪ Q ∪ Q̄` the unramified condition is the Bloch–Kato condition (SelmerIwasawaCohomology §2.15).

Let `ℓ` be a prime, `O` a coefficient ring with uniformiser `ϖ`, and, in the global statements, `B` either `O/a` with
`a ≠ 0` or `Frac(O)/O`; in the local statements `p = ℓ`. In the global statements `E` is a CM field, `ρ : G_E → GL_n(O)`
a homomorphism whose reductions modulo every `ℓ^M` are locally constant, and `S` a finite set of finite places that
contains the places above `ℓ`, such that `ρ` is trivial on the inertia groups above the places outside `S`. For `w | ℓ`,
the decomposition group `D_w` is identified with `G_{E_w}` through the embedding of 4.1
(IdelicReciprocityCountsAndCyclotomicClassGroups §1.3 (Decomposition groups as absolute Galois groups of completions)),
and `X_w` is `Oⁿ` with the action of `D_w` through `ρ`; `Z_f(ρ)_w = Z_f(X_w)` and the crystalline relations of `ρ` are
those of the opening of this layer. The *Bloch–Kato Selmer group of `ρ` relaxed at `S`*, `H¹_{f,S}(E, Bⁿ)`, is the group
of the classes in `H¹(G_E, Bⁿ)` (continuous cohomology, `Bⁿ` discrete with the action through `ρ`) that are unramified
at every finite place outside `S` and whose restriction to `D_w` lies in `H¹_f(E_w, (X_w)_B)` for every `w | ℓ`. It is
the Selmer group of SelmerIwasawaCohomology §2.9 (Compact and rational Galois Selmer groups) for the places of `S` and
the infinite places, which are complex, with the Bloch–Kato conditions above `ℓ` and the relaxed conditions at the other
places of `S`. Outside `S`, where `ρ` is unramified, the unramified condition is the Bloch–Kato condition
(SelmerIwasawaCohomology §2.15 (Finite against unramified classes at bad primes), (iv) for `B = Frac(O)/O` and the
sentence after (iv) for `B = O/a`); so `H¹_{f,S}(E, Bⁿ)` is the Bloch–Kato Selmer group of `ρ` with coefficients `B`,
relaxed at the places of `S` not above `ℓ`. Prove:

1. (a) (local) let `X` be a lattice over `O` with continuous action of `Γ`, `L ⊆ H¹(K_Γ, X)` an `O`-submodule with
   torsion-free quotient, `Z_L` the module of the continuous cocycles of the classes of `L`, `B` an `O`-module killed
   by a power of `ℓ` or `B = Frac(O)/O`, and `L(B) ⊆ H¹(K_Γ, X ⊗ B)` the image of `L ⊗_O B` (of `L ⊗_O Frac(O)` when
   `B = Frac(O)/O`). Every relation `f` that holds on `Z_L` vanishes on the coboundaries with values in `X ⊗ B`, so that
   `λ_f(x) = Σ_g f(g)z(g)`, for any cocycle `z` of `x`, is a well-defined `O`-linear map
   `λ_f : H¹(K_Γ, X ⊗ B) → X ⊗ B`; and `L(B)` is the common kernel of the `λ_f`. For `L = H¹_f(K_Γ, X)`,
   `Z_L = Z_f(X)`: the Bloch–Kato condition `H¹_f(K_Γ, X_B)` is the common kernel of the `λ_f` for the relations `f`
   that hold on `Z_f(X)`. The instances `z(gh) − z(g) − g·z(h)` of the cocycle rule are relations that hold on `Z_L`;
   consequently a map `Γ → X ⊗ B`, locally constant when `B = Frac(O)/O`, obeys every relation that holds on `Z_L`
   exactly when it is a continuous cocycle whose class lies in `L(B)`, and for `B = O/a` these maps are the
   reductions modulo `a` of the members of `Z_L`;
2. (b) (global) let `γ ∈ G_E` with `ρ(γ) = ζ·1` and `ζ − 1` a unit of `O`; every class of `H¹(G_E, Bⁿ)` has exactly
   one cocycle that vanishes at `γ` (GaloisRepresentationsOfUnitaryEigenforms §10.7 (e)). Let `F` be a Selmer structure
   on `Bⁿ` (Conventions) with `Σ(F) ⊆ S ∪ {v | ∞}` whose conditions are: above `ℓ`, the propagations `𝓛_w(B)` of
   saturated `L_w ⊆ H¹(E_w, Oⁿ)` (1.1); at the other places that carry a condition, the unramified condition at places
   where `ρ` is unramified, or tie conditions (1.1). Then the cocycles vanishing at `γ` of the classes of `H¹_F(E, Bⁿ)`
   are the locally constant cocycles `z` with `z(γ) = 0` that vanish on the inertia groups above every finite place
   outside the places of allowed ramification of `F` and above every place away from `ℓ` to which `F` assigns the
   unramified condition with inertia acting trivially on `Bⁿ`, that obey, for each `w | ℓ`, the relations supported on
   `D_w` that hold on `Z_{L_w}`, and that obey the ties. Moreover, let `L` consist of the relation `z(γ) = 0` and of
   crystalline relations of `ρ`: the module `Z¹(ρ, S, L; B)` contains the cocycles vanishing at `γ` of the classes of
   `H¹_{f,S}(E, Bⁿ)`, and consists of them if `L` contains every crystalline relation of `ρ`. A subset of the
   crystalline relations guarantees the containment and can give the equality;
3. (c) (Selmer data) let `T` be a Selmer datum for `(S₀, g₀)` with `ρ = ρ_T` and `L_w ⊇ H¹_f(E_w, Oⁿ)` for every
   `w | ℓ`, `Q` an auxiliary set for `S₀`, `O′ ⊇ O` a coefficient ring, `ψ : G_E → O′^×` a character for `Q`, and
   `B = O′/a` with `a ≠ 0` or `B = Frac(O′)/O′`. Then `Sel_Q(Tψ; B)` (1.1) contains the group `H¹_{f,S}(E, Bⁿ)` of
   `ψρ` over `O′` for `S = S_T ∪ Q ∪ Q̄`, and is equal to it for the Bloch–Kato datum, `L_w = H¹_f(E_w, Oⁿ)` at every
   `w | ℓ`. In particular, for the Bloch–Kato datum, if `len_ℓ Sel_Q(Tψ) ≤ b` (1.1), then for all large `O′` the
   Bloch–Kato Selmer group of `ψρ` with coefficients `Frac(O′)/O′`, relaxed at the places of `S_T ∪ Q ∪ Q̄` not above
   `ℓ`, has normalised length at most `b`.

A Selmer datum of `[ShortProof]` records its condition above `ℓ` through a module `Z_w` of cocycles and the relations
that hold on it; by (a) these relations cut out the propagation of the saturation of the classes of `Z_w`, and
`L_w` is that saturation. When they are all the crystalline relations of `ρ`, as for the Selmer data of 5.1, they
give the Bloch–Kato condition; a subset of the crystalline relations gives a condition that contains the Bloch–Kato
condition, and can be equal to it.

*Needs:* 1.1, 3.1, 4.1; CrystallineRepresentationsAndKisinModules §4.1 (The finite condition: saturation, extensions,
reduction modulo `p^m` and the Bloch–Kato condition), (d), (e) and (f), for the Bloch–Kato condition of a lattice with
continuous action: its reductions, the continuity of the cocycles of its classes, the finite generation of `H¹(K, T)`
and the torsion-free quotient; GaloisRepresentationsOfUnitaryEigenforms §10.7 (Cocycles of Selmer classes and the
modules of cocycles of the formal proof), (a), (b) and (e), for the modules of cocycles and the normalised
representatives; IdelicReciprocityCountsAndCyclotomicClassGroups §1.3 (Decomposition groups as absolute Galois groups of
completions); CongruencesOfTwistedThetaLifts §§1.2, 1.3 (representations of a level and main summands);
SelmerIwasawaCohomology §2.3 (Change of local conditions), §2.5 (Propagating local conditions), §2.9 (Compact and
rational Galois Selmer groups), §2.15 (Finite against unramified classes at bad primes), §4.9 (The Bloch–Kato local
condition on `T` and `W`); ArithmeticGaloisDuality §R02.1.3 (Lattices, rational and torsion coefficients).

### 6.2 The local Tate pairing on cocycles

*Origin:* adapted from local Tate duality and from the orthogonality of the Bloch–Kato conditions under it
(PadicHodgeRegulators §1.6 (Local duality of the Bloch–Kato conditions)): here the cup products of 3.1 computed on
crystalline cocycles, through 2-cochains with values in `ℚ̄_p^×`, as `[ShortProof]` computes them, and the
cup-orthogonal classes, the dual defect and the cup exponent of 3.1 read on the crystalline cocycles. [ShortProof]
states no such comparison.

*Method:* (a) As `ψ` is equivariant modulo `p^m`, `gψ − ψ ∈ p^m·(Y ⊗ L)^∨(1)`, and `c_P(g) = p^{−m}(gψ − ψ)` is the
cocycle that the connecting map attaches to the reduction of `ψ`; `1 ⊗ c_P(g) = g·y − y` for `y = p^{−m} ⊗ ψ` in
`B_max ⊗ (Y ⊗ L)^∨(1)`, so `c_P` is a crystalline cocycle, continuous, with class in `H¹_f`. (b) `a` and
`c` are continuous cocycles (CrystallineRepresentationsAndKisinModules §4.1 (e)) whose reductions modulo `p^m` are
continuous cocycles (CrystallineRepresentationsAndKisinModules §4.1 (d)) with classes `ȳ` and `x̄`. The
2-cochain of (b) is `ε_m` of their cup product through `b_P`, a continuous 2-cocycle with values in
`μ_{p^m} ⊂ ℚ̄_p^×`. If its class in `H²(K_Γ, μ_{p^m})` vanishes, it is the coboundary of a continuous
cochain with values in `μ_{p^m}`. Conversely, if it is the coboundary of a continuous cochain with values in `ℚ̄_p^×`,
its class dies in `H²(K_Γ, ℚ̄_p^×)`, and `H²(K_Γ, μ_{p^m}) → H²(K_Γ, ℚ̄_p^×)` is injective by Hilbert 90 and the
Kummer sequence (ProfiniteCohomology §9.6 (The Kummer sequence and isomorphism)); the identification
`H²(K_Γ, μ_{p^m}) ≅ ℤ/p^m` is that of ClassFieldTheory §5.1 (Mathematical interface). (c) `Z_f(X)` is the module of
the continuous cocycles whose class lies in `H¹_f(K_Γ, X)`, for `X = Y` and `X = L`, free of the stated rank
(CrystallineRepresentationsAndKisinModules §4.1 (e), (f)); `Z_f(L)` modulo the coboundaries, which lie in the
preimage, is `H¹_f(K_Γ, L)`, and by (b) the condition on a crystalline cocycle is the condition on its class. (d) `f∘ψ`
is an equivariant pairing `Y × L → ℤ_p(1)`, so it gives an equivariant map `L[1/p] → Y[1/p]^*(1)` that carries `H¹_f`
into `H¹_f` (PadicHodgeRegulators §1.1 (The Bloch–Kato local conditions H¹_e, H¹_f, H¹_g)). `Y[1/p]` is de Rham, being
potentially crystalline (CrystallineRepresentationsAndKisinModules §3.4 (j), through PadicHodgeTheory §3.3 (Fontaine's
functors and Hodge–Tate descent)), so `H¹_f(K_Γ, Y[1/p])` and `H¹_f(K_Γ, Y[1/p]^*(1))` are orthogonal in
`H²(K_Γ, ℚ_p(1))` (PadicHodgeRegulators §1.6). The cup product of `y` and `x` through `f∘ψ` in `H²(K_Γ, ℤ_p(1))`
therefore maps to `0` in `H²(K_Γ, ℚ_p(1))`; as `H²(K_Γ, ℤ_p(1)) = lim_m H²(K_Γ, μ_{p^m}) ≅ ℤ_p` is torsion-free
(ArithmeticGaloisDuality §R02.1.2 (Continuous cochains into inverse limits), §R02.1.3 (Lattices, rational and torsion
coefficients)), it is `0`, and so is its reduction `ȳ ∪_P x̄`.

Let `(Γ, j)` be as in the introduction of this layer, `O` a coefficient ring, and `Y`, `L` potentially crystalline
lattices over `O` (3.1). For a pairing `P = (m, ψ, f)` of `Y` and `L` modulo `p^m`, `b_P` and `∪_P` are those of 3.1,
`c_P(g) = p^{−m}(gψ − ψ)`, and `ε_m` is a fixed embedding of `ℤ/p^m(1)` into `ℚ̄_p^×`. Prove:

1. (a) `c_P` is a continuous cocycle of `(Y ⊗ L)^∨(1)`, crystalline, with class in `H¹_f(K_Γ, (Y ⊗ L)^∨(1))`; it
   represents the image of the reduction of `ψ` under the connecting map of `0 → X → X → X/p^m → 0`,
   `X = (Y ⊗ L)^∨(1)`, the first map being multiplication by `p^m`; it is the crystalline cocycle that `[ShortProof]`
   attaches to the pairing;
2. (b) for continuous cocycles `a`, `c` of classes `y ∈ H¹_f(K_Γ, Y)`, `x ∈ H¹_f(K_Γ, L)` and a pairing `P` modulo
   `p^m`, `ȳ ∪_P x̄ = 0` exactly when the 2-cochain `(g, h) ↦ ε_m(b_P(a(g), g·c(h)))` with values in `ℚ̄_p^×` is the
   coboundary of a continuous 1-cochain `Γ → ℚ̄_p^×`, `ℚ̄_p^×` discrete, `Γ` acting through `j`; this is the condition
   by which `[ShortProof]` defines cup-orthogonality;
3. (c) `Z_f(L)`, the module of the cocycles of the classes of `H¹_f(K_Γ, L)`, is free of rank
   `rank_O H¹_f(K_Γ, L) + rank_O L − rank_O H⁰(K_Γ, L)`; for a class `𝒬` of potentially crystalline lattices, the
   preimage of `H¹_f(K_Γ, L)^{⊥𝒬}` in it, the module of the crystalline cocycles `c` for which the 2-cochain of (b) is
   a coboundary for every `Y ∈ 𝒬`, every pairing `P` of `Y` and `L` modulo every `p^m` and every `a ∈ Z_f(Y)`, has
   colength `δ_𝒬(L)` in `Z_f(L)`, and `p^e·Z_f(L)` lies in it exactly when `L` has cup exponent `e` for `𝒬`;
4. (d) if the form `ψ` of `P` is `Γ`-equivariant, then `ȳ ∪_P x̄ = 0` for all `y ∈ H¹_f(K_Γ, Y)` and
   `x ∈ H¹_f(K_Γ, L)`; so only pairings whose form is equivariant modulo `p^m` without being equivariant can keep a
   class out of `H¹_f(K_Γ, L)^{⊥𝒬}`.

*Needs:* 3.1; CrystallineRepresentationsAndKisinModules §4.1 (The finite condition: saturation, extensions, reduction
modulo `p^m` and the Bloch–Kato condition), with its (e) and (f), §3.5 (Regularity of `B_max`, bases of fixed periods
and Fontaine's crystalline representations), (e) and (f), and §3.4 (Hodge–Tate jumps under operations and as labelled
Hodge–Tate weights), (j), for `Z_f` against `H¹_f` and for potentially crystalline lattices, which are de Rham;
ProfiniteCohomology §9.6 (The Kummer sequence and isomorphism); ClassFieldTheory §5.1 (Mathematical interface), for
`H²(K, μ_n) ≅ ℤ/n`; ArithmeticGaloisDuality §R02.1.2 (Continuous cochains into inverse limits), §R02.1.3 (Lattices,
rational and torsion coefficients); PadicHodgeRegulators §1.1 (The Bloch–Kato local conditions H¹_e, H¹_f, H¹_g),
§1.6 (Local duality of the Bloch–Kato conditions); PadicHodgeTheory §3.3 (Fontaine's functors and Hodge–Tate descent);
SelmerIwasawaCohomology §4.9 (The Bloch–Kato local condition on `T` and `W`).

### 6.3 Classes of lattices and inertial types

*Origin:* adapted from the Weil–Deligne representation of a potentially crystalline representation and its inertial
type (PadicHodgeTheory §5.3 (Potentially semistable periods and Fontaine's recipe)): here the membership of their
lattices in the classes `𝒞(F, K, U)` of 3.1, and the tame types that tame inertial types give. [ShortProof] states no
such comparison.

*Method:* (a) By CrystallineRepresentationsAndKisinModules §3.5 (d)–(f), `T` is admissible along "near `1`", and
along every filter when `V` is crystalline; by its §3.4 (h), (j) its jumps are its Hodge–Tate weights in the sign of
3.1; and by its §3.5 (h) and §3.7 (g), (h), for `j(s)` inertial the operator `β_s` of 3.1 is `1 ⊗ r_V(j(s))` under
the identification of `B_max ⊗ V` with `B_max` tensor the periods, so that `Q` kills `s` on `T` exactly when
`Q(r_V(j(s))) = 0`. For
crystalline `V`, inertia acts trivially on `D_pst(V)` (PadicHodgeTheory §5.3). (b) With `L`, `L₀`, `O′` and `V′` as in
the statement, inertia acts on `D_st,L(V′)` linearly over `L₀ ⊗_{ℚ_p} Frac(O′)`, so it preserves each coefficient
component, and `D_pst(V′)` is the scalar extension of `D_st,L(V′)` (PadicHodgeTheory §5.3), on which inertia acts
through `D_st,L(V′)`. The Frobenius of `D_st,L(V′)` is bijective, commutes with inertia and with the coefficients, and
permutes the coefficient components transitively; so a polynomial over `O` kills `r_V(s)` on one component exactly
when it kills it on `D_st,L(V′)`, that is on `D_pst(V′)`, that is on `D_pst(V)`. This depends only on `τ`, and it does
not change when `O′` is enlarged. Then (a) applies. (c) `r_V(I)` is finite (PadicHodgeTheory §5.3), and, `τ` being
tame, it is a quotient of the tame inertia group, so cyclic of order prime to `p`; each `r_V(s)` is semisimple, with
roots of unity as eigenvalues. An arithmetic Frobenius element `Φ` acts on the tame inertia group by `u ↦ u^q`,
`q = p^{f_Γ}` (ArithmeticGaloisRepresentations §2.3 (Characters of inertia)), so on a component `r_V(Φ)` conjugates
`r_V(s)` to `r_V(s)^q`, and the multiset `M` of the `d` eigenvalues of `r_V(s)` there is stable under `y ↦ y^q`. Each
`y ∈ M` therefore has `y^{q^i} = y` for some `1 ≤ i ≤ d`, that is `y^{p^{f_Γ·i} − 1} = 1` with `f_Γ·i ≤ f_Γ·d`. A
polynomial over `O` that vanishes at every element of `M` kills `r_V(s)`, so 4.8 (a), with `N = d` and `r = f_Γ·d`,
gives a tame type for `(p, f_Γ·d, f_Γ·d²)`.

Let `(Γ, j)` be as in the introduction of this layer, `p^{f_Γ}` the order of the residue field of `K_Γ`, `I` the
inertia group of `K_Γ`, `O` a coefficient ring, `T` a lattice over `O` of rank `d` with continuous action, and
`V = T[1/p]`. When `V` is potentially crystalline, `r_V` is its Weil–Deligne representation by Fontaine's recipe
(PadicHodgeTheory §5.3), with monodromy `0`; an element `s ∈ I` acts on `D_pst(V)` by `r_V(s)`. Let `L ⊂ ℚ̄_p` be a
finite Galois extension of `K_Γ` over which `V` is crystalline, `L₀` its maximal unramified subfield, `O′ ⊇ O` a
coefficient ring with `L₀ ⊆ Frac(O′)`, and `V′ = V ⊗_{Frac(O)} Frac(O′)`. Then `r_V` is realised on a coefficient
component of `D_st,L(V′)`, a `Frac(O′)`-space of dimension `d` (PadicHodgeTheory §5.3), and its restriction to `I`
there, up to isomorphism, is the *inertial type* `τ` of `V`; its isomorphism class does not depend on `L` or on the
component, and enlarging `O′` extends its scalars. For an inertial type `τ`, `K_τ` is the relation that holds for
`s ∈ Γ` and `Q ∈ O[X]` exactly when `j(s) ∈ I` and `Q(τ(j(s))) = 0`; it depends only on `τ`. Prove:

1. (a) if `V` is potentially crystalline, the jumps of `T` at every `γ` lie in `U(γ)`, and `K` is a relation such that
   `K(s, Q)` with `j(s)` inertial implies `Q(r_V(j(s))) = 0` on `D_pst(V)`, then `T ∈ 𝒞(⊥, K, U)`; if moreover `V` is
   crystalline, `r_V` is trivial on `I` and `T ∈ 𝒞(⊤, K, U)`, in particular `T ∈ 𝒞(⊤, ⊥, U)`;
2. (b) every lattice in a potentially crystalline representation of inertial type `τ` whose jumps lie in `U` belongs
   to `𝒞(⊥, K_τ, U)`;
3. (c) if `τ` is tame (trivial on the wild inertia group), then for every `s` with `j(s)` inertial the property
   `Q ↦ K_τ(s, Q)` of polynomials over `O` is a tame type for `(p, f_Γ·d, f_Γ·d²)` (3.1).

Membership in a class records, of the inertial type, only which polynomials kill each `τ(s)`, and, of the Hodge–Tate
weights, only that the jumps, which are the weights in the sign of 3.1, lie in `U`.

*Needs:* 3.1, 4.8; CrystallineRepresentationsAndKisinModules §3.5 (Regularity of `B_max`, bases of fixed periods and
Fontaine's crystalline representations), (d)–(f) and (h), §3.4 (Hodge–Tate jumps under operations and as labelled
Hodge–Tate weights), (g)–(j), and §3.7 (The linear Frobenius and Fontaine's operators on `D_pst`), (g) and (h), for
admissibility, jumps and the linear Frobenius against Fontaine's theory; PadicHodgeTheory §5.3 (Potentially
semistable periods and Fontaine's recipe); ArithmeticGaloisRepresentations §2.3 (Characters of inertia).

## Downstream consumers

- CongruencesOfTwistedThetaLifts §§1.1 and 1.3 use the Hodge–Tate jumps of 3.1, the Bloch–Kato conditions above `ℓ`
  and the main summand weights of 4.1; its §6.1 uses the defect bound `B_ℓ` (4.1); its §§6.2 and 6.4 use classes of
  local lattices and dual defects (3.1), the defect of the dual of a summand (4.6), the bound by the Tate dual (4.7)
  and the class of a lattice read at a place above `ℓ` (4.8); its §7.3 uses the twisting theorem (5.4). Its §1.1 also
  uses the description of the Bloch–Kato condition by the crystalline relations (6.1 (a)); its §8.4 uses the
  cocycles of the classes of relaxed Bloch–Kato Selmer groups that vanish at an element acting by a scalar, with the
  crystalline relations (6.1 (a), (b)), and the characters for a modulus of the Conventions.

## Scope and ownership

### Owned here

- Selmer data, tied primes and tied Selmer groups, auxiliary primes with a prescribed Frobenius element, Sah's lemma
  and the descent (Layer 1).
- Polynomial twists, Stickelberger systems, the restriction to a line, the estimate at roots of unity and the general
  twisting theorem (Layer 2).
- Tame types, windows and the gap condition; Kummer charts, sides and the walk; the exponent bounds and the bounds
  for dual defects (Layer 3).
- Main summand weights, the crystalline loss and the defect bound, and the local loss above `ℓ` on the data (Layer 4).
- Main summands as Selmer data, the `L`-values of a ramified pair as integral measures and Stickelberger systems, and
  the twisting theorem on the data (Layer 5).
- The presentation of the Selmer groups of Layers 1, 2 and 5 by normalised cocycles and of propagated conditions,
  the Bloch–Kato conditions among them, by linear relations; the cochain form of the local Tate pairing; and the
  comparison of classes of lattices and tame types with inertial types (Layer 6).

### Not owned here

- The data, their sizes, tame characters and twists: OneSidedPrimeSumBoundsAndAdmissibleData.
- Pairs, the chosen places, ramified pairs and their ratios: DivisibilityOfThetaDerivatives §§1.5, 1.6 and
  DeterminantsOfThetaLiftChains §1.1.
- Hecke `L`-values as squared norms of lifts from `U(1)`: NormsOfThetaLiftsAndExchangeIdentities §§2.5, 2.7, 4.2, 6.1.
- Conjugate self-dual representations of a level, main summands, Ribet classes and Ribet cocycles, twisted lattices
  and Selmer lengths with divisible coefficients, and the use of the bounds of this roadmap in Ribet's method:
  CongruencesOfTwistedThetaLifts.
- Lattices over a local Galois group, classes of lattices, pairings, cup-orthogonality, dual defects and cup
  exponents: IdelicReciprocityCountsAndCyclotomicClassGroups §5.1 (1)–(3); 3.1 repeats these definitions.
- The background results cited on the *Needs:* lines: places of `Ω`, Frobenius elements, tame generators, the Artin
  map and the existence theorem, values of classes, the local Euler characteristic, global duality, reciprocity at
  split primes and the formula of Greenberg and Wiles in a relation setting, local duality for the Bloch–Kato
  condition modulo `ℓ^m` and avatars (IdelicReciprocityCountsAndCyclotomicClassGroups); Selmer groups of Selmer
  structures, their torsion against divisible coefficients, normalised cocycles and Hilbert's Theorem 90 for finite
  ideles (GaloisRepresentationsOfUnitaryEigenforms); the period ring `B_max`, the finite part and the Bloch–Kato
  condition of a lattice, extensions with connecting homomorphism in the finite part, the Artin–Schreier sequence over
  the tilt, Kummer charts and Breuil–Kisin modules, and the rank formula (CrystallineRepresentationsAndKisinModules);
  Ribet classes and the universal class (CongruencesOfTwistedThetaLifts); Chebotarev's theorem
  (ArithmeticGaloisRepresentations §5.1, with the density of the places of prime norm from Tau Ceti).
- The comparisons on which Layer 6 rests: crystalline and potentially crystalline lattices, the Bloch–Kato condition,
  Hodge–Tate jumps and the linear Frobenius against Fontaine's theory (CrystallineRepresentationsAndKisinModules
  §§3.1, 3.4, 3.5, 3.7 and 4.1), and Selmer groups of classes against the modules of cocycles of `[ShortProof]`
  (GaloisRepresentationsOfUnitaryEigenforms §10.7); and the standard objects themselves: Bloch–Kato conditions,
  saturated, unramified and propagated conditions and Selmer groups (SelmerIwasawaCohomology), finite and singular
  parts (EulerSystemsAndKolyvaginSystems §1.2), their local duality (PadicHodgeRegulators), Fontaine's Weil–Deligne
  representation (PadicHodgeTheory), inflation–restriction, the Kummer sequence and the Brauer group
  (ProfiniteCohomology, ClassFieldTheory), continuous cohomology with lattice and limit coefficients, finiteness with
  restricted ramification and the formula of Greenberg and Wiles (ArithmeticGaloisDuality) and the tame inertia group
  (ArithmeticGaloisRepresentations).
- The results named `ShortGRH background` on the *Needs:* lines: lengths of kernels by maximal minors, Gauss
  valuations (apart from their definition and their additivity on products, which are Mathlib's, see the
  Conventions), and Teichmüller lifts in the Witt vectors of a finite field with the rank of those Witt vectors. Each
  entry names the form used and where `[ShortProof]` proves it.
- Twist selection and the local bounds in the forms of SelmerLengthBoundsAndLocalLifting, which owns them for the route
  of RiemannHypothesisForDirichletLFunctions. That roadmap states results with the same purpose as four sections here,
  in other forms; none of them is cited as a supplier, and the sections here are not restatements of them.
  - Its §3.25b (one specialisation for finitely many polynomials) and 2.6 here. There the polynomials have a
    coefficient of valuation at most `v₀` on a monomial of bounded degree (or are of a second kind), the roots of unity
    are powers of one primitive root, and the bound `v₀ + ε` holds for every power prime to `p`. In 2.6 (b) no
    coefficient or degree is prescribed: each polynomial comes with a point of radius `ρ`, and the loss `ε` is against
    its value there; the powers `j ≤ m` enter in 2.7 by composing with `X ↦ (1 + X)^j − 1`.
  - Its §3.26 (twist selection) and 2.7, 5.4 here. There the data are lattices with balanced saturated local conditions
    under the hypotheses of its §3.22, the bound is `ν_s + ε′` with `ν_s` the valuation of the order of
    `H⁰(F, ℚ_p/ℤ_p(t_sr_s))`, it holds for every power prime to `p`, and the side conditions are polynomial conditions
    of the two kinds of its §3.25b. Here the data are Selmer data (1.1), with saturated conditions above `ℓ` under a
    one-sided rank condition and ties at the auxiliary primes, the bound is
    `β_T + ε` with `β_T` the global term plus the places term, the side conditions are Stickelberger systems (2.3), and
    the powers are `1 ≤ j ≤ m`.
  - Its §4.10b (defect and colength under local duality) and 4.7 here. There, for a de Rham representation of the
    Galois group of a finite extension of `ℚ_p`, the length of the annihilator of a submodule `I ⊆ H¹_f` of the dual
    modulo the finite classes equals the colength of `I`. In 4.7 the image of the Ribet classes in `H¹/H¹_f` is
    bounded by the dual defect `δ_𝒞(L^∨(1))`, which is defined by cup products with the Bloch–Kato classes of every
    lattice of a class, under pairings that are equivariant only modulo `ℓ^m` (3.1).
  - Its §4.10f (lifting with loss for lattices of tame type over `ℚ_p`) and 3.7 here. There a surjection `T₁ ↠ T₂` of
    lattices of tame inertial type has `p^k·H¹_f(T₂) ⊆ f(H¹_f(T₁))` with `k = 40(N·r′ + η(N + r′))`, for weights in
    `[−η, η′]` and `40(η′N² + N³) < p`. In 3.7 the exponent `3r²(N + 1)² + 150(η + W + 1)` is a cup exponent, for two
    lattices whose jumps fit opposite windows `(η, ∓ε, b, W)`, with the tame type given by polynomials that kill
    inertia on the periods, for `p > b + 6(W + η) + r²(N + 1)² + 2`.

## Exact supplier contracts

### From CongruencesOfTwistedThetaLifts

§1.1 (the local conditions at a place: finite type, jumps, killing polynomials; bad places); §1.2 (conjugate
self-dual representations of a level); §1.3 (main summands); §1.5 (Selmer lengths with divisible coefficients, twisted
lattices, the twist allowance `e′_ℓ`); §3.1 (2) (Ribet classes); §4.1 (auxiliary twists); §8.5 (a), (b) (Ribet
cocycles; the Ribet classes as the classes of the Ribet cocycles and as push-forwards of the universal class).

### From OneSidedPrimeSumBoundsAndAdmissibleData

§2.1, §2.2 (the parameters, the field, its infinite places and CM type); §3.1 (sparse sets of places); §3.2, §3.3 (the
data and their sizes); §3.4 (tame characters, twists and `m`-fold twists).

### From other roadmaps

DivisibilityOfThetaDerivatives §1.5 (the chosen places), §1.6 (pairs); DeterminantsOfThetaLiftChains §1.1 (ramified
pairs and ratios); NormsOfThetaLiftsAndExchangeIdentities §§2.5, 2.7, 4.2, 6.1 (`L`-values as squared norms and
integral measures, the size of the determinant period); ThetaLiftChainsAndTheSeesawIdentity §2.10 (the order `n_GL`);
IdelicReciprocityCountsAndCyclotomicClassGroups §§1.1, 1.4, 2.1, 2.2 (places of `Ω`, Frobenius elements, tame
generators, the Artin map), §1.3 (decomposition groups as absolute Galois groups of completions), §2.3 (the existence
theorem), §3.1 (1) (values of classes), §3.2 (b) (the local Euler characteristic at a place not above `ℓ`), §4.1
(tame generators of order `m`), §4.5 (global duality, reciprocity at split primes and the formula of Greenberg and
Wiles), §5.1 (1)–(3) (lattices, classes, pairings, cup-orthogonality, the dual defect and the cup exponent, repeated
in 3.1), §5.1 (a) (closure of a class of lattices), §5.2 (local duality for the Bloch–Kato condition modulo `ℓ^m`),
§7.4 (characters coming from `U(1)`), §9.1 (the `ℓ`-adic avatar); GaloisRepresentationsOfUnitaryEigenforms §5.3
(Hilbert's Theorem 90 for finite ideles), §9.2 (Selmer groups of Selmer structures, characters coming from `U(1)`),
§9.3 (torsion and divisible coefficients), §10.7 (cocycles of Selmer classes and the modules of cocycles of the
formal proof); CrystallineRepresentationsAndKisinModules §1.3 (the period rings), §§2.3, 2.4 (the ring `S_B` as a
commutant, Kummer charts, the Witt vectors of a finite field in `ℚ̄_ℓ`), §§3.1, 3.4, 3.5, 3.7 (admissibility, the finite
part, jumps, crystalline representations and the linear Frobenius, with their identifications with Fontaine's theory),
§3.6 (admissibility of twisted duals), §4.1 (the Bloch–Kato condition of a lattice: extensions, reduction modulo `a`,
the `B_max` criterion, the cocycles of its classes and the finite generation of `H¹`), §4.2 (the rank of the Bloch–Kato
group), §4.3 (the Artin–Schreier sequence over the tilt), §§5.6, 5.7, 5.8, 5.9 (Breuil–Kisin modules);
ArithmeticGaloisRepresentations §5.1 (Chebotarev's density theorem), §2.3 (characters of inertia: arithmetic Frobenius
acts on the tame inertia group by `u ↦ u^q`); SelmerIwasawaCohomology §2.1 (Selmer data), §2.3 (change of local
conditions), §2.5 (propagating local conditions), §2.6 (saturation), §2.9 (Galois Selmer groups), §2.15 (finite against
unramified classes), §4.9 (the Bloch–Kato local condition on `T` and `W`); EulerSystemsAndKolyvaginSystems §1.2 (finite
and singular parts at an unramified prime); PadicHodgeRegulators §1.1 (the Bloch–Kato local conditions), §1.6 (their
local duality); PadicHodgeTheory §5.3 (potentially semistable periods and Fontaine's recipe); ProfiniteCohomology
§9.6 (the Kummer sequence and the injectivity of `H²(K, μ_n)` in the Brauer group); ClassFieldTheory §5.1 (the Brauer
group and `H²(K, μ_n) ≅ ℤ/n`); ArithmeticGaloisDuality §R02.1.2 (Tate's inverse-limit theorem), §R02.1.3 (lattice,
rational and torsion coefficients), §R02.4.2 (unramified classes are exact annihilators), §R02.4.4 (finiteness with
restricted ramification), §R02.5.1 (the formula of Greenberg and Wiles); ProfiniteCohomology §2.1 (continuous
cohomology; cocycle counts from class counts), §5.4 (inflation–restriction).

## References

- `[ShortProof]`: the folder `grh` of <https://github.com/lsernau/grh-lean> at commit
  `72fead102f663d5c7a407964a13dc0cf9d977207`; this roadmap covers `src/New/Congruences/Selmer`,
  `src/New/Congruences/Lifting` and `src/New/Congruences/LocalLoss`.
- M. Bertolini, H. Darmon (1994): Lemma 2.21, Definition 2.22 and Lemma 2.23, cited in 1.5.
- M. Bertolini, H. Darmon, *Heegner points on Mumford–Tate curves*, Invent. Math. 126 (1996).
- S. Bloch, K. Kato, *L-functions and Tamagawa numbers of motives*, in The Grothendieck Festschrift I (1990).
- A. Caraiani, M. Emerton, T. Gee, D. Savitt (2022): §3.1, extensions of Breuil–Kisin modules with tame descent data,
  cited in 3.7.
- M. Chida, M.-L. Hsieh, *Special values of anticyclotomic L-functions for modular forms*, J. reine angew. Math. 741
  (2018).
- G. Gras, A. Munnier, *Extensions cycliques `T`-totalement ramifiées*, Publ. Math. Besançon (1998).
- N. Katz, *p-adic L-functions for CM fields*, Invent. Math. 49 (1978).
- B. Mazur, K. Rubin (2005), cited in 2.1.
- J. Nekovář, *Selmer complexes*, Astérisque 310 (2006).
