# Roadmap: norms of theta lifts and exchange identities for one lift

**Summary.** The roadmaps of the family `ShortGRH` prove the Riemann hypothesis for Dirichlet L-functions by one
route ([index of the family](../README.md)). Its lower bound, Theorem C of
[DeterminantsOfThetaLiftChains](../DeterminantsOfThetaLiftChains/README.md), bounds from below the covolume plus twice
the index of the lattice of target forms, through the height of the ratio `Z(1)/Z(ξ_ι)` of the Gram determinants of the
chain of `m` theta lifts at the trivial twist and at a twist `ξ_ι` chosen for each prime. That determinant factors into
the Gram determinants `Z_j` of the single lifts `Θ_{j,ϑ} : 𝒢(W_j) → 𝒜(V_j)`, from the good forms on a hermitian space
`W_j`
of rank `r` to the algebraic forms on a definite space `V_j` of rank `r + t`. This roadmap treats one such lift. Its
headline theorem is the cost of one lift: along a regular family of twists `θ`, the family `ι ↦ Z_j(1)/Z_j(θ_ι)` has
height at most `d·k·(log b·β_tot − h_dir)`, where `d` is the dimension of the target, `β_tot` the budget for
denominators and `h_dir = Σ_σ (s_∞(κ(σ)) − s_fin(κ(σ), σ))` the cost of one direction; `Z_j(ϑ)` is the Gram
determinant of lift `j` twisted by `ϑ^j` (DeterminantsOfThetaLiftChains, Conventions). Summed over the `m` lifts this
gives back the main amount `h_main = m·k·h_dir`; it is the only place where `h_dir` enters Theorem C.

The proof compares the twisted lift with the untwisted one through an operator on `𝒜(V_j)`. Three applications of the
exchange identity of DeterminantsOfThetaLiftChains (an identity particular to the route, not the first term identity
of the regularised Siegel–Weil formula) turn the twist of a theta series on `U(W_j)` into a number `c′_ϑ`,
whose squared modulus is a constant divided by a product `Γ_j(ϑ)` of Hecke L-values (Layer 4). Gluing the forms that
carry that series to arbitrary forms on a complementary block `V°` gives a map `glue_ϑ` into `𝒜(V_j)` with
`c′_ϑ·glue_ϑ^*·Θ_{j,ϑ} = Θ°` (in standard terms the seesaw identity for `U(V″) × U(V°) ⊂ U(V_j)`, written with class
sums, composed with the third exchange), a twist-free map that is injective because products of theta series span
(Layers 3, 4, 7).
The
glued forms are integral away from the twist, short at the trivial twist, and orthogonal to the false lifts, the forms
that look like lifts at one Hecke operator and are orthogonal to the lifts (Layers 1, 5). The projection to the lifts
of a form orthogonal to the false lifts has a denominator at each prime, which the congruences of
[CongruencesOfTwistedThetaLifts](../CongruencesOfTwistedThetaLifts/README.md) bound. A bound for the congruence module
of the space of lifts in the forms integral at that prime gives a bound for this denominator, and the integrality part
of the denominator is a bound for the part of that congruence module that comes from forms orthogonal to the false
lifts (Layer 8). So the Gram determinant
`vol(Θ_{j,ϑ}|𝒢(W_j))` times a determinant of controlled size and denominator is a constant times `Γ_j(ϑ)^d`. The height of `Γ_j` comes from rank-one lifts: a
critical
value `L(z, μ⁻¹)` of a Hecke character is, up to an explicit nonzero factor, the squared norm of the theta lift of `μ`
from `U(1)` to a definite `U(2z)`, a rank-one case of the Rallis inner product formula
(Layer 2), and a test form whose pairing with that lift has exactly the divisibility forced on derivatives of theta
functions (the sharpness theorem of
[DivisibilityOfThetaDerivatives](../DivisibilityOfThetaDerivatives/README.md)) bounds the valuation of the twisted
value from above (Layer 6).

The roadmap covers the folder `New/OneLift` of `[ShortProof]` (24 files). It builds on
[ThetaLiftChainsAndTheSeesawIdentity](../ThetaLiftChainsAndTheSeesawIdentity/README.md) for descent pairs, theta
kernels between definite spaces and their integrality; on DeterminantsOfThetaLiftChains for critical pairs, regular
families of twists, the lift of a descent pair and the exchange identity; and on
[OneSidedPrimeSumBoundsAndAdmissibleData](../OneSidedPrimeSumBoundsAndAdmissibleData/README.md) for the data and
heights. It feeds DeterminantsOfThetaLiftChains (the cost of one lift, false lifts, test forms),
CongruencesOfTwistedThetaLifts (false lifts, the denominator predicate, the lifts from `U(1)` of the main pairs) and
[SelmerBoundsForAnticyclotomicTwists](../SelmerBoundsForAnticyclotomicTwists/README.md) (L-values as integral
measures).

Layer 1 defines point forms, false lifts and the denominator of a projection. Layer 2 treats the lift of a character
from `U(1)` and its squared norm. Layer 3 sets up gluing and the first factors. Layer 4 proves the three exchanges and
that products span. Layer 5 proves that periods of false lifts vanish. Layer 6 bounds the heights of ratios of Hecke
values. Layer 7 builds the comparison operator and proves the cost of one lift. Layer 8 compares these objects with
the standard theory, which is the reference: the denominator of a projection with the congruence module, and the
algebraic part with the partial Hecke L-value and with the algebraic part formed with CM periods; the sections that
other roadmaps use state these readings in paragraphs headed *In standard terms*. Layers 1 to 7 use the standard
object where a supplier states it in the generality needed (the Hecke polynomials of 1.2, the model function of 4.5,
the group rings of 6.1), and the objects of the route elsewhere; 8.1 takes the congruence module of PadicFamilies
§1.7.

## Conventions and notation

**Roadmaps and sources.** A roadmap name of the family `ShortGRH` refers to that roadmap; every other roadmap name
refers to the roadmap of that name in the family `RiemannHypothesisForDirichletLFunctions` when that family has one,
and otherwise to the general roadmap of the library of that name (`PadicFamilies`,
`AutomorphicPadicLFunctionsPartII`, `MetaplecticAutomorphicForms`), unless an area is named.
Citations are by section number, `Name §k.n`; bare numbers are sections of this roadmap. `ShortGRH background (…)` names
a result that the family uses and that no roadmap section states; it is given in the form used, with the file and
declaration of `[ShortProof]` that proves it. `[ShortProof]` is the formal proof that the family follows; the pointer
line of a section names the file under its directory `src/` and the declarations that prove the statement. The labels
`*Origin:*`, `*Method of the formal proof:*` and `*Needs:*` are those of the [index of the family](../README.md).

**The data.** `D` denotes admissible data (OneSidedPrimeSumBoundsAndAdmissibleData §3.2), with the letters of
DeterminantsOfThetaLiftChains: the CM field `E`, `K = ℚ(√−d)`, the set `Φ_E` of its `f` infinite places `τ`; the chosen
places `𝒞`, the finite places of `E` dividing `π_M`, with `π_M π̄_M = M = p₀p₁`, their residue fields `k_w`; the ranks
`m`,
`r`, `k = r + 1 − m`, `t = 5r`; the gap `Δ` and the weights `κ(τ)`, `κ_j(τ)`; the scales `x`, `x₁`, `b` and `a = x·b`;
`s_∞(i) = log i! + i·log(M/Ω)`, `h_dir`, `h_main = m·k·h_dir`, the error unit `f·a·(log b)³` and
`β_tot = f·a·(log b)³/(m·k)` (OneSidedPrimeSumBoundsAndAdmissibleData §4.1). Inequalities between these numbers that
follow from the inequalities of the data (OneSidedPrimeSumBoundsAndAdmissibleData §3.3) are used without comment.
Sections that do not mention `D` hold for every CM field `E` with Weil data
(DivisibilityOfThetaDerivatives §1.4): a CM type, the splitting character `υ` with restriction `υ₁` to the norm-one
ideles, a skew element `j`, a self-dual finite idele and the additive character `ψ`; such a field contains a primitive
root of unity of order `5040`, so `E/E⁺` is unramified at the finite places.

**Characters, L-values, pairs, twists.** As in DeterminantsOfThetaLiftChains (Conventions and §1.1 to §1.3): `[U(1)]`,
characters of `[U(1)]` with a weight and a tame part, the partial L-function `L^S(z, ν)` of the base change
`ν̃(x) = ν(x/x̄)` without the factors at `S` and its conjugates,
`L_*(S, ν, e) = (∏_{v∈S} q_v)^{e²}·∏_{z=1}^{e} |L^S(z, ν)|²`, a modulus `𝔪`, a character tame for `(𝔪, χ)`, matched
functions, critical, ramified and main pairs `p = (ν, z)`, `ratio(p, ϑ, s)`, tame characters `ϑ` with their places
`Q(ϑ)`
and `Nm Q(ϑ)`, twists and `m`-fold twists, the characters `μ_j⁰`, `χ_M`, `ω`, regular families of twists. The Frobenius
value of a character `α` at a finite place `v`, in rank `N`, is `α̃′(ϖ_v)·q_v^{N/2}`, where `α̃′` is the Hecke character
that a space of rank `N` carrying `α` has as splitting character.

**Spaces, forms, lifts.** As in ThetaLiftChainsAndTheSeesawIdentity and DeterminantsOfThetaLiftChains: hermitian spaces
over `E` with signs, the standard definite space `I_n` (also `E^n`), adelic unitary groups `U(S)(𝔸)`, `[U(S)]` with its
invariant measure, the Weil representation of a pair and its Fock model, the theta kernel `θ^{S,T}_{α,β}[Ψ, P]` of a
pair with characters `(α, β)`, a datum `Ψ` modulo a modulus at its primes, the vacuum elsewhere, and the Fock vector of
a polynomial `P` at the infinite places; class sums `Σ_h f(h)/#Aut(h)` over the classes of a definite group at a
level; algebraic forms with their class-sum inner product; `W_j`, `V_j`, `𝒢(W_j)`, `e₀`, `G₀ = ∏_{w∈𝒞} GL_r(k_w)`,
`Θ_{j,ϑ}`, `Z_j(ϑ)`, `𝒯` and `d = dim 𝒯`. For a descent pair `O` (ThetaLiftChainsAndTheSeesawIdentity §2.16) this
roadmap
writes `𝒜(O)` for the forms on `V = I_n` of the pair, `𝒞_O` and `Q_O` for its chosen and twist places,
`G_O = ∏_{w∈𝒞_O} GL_r(k_w)`, `K_O` and `χ_O` for its level and character, `ρ_O` for its weight representation with invariant hermitian
form `⟨·,·⟩_ρ`, `k⁺`, `k⁻` (also `μ⁺`, `μ⁻`) for its two diagrams, `ν_W`, `ν_V` for the characters of its spaces, and
`t = n − r` for the difference of ranks. `λ₁(S g)` is the first minimum, cut at `1`, of the lattice of `S` moved by the
adelic point `g`.

**Class sums and Petersson products.** The class-sum inner product of algebraic forms is the Petersson product up to a
positive constant of the level and the weight: if a level `J` of `U(I_n)` acts on two forms of weight `ρ` by the same
unitary character of finite order, the class sum at `J` of `⟨φ(h), φ′(h)⟩_ρ` is `[K° : J]·dim ρ` times the Petersson
product of the automorphic forms attached to them, `K°` the stabiliser of the standard lattice
(AdelicUnitaryGroupsAndAlgebraicModularForms §6.4 (c); this is the comparison that 2.2 uses). Algebraic forms and
class sums are compared with the standard theory in AdelicUnitaryGroupsAndAlgebraicModularForms §5.1 (the
Petersson product as the inner product of `L²` for the quotient measure), §8.5 (c) with the paragraph *In standard
terms* of its §6.4 (the algebraic forms on the standard definite space as automorphic forms), and §8.6 (a), (b)
(algebraic forms and their gauge as algebraic modular forms with `p`-adic coefficients and the forms with values in a
lattice).

**Integrality, sizes, heights.** `ι` runs over the pairs of a prime `ℓ` and an isomorphism `ι : ℂ ≃ ℚ̄_ℓ`, read as a
place of `ℂ` through `ℚ̄_ℓ ⊂ ℂ_ℓ`. A vector of a weight representation is integral at an embedding `ℂ → ℂ_l` at a point
`h` if its `l`-adic gauge there is at most `1` (ThetaLiftChainsAndTheSeesawIdentity §1.5); a form is integral if all its
values are. `‖φ‖²_σ` is the squared norm of the `σ`-conjugate of a form, `σ` an automorphism of `ℂ`. Heights of families
indexed by the `ι` are those of OneSidedPrimeSumBoundsAndAdmissibleData §1.2.

### Table of symbols

| Symbol | Meaning | Defined |
|---|---|---|
| `D, E, K, Φ_E, f, 𝒞, M, π_M, m, r, k, t, x, x₁, b, a` | the data | OneSidedPrimeSumBoundsAndAdmissibleData §3.2 |
| `s_∞, h_dir, h_main, β_tot` | size of a derivative, cost of a direction, main amount, denominator budget | OneSidedPrimeSumBoundsAndAdmissibleData §4.1; Conventions |
| `O, 𝒜(O), 𝒞_O, Q_O, G_O, ρ_O, ν_W, ν_V` | a descent pair and its attributes | ThetaLiftChainsAndTheSeesawIdentity §2.16; Conventions |
| `δ_h(v)`, point form | class form, form supported on one class with prescribed finite datum | 1.1 |
| `⟨·,·⟩_σ, H_w(X), X_*(w)` | conjugated pairing, Hecke polynomial operator, test value | 1.2, 1.3 |
| false lifts, test forms, `e_1` | forms satisfying the conditions of a lift; integral forms orthogonal to them; idempotent of the label `X − 1` | 1.3 |
| denominator at most `β` at `ι` | bound for the denominators of a projection, compared with the congruence module in 8.1 | 1.4 |
| `X, O_X, K_X(g), φ_X, J_X` | lift data from `U(1)`, their descent pair, kernel form, lift, level | 2.1 |
| `φ_{p,ϑ}, n_ν, L^alg(p, ϑ), n_L` | lift of a pair, its denominator, algebraic part (a normalised squared norm, 8.2), `n_GL·n_ν²` | 2.5 |
| `P(𝔪)` | period of the determinant kernel | 2.7 |
| `ϖ, R₂, Γ, γ, e_den` | generator of the chosen places, `O_E/ϖ²`, congruence group, glued lattice, denominator exponent | 3.2, 3.3 |
| `S, W♭, V″, V°, W^add, φ°, 𝖺_c, Λ_i, 𝖥_i` | spaces of the exchanges, carrier, its coefficients, choices, twist-free functions | 3.4, 3.5 |
| `χ′, ν″, ν♭` | characters of the exchanges | 3.4 |
| `ζ, Ψ^add, Υ_{ϑ,i}, c″, φ″_{ϑ,i}` | polynomial map, added datum, series, scale, first factor | 3.5, 3.6 |
| `z_±, z_*, p_±, p_*, Γ_j(ϑ)` | points and pairs of the exchanges, product of Hecke values | 4.1 |
| `Ξ^ex_{ϑ,i}, Ξ_{ϑ,i}, c′_ϑ` | left side of the third exchange, theta series of the first factor (`Ξ_{ϑ,i} = c″·Ξ^ex_{ϑ,i}`), twist factor | 4.3, 7.1 |
| `n_*, m_u`, peak | `2f·t³`, basic holomorphic function (the model function `m^hol_u`), point of modulus above half the supremum | 4.5 |
| `S_O`, hyperplane sums | level places and conjugates; products of character sums over `1 + vλ` | 5.1 |
| `Cl_Q, R_Q`, integral measure | class group of `U(1)` at the tame level `Q`, numbers integral away from `Nm Q`, function of tame characters given by an element of `R_Q[Cl_Q]` | 6.1 |
| `T_z, h_X` | twisted central translation, class number of `U(1)` at the level | 6.3 |
| `𝒜^⊕, glue_ϑ, Θ°, hk` | tuples of forms on `V°`, gluing map, period map, hook number of `μ⁻` | 7.1, 7.2, 7.3 |
| `U_ϑ, pr U_ϑ` | comparison operator and its compression to the lifts | 7.4, 7.5 |
| `𝔬_ι, 𝒜(O)_ι, len_ι, 𝒴_ι(Z, e)` | valuation ring of `ι`, forms integral at `ι`, normalised length, integral forms orthogonal to the false lifts | 8.1 |
| `ℋ_Z, aug_Z, Cong_ι(Z), Den_ι(Z, e), n_O` | algebra and augmentation attached to `Z`, congruence module of `Z` (PadicFamilies §1.7), its part from the forms of `𝒴_ι(Z, e)`, common multiple of the stabiliser orders | 8.1 |
| `A_p` | the constant of 2.5 (b) for the pair `p` | 8.2 |
| `χ_p, P_p` | the Hecke character `ν̃⁻¹·N^{−z}` of `E` and its Katz–Shimura period | 8.2 |

## Layer 1: Tested forms, Hecke adjoints, false lifts and denominators

The forms on the definite space `V` of a descent pair are tested against forms supported on one class, whose inner
products and descents are explicit. The Hecke polynomial at a split place has an explicit adjoint for the conjugated
pairings. A false lift is a form that satisfies the conditions that hold for a lift and is orthogonal to the lifts; on
forms orthogonal to the false lifts the projection to the lifts does not increase any conjugate norm. The denominator
of that projection at a prime is the quantity that the congruences of the lower bound control.

### 1.1 Point forms: inner products and descent

*Origin:* adapted from Gross (1999), algebraic modular forms as functions on a finite set of classes: here the forms
supported on one class of a descent pair, with the finite datum of their descent.

*Method of the formal proof:* the inner product with a form supported on one class is a single term of the class sum.
For the descent, the class sum of the conjugate kernel against a form supported on the class of `h` is the kernel at
`h` with its finite datum averaged over the level; translating the point by an integral element `A` replaces the block
datum `Ψ(T)` by `Ψ(A⁻¹T)`, and the block datum of the pair is supported on the inclusion matrix at the chosen places.

Let `O` be a descent pair over `E` (ThetaLiftChainsAndTheSeesawIdentity §2.16), with space `W` of rank `r`, definite
space `V = I_n`, chosen places `𝒞_O`, twist places `Q_O`, embedding `incl : r ↪ n`, tame part `(ψ_w)` and weight
representation `ρ_O` of `GL_n` over `ℂ` with its invariant hermitian form `⟨·,·⟩_ρ`. Write `𝒜(O)` for the forms on `V`
of the pair, with the class-sum inner product, and `U(V)(𝔸_f)` for the finite adelic points.

(a) For `h ∈ U(V)(𝔸_f)` and a vector `v` of `ρ_O`, the class form `δ_h(v) ∈ 𝒜(O)` is
`y ↦ Σ_γ χ_O(h⁻¹γy)·ρ_O(γ)⁻¹v`, the sum over the rational points `γ` of `U(V)` with `h⁻¹γy ∈ K_O`; `v ↦ δ_h(v)` is
linear. Prove: `⟨δ_h(v), φ⟩ = ⟨v, φ(h)⟩_ρ` for every `φ ∈ 𝒜(O)`. So `δ_h(v)` is the reproducing kernel, for the
class-sum inner product, of the evaluation `φ ↦ ⟨v, φ(h)⟩_ρ` at `h`; it is supported on the class of `h`.

(b) Prove: the normalised descent of `δ_h(v)` at a point `g` of `U(W)(𝔸)` is the complex conjugate of the theta kernel
of `(W, V)` with the characters of the pair at `(g, h)`, formed with the Fock polynomial of `v̄` at the infinite places
and, at the level places, with the block datum of the pair read on matrices modulo
`(∏_{w ∈ 𝒞_O} w)²·∏_{w ∈ Q_O} w` through their reductions at the level places.

(c) Let `Y = (Y_w)_{w ∈ 𝒞_O}` be `n × r` matrices of full column rank over the residue fields `k_w`, and `e : r ↪ n` a
choice of `r` rows. Prove: there is an element `A` of the standard maximal compact subgroup of `U(V)(𝔸_f)`, with
component `1` off the level places and their conjugates, whose reduction at each chosen place `w` has the columns `Y_w`
at the indices of `incl`, and whose reduction at each twist place has the unit vectors of `incl` in the rows `e`. The
point form of `(h, Y, e)` is `v ↦ δ_{hA}(v)` for one such `A`.

(d) Prove: `⟨δ_{hA}(v), φ⟩ = ⟨v, φ(hA)⟩_ρ`, and the normalised descent of the point form at `g` is the conjugate of the
theta kernel at `(g, h)` as in (b), with the block datum replaced by the point datum
`X ↦ ∏_{w ∈ Q_O} ψ_w(det X_{w,e})` if `X_w = Y_w` at every chosen place, and `0` otherwise, where `X_{w,e}` is the
square
matrix of the rows `e` of `X_w`.

*Needs:* ThetaLiftChainsAndTheSeesawIdentity §2.16, §2.17, §1.6.

[ShortProof], `New/OneLift/TestedForms.lean` (`New.Rows.classForm`, `New.Rows.inner_classForm`,
`New.Rows.normalizedDescent_classForm`, `New.Rows.IsPointLift`, `New.Rows.pointLift`, `New.Rows.isPointLift_pointLift`,
`New.Rows.pointForm`, `New.Rows.inner_pointForm`, `New.Rows.pointFormDatum`, `New.Rows.normalizedDescent_pointForm`)

### 1.2 The adjoint of the Hecke polynomial for the conjugated pairings

*Origin:* adapted from the theory of Hecke operators on algebraic modular forms (Gross (1999): the adjoint of the
operator of a double coset is the operator of the inverse double coset; in the library,
DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a, Hecke adjoints): here for the Hecke polynomial at a split
place and for the pairing conjugated by an automorphism of `ℂ`.

*Method of the formal proof:* the adjoint of `T_{w,i}` for the class-sum pairing is `T_{w̄,i}`, because the inverse of
the double coset of `diag(ϖ, …, ϖ, 1, …, 1)` at `w` is that double coset at `w̄`; the Hecke operators have rational
structure constants and so commute with conjugation by `σ`, which moves the coefficient `X` to `σ⁻¹(conj(σX))`.
Commutation is that of the spherical Hecke algebras, and the idempotent is self-adjoint because the action of the
finite group is unitary for every conjugated pairing.

Let `O` be a descent pair. For an automorphism `σ` of `ℂ` and `φ, φ′ ∈ 𝒜(O)`, `⟨φ, φ′⟩_σ = σ⁻¹⟨φ^σ, φ′^σ⟩`, where `φ^σ`
is the form with values `σ(φ(g))` in the integral coordinates of `ρ_O`, and `‖φ‖²_σ = ⟨φ^σ, φ^σ⟩`. A split place `w ≠
w̄`
is off the level if neither `w` nor `w̄` is a level place of `O` or the conjugate of one. For such `w`, of norm `q`, and
`X ∈ ℂ`, `H_w(X)` is the Hecke polynomial `P_w(X) = Σ_{i=0}^{n} (−X)^i q^{i(i−1)/2} T_{w,i}` of
WeilRepresentationsOnBanachSpacesOfData §9.2 acting on `𝒜(O)`, with `T_{w,i}` the Hecke operator of
`diag(ϖ_w 1_i, 1_{n−i})`. The group `G_O = ∏_{w ∈ 𝒞_O} GL_r(k_w)` acts on `𝒜(O)`, and so does its group algebra.

Prove, for split places `w`, `u` off the level, `X, Y ∈ ℂ` and `φ, φ′ ∈ 𝒜(O)`:

(a) `⟨H_w(X)φ, φ′⟩_σ = ⟨φ, H_{w̄}(X′)φ′⟩_σ` with `X′ = σ⁻¹(conj(σ(X)))`;

(b) `H_w(X)H_u(Y) = H_u(Y)H_w(X)` (the places `w`, `u` may be equal or conjugate);

(c) a central idempotent `e` of `ℂ[G_O]` satisfies `⟨eφ, φ′⟩_σ = ⟨φ, eφ′⟩_σ`, and an operator on `𝒜(O)` that commutes
with the action of `G_O` preserves the image of every element of `ℂ[G_O]`;

(d) for `g ∈ G_O` the number `∏_{w ∈ 𝒞_O} ψ_w(det g_w)` is a root of unity.

*Needs:* ThetaLiftChainsAndTheSeesawIdentity §2.16; OneSidedPrimeSumBoundsAndAdmissibleData §1.3;
WeilRepresentationsOnBanachSpacesOfData §9.2 (a), (c) (the Hecke polynomial `P_w(X)` at a split place; for a pairing
`B` invariant under the finite adelic group and semilinear for a ring homomorphism `ς` of `ℂ` in the first variable,
`B(P_w(X)y, z) = B(y, P_{w̄}(ςX)z)` for `y`, `z` spherical at `w`; and the Hecke operators at two split places, equal,
conjugate or neither, commute on a vector spherical at both); ShortGRH
background (the conjugated pairings of the algebraic forms of a level: for an automorphism `σ` of `ℂ`, `⟨φ, φ′⟩_σ` is
`σ⁻¹` of the class sum at the level of the Gram form of `σ∘φ` and `σ∘φ′`, linear in `φ′`, semilinear for
`σ⁻¹∘conj∘σ` in `φ`, Hermitian for that conjugation and definite, and `‖φ‖²_σ` is the class sum of the squared Gram
norms of `σ∘φ`; [ShortProof]
`Lib/Adelic/AutomorphicForms/PAdicGauge.lean` (`New.LevelPlaces.LevelForm.innerAt`,
`New.LevelPlaces.LevelForm.innerAt_eq_stdClassSum`, `New.LevelPlaces.LevelForm.conj_innerAt`,
`New.LevelPlaces.LevelForm.eq_zero_of_innerAt_self`, `New.LevelPlaces.LevelForm.normSqAt`)).

[ShortProof], `New/OneLift/TestedForms.lean` (`New.LevelPlaces.LevelForm.innerAt_heckePolyOnForms`,
`New.DescentPair.heckePolyOnForms_comm`, `New.DescentPair.groupAlgAction`, `New.DescentPair.innerAt_groupAlgAction`,
`New.DescentPair.range_groupAlgAction_mem_invtSubmodule`, `New.DescentPair.isOfFinOrder_prod_tamePart_det`)

### 1.3 False lifts, forms orthogonal to the false lifts, and test forms

*Origin:* definitions and conventions.

*Method of the formal proof:* definitions.

Let `O` be a descent pair, `t = n − r` its difference of ranks, and `ν_W` the character that `W` carries
(ThetaLiftChainsAndTheSeesawIdentity §2.16). For a split place `w` off the level, of norm `q`, the test value is
`X_*(w) = (ν_W(w)·q^{t−1})⁻¹`, where `ν_W(w)` is the Frobenius value at `w` of `ν_W` in rank `r`; it is the root of the
factor `1 − q^{t−1}ν_W(w)T` of the Hecke polynomial of a lift. Let `e` be an element of `ℂ[G_O]` and `Z ⊂ 𝒜(O)` a
subspace.

(a) The false lifts at `w`, for `e` and `Z`, are the forms of `Z` that lie in the image of `e` and are killed by
`H_w(X_*(w))`: the subspace `e𝒜(O) ∩ ker H_w(X_*(w)) ∩ Z`.

(b) A form `y ∈ 𝒜(O)` is orthogonal to the false lifts, for `e` and `Z`, if for every split place `w` off the level it
is orthogonal, for the inner product of `𝒜(O)`, to the false lifts at `w` for `e` and `Z`.

(c) Let `ℓ` be a prime and let `W` have rank `r = 1`. A test form at `ℓ` is a form `Ξ ∈ 𝒜(O)` that is integral at
every embedding `ℂ → ℂ_ℓ` and orthogonal to the false lifts for `e = e_1` and `Z = ker(normalised descent of O)`, where
`e_1` is the product over the chosen places of the idempotents of `GL_1(k_w)` of the label `X − 1`
(FiniteReductiveGroups §5.7), that is, the mean over `G_O`. (For `r > 1` the polynomial `X − 1` is not a label of
degree `r`; test forms are used only for the rank-one lifts of 2.5.)

In the lower bound (b) is used with `Z` the orthogonal complement of a space of lifts: DeterminantsOfThetaLiftChains
§1.3 takes `e = e₀` and the complement of the range of `Θ_{j,ϑ}` on `𝒢(W_j)`.

*Needs:* 1.2; ThetaLiftChainsAndTheSeesawIdentity §2.16, §2.5; FiniteReductiveGroups §5.7.

[ShortProof], `New/OneLift/TestedForms.lean` (`New.DescentPair.falseLiftsAt`,
`New.DescentPair.IsOrthogonalToFalseLifts`, `New.DescentPair.IsTestForm`)

### 1.4 The denominator of the projection to a subspace

*Origin:* particular to this proof: an analogue of a congruence number for a subspace of forms, measured by the
determinant of one
operator that makes the projections of integral forms integral. The first clause of DeterminantsOfThetaLiftChains
§1.3 (b) is a condition of the same shape for the range of `Θ_{j,ϑ}`, without the condition on the pairings `⟨y′, ·⟩`.

*Method of the formal proof:* definition.

Let `O` be a descent pair, `ℓ` a prime, `ι : ℂ ≃ ℚ̄_ℓ` an isomorphism, read as a place of `ℂ` through `ℚ̄_ℓ ⊂ ℂ_ℓ`,
`e ∈ ℂ[G_O]`, `Z ⊂ 𝒜(O)` a subspace with orthogonal projection `pr_Z`, and `β` a real number. The projection to `Z` has
denominator at most `β` at `ι` (for `O` and `e`) if there is an endomorphism `Λ` of `Z` such that

- `|ι(det Λ)| ≥ exp(−dim Z·r·β)`, with `r` the rank of `W`, and
- for every `y ∈ 𝒜(O)` that is integral at `ι` and orthogonal to the false lifts for `e` and `Z^⊥`: the form
  `Λ(pr_Z y)` is integral at `ι`, and `|ι⟨y′, Λ(pr_Z y)⟩| ≤ 1` for every `y′ ∈ 𝒜(O)` that is integral at every
  embedding `ℂ → ℂ_ℓ`.

Check: for `Z = 0` the condition holds for every `β`, with `Λ = 0` on the zero space, whose determinant is `1`.

The word *denominator* is this roadmap's name for the bound `β`; in the literature the denominators of the projection
to a space of eigenforms are measured by a congruence module or a congruence ideal (PadicFamilies §1.7 (The congruence
module of an augmentation), §1.8 (The congruence ideal of an augmentation)), and 8.1 states how the denominator is
related to the congruence module.

**In standard terms.** In the notation of 8.1 (`𝒜(O)_ι` the forms integral at `ι`, `𝒴_ι(Z, e)` those of them
orthogonal to the false lifts for `e` and `Z^⊥`), the condition without its clause on the pairings `⟨y′, ·⟩` holds
exactly when the normalised length of `Den_ι(Z, e) = pr_Z(𝒴_ι(Z, e))/(𝒜(O)_ι ∩ Z)` is at most `dim Z·r·β/log ℓ` (8.1
(b)); `Den_ι(Z, e)` is a submodule of `pr_Z(𝒜(O)_ι)/(𝒜(O)_ι ∩ Z)`, the presentation of the congruence module
`Cong_ι(Z)` of PadicFamilies §1.7 for an augmentation attached to `Z`, which `pr_Z` identifies with
`𝒜(O)_ι/((𝒜(O)_ι ∩ Z) ⊕ (𝒜(O)_ι ∩ Z^⊥))` (8.1 (a), (d)). A bound for the congruence module gives the whole
condition: if `(len_ι(Cong_ι(Z)) + dim Z·v_ℓ(n_O))·log ℓ ≤ dim Z·r·β`, with `n_O` a common multiple of the orders
`#Aut(h)` at the level of `O`, the projection to `Z` has denominator at most `β` at `ι` (8.1 (c)). When `Z` is the
joint eigenspace of a character of a commutative algebra of endomorphisms of `𝒜(O)_ι` whose complex span is stable
under adjoints, `Cong_ι(Z)` is the congruence module of that augmentation in the sense of PadicFamilies §1.7 (The
congruence module of an augmentation) (8.1 (d)). The definition records only the projections of the forms of
`𝒴_ι(Z, e)`: it bounds `Den_ι(Z, e)`, and the implication stated goes from the congruence module to the denominator.

*Needs:* 1.3; OneSidedPrimeSumBoundsAndAdmissibleData §1.2.

[ShortProof], `New/OneLift/TestedForms.lean` (`New.Selmer.DenominatorLe`, `New.PadicPlace.ofIso`,
`New.PadicPlace.ιₚ_ofIso`)

### 1.5 The projection to the lifts does not increase conjugate norms

*Origin:* particular to this proof: on forms orthogonal to the false lifts, the orthogonal projection to a space cut
out by an idempotent and one Hecke polynomial is a contraction for every conjugate norm.

*Method of the formal proof:* write `A = H_w(X_*(w))` and `y = z + x` with `z ∈ Z` and `x ∈ ker e + range A′`, `A′` the
adjoint of `A`, which is possible because `y` is orthogonal to the forms of `e𝒜(O) ∩ ker A` outside `Z`, the false
lifts. By 1.2 the space `ker e + range A′` is orthogonal to `e𝒜(O) ∩ ker A`, hence to `Z`, for every pairing `⟨·,·⟩_σ`;
so `z = pr_Z y`, and Pythagoras applies at every `σ`.

Let `O` be a descent pair, `e` a central idempotent of `ℂ[G_O]` (an idempotent whose coefficients form a class
function), `w` a split place off the level, and `Z ⊂ e𝒜(O) ∩ ker H_w(X_*(w))`. Prove: if `y ∈ 𝒜(O)` is orthogonal to the
false lifts for `e` and `Z^⊥`, then `‖pr_Z y‖²_σ ≤ ‖y‖²_σ` for every automorphism `σ` of `ℂ`, where `pr_Z` is the
orthogonal projection for the inner product of `𝒜(O)`.

*Needs:* 1.2, 1.3.

[ShortProof], `New/OneLift/TestedForms.lean` (`New.DescentPair.normSqAt_starProjection_le`)

## Layer 2: The lift of a character from `U(1)` and its squared norm

The theta lift of the constant function on `U(1)` to a definite unitary group of even rank `2z`, formed with a
character `μ` of `[U(1)]`, is an algebraic form whose squared norm is an explicit multiple of the partial Hecke L-value
`L(z, μ⁻¹)`. This layer defines the lift, computes its inner products through the descent to the line, its Hecke
polynomials, its squared norm and its Galois conjugates, and reads the ratio of a critical pair
(DeterminantsOfThetaLiftChains §1.1) as a ratio of squared norms. The value at `z = 1`, where the rank two is outside
the range of the norm formula, is carried by the period of a determinant theta kernel.

Relation to the library. ThetaLiftsForDefiniteUnitaryGroups §5.1 defines the theta integral `I_V(φ)` of a definite
pair in every rank, with its class-sum form and its Hecke eigenvalues at the split unramified places, and its §5.2
gives the squared norm of `I_V(φ)` as a constant times a product of Hecke L-values and local integrals, through the
Rallis inner product formula of its §3.2; for the pair `(U(1), U(2k))` the global factor there is `L_E(k, χ_W)`
divided by the normalising factor. The lift `φ_X` of 2.2 (c) is a theta integral of this kind for the block datum, and
2.2 (d) gives its Hecke polynomial. What this layer states in addition is the local computation for the block datum:
its sharpness (2.3 (a)) and the constant of 2.3 (b) in closed form, with the ramified terms evaluated. The
normalisations of the two roadmaps have not been matched term by term, so those sections are named here and are not
suppliers.

### 2.1 Lift data, the kernel form and the lift of a character

*Origin:* adapted from T. Yang (1997), theta liftings from `U(1)` and Hecke L-functions: here the lift to a definite
group of rank `n ≥ 2` as an algebraic form, the class sum of the theta kernel with the block datum of a descent pair.

*Method of the formal proof:* definitions; invariance of the kernel under rational points is that of the theta
functional, and invariance under the level is the behaviour of the block datum under the level of the line
(ThetaLiftChainsAndTheSeesawIdentity §2.17 (b)); the class sum does not change under translation of the variable.

(a) Lift data `X` over `E`, for an index set `n` with `#n ≥ 2`, consist of level places (chosen places `𝒞_X` and twist
places `Q_X`, as for a descent pair), row lengths `ρ(τ) ≥ 0` at the infinite places, and a character `μ_X` of `[U(1)]`
of weight `−(ρ(τ) + ⌊#n/2⌋)` at `τ` whose tame part is trivial off the level places. Its descent pair `O_X` has `W` the
standard positive definite line, `V = I_n`, the embedding of the one basis vector of `W` at one index of `n`, the
character `μ_X`, and column counts `k⁺(τ, ·)` with `ρ(τ)` columns of height `1` and `k⁻ = 0`, so that the weight of the
forms on `V` has the single row `ρ(τ)` at each `τ`.

(b) For a finite adelic point `g` of `U(1)`, the kernel form `K_X(g) ∈ 𝒜(O_X)` is `h ↦` the vector of the jets, for the
one-row weight and with variables scaled by `1`, of the theta function of `ω(g, h)(Ψ_bl ⊗ vac)`, with `Ψ_bl ⊗ vac` the
block datum of `O_X`. The lift of `μ_X` is `φ_X = Σ_g K_X(g)/#Aut(g)`, the class sum over
`U(1)(E)\U(1)(𝔸_f)/J_X`, with `J_X` the integral points that reduce to `1` at the chosen places. By 2.2 (c), which
proves that the parameter `0` fits `O_X`, `φ_X` is `[U(1)(Ô) : J_X]` times the theta lift of the constant function `1`
on `[U(1)]` by the pair `O_X`.

(c) Prove: `g ↦ K_X(g)` is invariant under rational points on the left and under `J_X` on the right; for every finite
point `z` of `U(1)`, `φ_X` is also the class sum of `g ↦ K_X(gz)`; and if `ρ = 0`, every coordinate of `K_X(g)(h)` is
the value at `((1, g), (1, h))` of the scalar theta kernel of `(W, V)` with the characters `1` and `μ_X·υ₁^{⌊#n/2⌋}`,
the polynomial `1`, and the block datum modulo `(∏_{w ∈ 𝒞_X} w)²·∏_{w ∈ Q_X} w`.

*Needs:* ThetaLiftChainsAndTheSeesawIdentity §2.16, §2.17, §1.6, §1.7; DivisibilityOfThetaDerivatives §1.6.

[ShortProof], `New/OneLift/HeckeValues/CharacterLift.lean` (`New.LValueData`, `New.LValueData.descentPair`,
`New.LValueData.kernelValue`, `New.LValueData.isLiftWeight`, `New.LValueData.liftKernel`,
`New.LValueData.kernelForm`, `New.LValueData.chosenLevel`, `New.LValueData.trivialLift`,
`New.LValueData.kernelForm_invariant`, `New.LValueData.trivialLift_eq_stdClassSum_translate`,
`New.LValueData.kernelForm_of_rowLength_eq_zero`, `New.arbitraryIndexEmbedding`, `New.stdLineHom`)

### 2.2 The lift and the descent are adjoint; the Hecke polynomials of the lift

*Origin:* adapted from the adjointness of theta lifts and theta descents and from the Hecke eigenvalues of a theta
lift (Rallis (1984a), the Howe duality conjecture and Satake parameters of lifts): here for the lift of the constant
function from `U(1)`. The Hecke polynomial of (d) is the case of DeterminantsOfThetaLiftChains §2.1 (d) with `W` of rank
one and the constant form, on which the Hecke polynomial operator of rank one acts by `1 − X`.

*Method of the formal proof:* the pairing of the kernel with a vector of the weight is a theta value of a Fock vector,
so the descent of a form is its inner product with the kernel, and summing over the classes of `U(1)` gives (b). The
lift is the theta lift of the constant function `1` because the class sum over `U(1)` is an integral over `[U(1)]`; the
parameter `0` on the line fits the pair, so the lift has the Hecke polynomials of a lift of the trivial system, and
(e) evaluates such a polynomial at the zero of one of its factors.

Let `X` be lift data and `O = O_X`. Prove:

(a) for `y ∈ 𝒜(O)`, a real point `x` and a finite point `g` of `U(1)`, the normalised descent of `y` at `(x, g)` is
`⟨K_X(g), y⟩`;

(b) `⟨φ_X, y⟩` is the class sum over `U(1)(E)\U(1)(𝔸_f)/J_X` of `g ↦ (normalised descent of y)(1, gz)`, for every finite
point `z`;

(c) the squared Fock norm of the highest vector of the weight of `O` in rank `#n` is `∏_τ ρ(τ)!`; the parameter `0` on
`W` fits `O`; and `φ_X = [U(1)(Ô) : J_X]·Θ(1)`, where `Θ(1)` is the theta lift of the constant function `1` on `[U(1)]`
by the pair `O` (ThetaLiftChainsAndTheSeesawIdentity §2.17) and `U(1)(Ô)` the integral points;

(d) at a split place `w` off the level, of norm `q`, `φ_X` is spherical with Hecke polynomial
`∏_{l < #n−1}(1 − q^l αT)·(1 − q^{#n−1}αβ⁻¹T)`, where `α`, `β` are the Frobenius values at `w` of the characters of `W`
and `V` in ranks `1` and `#n`;

(e) for any descent pair `O` with `t = n − r`, a split place `w` off the level and a form `y ∈ 𝒜(O)` that has the Hecke
polynomials of a lift of some system of eigenvalues (ThetaLiftChainsAndTheSeesawIdentity §2.16),
`H_w(X_*(w))·y = 0`.

In particular `φ_X` is orthogonal to the kernel of the normalised descent, and a form with the Hecke polynomials of a
lift that lies in a space `Z` and in the image of `e` is a false lift for `(e, Z)` at every split place off the level
(1.3).

*Needs:* 1.2, 1.3, 2.1; ThetaLiftChainsAndTheSeesawIdentity §2.16, §2.17; AdelicUnitaryGroupsAndAlgebraicModularForms
§6.4 (c) (the comparison of the class-set inner product of algebraic forms with the Petersson product of the attached
automorphic functions: for forms of weight `ρ` on a definite standard space on which one level `J` acts by the same
unitary character of finite order, the first is `[K° : J]·dim ρ` times the second, in the normalisation of [ShortProof]
`New/OneLift/HeckeValues/CharacterLift.lean` (`New.LevelPlaces.LevelForm.inner_eq_petersson`)), which
DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a gives for the trivial character.

[ShortProof], `New/OneLift/HeckeValues/CharacterLift.lean` (`New.LValueData.toPoly_eq_rename_fockPoly`,
`New.LValueData.fockPoly_eq_schurCoeffPoly`, `New.LValueData.normalizedDescent_eq_inner_kernelForm`,
`New.LValueData.inner_trivialLift`, `New.LValueData.hookNumber_eq_prod_factorial`, `New.LValueData.isHCParam_zero`,
`New.LValueData.fitsParams_descentPair`, `New.DescentPair.heckePolyOnForms_liftHeckeRoot_eq_zero`);
`New/OneLift/HeckeValues/CharacterLiftNorm.lean` (`New.LValueData.constForm`,
`New.LValueData.trivialLift_eq_smul_thetaLift`, `New.LValueData.lift_fockDatum_const_one`,
`New.LValueData.hasLiftHeckePolynomial_trivialLift`)

### 2.3 The squared norm of the lift is a Hecke L-value

*Origin:* adapted from the Rallis inner product formula in Weil's convergent range (Rallis (1984b); for unitary groups
J.-S. Li (1992)) and from T. Yang (1997): here the lift of the constant function from `U(1)` to a definite group of even
rank `2k ≥ 4`, with ramified finite data computed explicitly.

*Method of the formal proof:* the block datum is sharp for the action of `U(1)`: its matrix coefficient at integral
points is its norm on `J_X` and vanishes elsewhere. The inner product formula for sharp data gives the squared norm of
`Θ(1)` as the sum of the coefficients of the vacuum, which is the Euler product `L(k, μ⁻¹)/ζ_{E⁺}(2k)` without the
places of `X`; the omitted factors of `ζ_{E⁺}(2k)` combine with the index and the mean square of the block datum.

Let `X` be lift data with `#n = 2k` and `k ≥ 2`.

(a) Prove: the block datum of `O_X` is sharp for the action of `U(1)` with the character of `V`, for the set `S₀` of
the level places and their conjugates and the group `J_X`: it is the vacuum off `S₀`, and at finite points `g` integral
off `S₀` the coefficient `⟨F, ω(g)F⟩` is `⟨F, F⟩ ≠ 0` for `g ∈ J_X` and `0` otherwise; and
its mass `⟨F, F⟩/[U(1)(Ô) : J_X]` is `∏_{w ∈ 𝒞_X} q_w^{−2k}·∏_{w ∈ Q_X} (q_w − 1)/q_w` divided by that index.

(b) Let `C = vol[U(V)]·vol[U(1)]/ζ_{E⁺}(2k)`, with `ζ_{E⁺}` the Dedekind zeta function of the maximal totally real
subfield `E⁺` of `E` (the extension `E/E⁺` is unramified at the finite places). Prove: `C ≠ 0` and
`‖φ_X‖² = C·∏_{w ∈ 𝒞_X}(q_w − 1)·∏_τ ρ(τ)!·dim ρ_O·L^{S}(k, μ_X⁻¹)·(∏_{w ∈ Q_X} q_w)^{2k−1}`,
with `S` the set of level places of `X` and `L^S` as in the Conventions.

**In standard terms.** (b) is a case of rank one of the Rallis inner product formula in Weil's convergent range
(Rallis (1984b); for unitary groups J.-S. Li (1992)), with its local factors evaluated. That formula states that, for
factorisable vectors of an irreducible cuspidal automorphic representation `π` of the smaller group of a dual pair and
factorisable data, the Petersson product of the theta lifts is, up to a constant fixed by the choice of the measures,
a partial value of the standard L-function of `π` twisted by the splitting character of the target space, divided by
the corresponding partial value of the normalising factor of the doubling Eisenstein series, times local doubling zeta
integrals at the remaining places. Here the smaller group is `U(1)`, on which every automorphic form is cuspidal, the
vector is the constant function with the characters of `O_X` (2.2 (c)), the target is definite of rank `2k ≥ 4`, the
L-value is the partial Hecke L-value `L^S(k, μ_X⁻¹)` of the base change at the point `k`, and the partial value of the
normalising factor is the Euler product of `ζ_{E⁺}(2k)` without the factors at the places of `E⁺` below `S`
(SiegelWeilAndRallisFormulasOnUnitaryGroups §1.5 (c), §7.2 (d), (e)); what (b) adds is the closed form, for the block
datum, of the local factors at the places of `X`, which absorb the Euler factors of `ζ_{E⁺}(2k)` at the places below
`S`, and at the infinite places; with the volumes they make up its constant. ThetaLiftsForDefiniteUnitaryGroups §3.2
states the formula for definite pairs in every rank, with normalisations that are not matched term by term with those
here (introduction of this layer). The formula for sharp data on which (b) rests,
SiegelWeilAndRallisFormulasOnUnitaryGroups §4.5 with its §1.5 (c), is compared with the Rallis inner product formula
in SiegelWeilAndRallisFormulasOnUnitaryGroups §7.2 (d), (e). The class-sum norm `‖φ_X‖²` is a positive multiple of the
Petersson norm (Conventions).

*Needs:* 2.1, 2.2; DeterminantsOfThetaLiftChains §2.2; SiegelWeilAndRallisFormulasOnUnitaryGroups §4.5 (the Rallis
inner product formula for sharp finite data by doubling, with unramified integrals as a sum over cosets), §1.5 (c) (that
sum on the constant `1`, the vacuum sum, for a source of rank one, a target of rank `2k ≥ 4` and the character
`ν·υ₁^k`, `ν` with tame part trivial off a finite set `S`: the partial L-value `L^S(k, ν⁻¹)` divided by the Euler
product of `ζ_{E⁺}(2k)` without the factors below `S`).

[ShortProof], `New/OneLift/HeckeValues/CharacterLiftNorm.lean` (`New.LValueData.blockMeanSquare`,
`New.LValueData.isSharp_blockDatum`, `New.LValueData.inner_thetaLift_constForm_self`,
`New.LValueData.inner_trivialLift_self_eq_L`)

### 2.4 Galois conjugates of the lift

*Origin:* adapted from Shimura's reciprocity for theta functions with complex multiplication, in the form of the
action of automorphisms of `ℂ` on the Taylor coefficients of theta functions of CM lattices
(DivisibilityOfThetaDerivatives §4.7): here on the lift of a character from `U(1)` without twist places.

*Method of the formal proof:* the `σ`-semilinear map of ThetaLiftChainsAndTheSeesawIdentity §1.3 turns jets into their
conjugates and, by its part (b), takes the block datum of `X` to a multiple of that of `Y` moved by a fixed norm-one
idele. Passing it through the Weil action costs the factors of the statement and turns the kernel of `X` at a point `g`
of `U(1)` into that of `Y` at a translate of `g` by that idele. As `φ_X` and `φ_Y` are class sums over `U(1)`, this
translation only reorders their terms.

Let `(q₀, d)` be parameters and `E = K(ζ)` a field of the tower of OneSidedPrimeSumBoundsAndAdmissibleData §2.2, with
its Weil data, the number `Ω` and the scale `t₀` of Taylor series (DivisibilityOfThetaDerivatives §4.2). Let `S` be
level places of `E` without twist places, `σ` an automorphism of `ℂ` over `K`, and `n` a finite index set with
`#n = 2m`. Prove: there are complex numbers `t`, `l` and a norm-one idele `u` of `E`, depending only on `n`, `S` and
`σ`, with `|t| = Ω^{−1/2}` and `l ≠ 0`, such that for all lift data `X` on `S` with index set `n` the following holds.
Let `e` be the permutation of the infinite places induced by `σ`, and `Y` lift data on `S` with index set `n`, row
lengths `ρ_Y(τ) = ρ_X(e⁻¹τ)` and a character `μ_Y` whose values at the ideles with archimedean
component `1` are `σ(μ_X(·))`. Then, with `D = Σ_τ ρ_X(τ)`, for every finite point `h` of `U(V)` and every coordinate
`i` of the weight,

`σ((t₀^D·φ_X)(h)_i) = t^D·l·(μ_Y υ₁^m)(u)·(σΔ/Δ)(h)·(φ_Y)(h)_{i∘e⁻¹}`,

where `Δ` is the multiplier of the Weil representation and `(σΔ/Δ)(h)` its ratio at the finite component of
`x ↦ hx` on `Hom(W, V)`.

*Needs:* 2.1; DivisibilityOfThetaDerivatives §1.4, §4.2, §4.7; ThetaLiftChainsAndTheSeesawIdentity §1.3;
OneSidedPrimeSumBoundsAndAdmissibleData §2.2.

[ShortProof], `New/OneLift/HeckeValues/CharacterLift.lean` (`New.LValueData.map_trivialLift`)

### 2.5 The lift of a pair, its denominator and the algebraic part

*Origin:* adapted from Shimura's algebraicity of critical values of Hecke L-functions of CM fields, in the form of a
squared norm of an algebraic theta lift (T. Yang (1997)): here the normalisations of the data, and the ratio of a pair
as a ratio of normalised squared norms.

*Method of the formal proof:* by 2.3 the squared norm of the lift of `νϑ` is a constant independent of `ϑ` times
`L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)·Nm Q(ϑ)^{2z−1}`, and `|L^S(z, μ)| = |L^S(z, μ⁻¹)|`; the L-value is nonzero for `z ≥ 2` by the
Euler product, so the lift is nonzero and the squared norm positive. The finite group acts on the block datum through
the tame parts, which the class sum over `U(1)` absorbs.

Let `D` be the data, `p = (ν, z)` a critical pair with `z ≥ 2`, `ν` of weight `−c`, `n` an index set with `2z`
elements, and `ϑ` a tame character.

(a) The lift data of `(p, ϑ)` have the chosen places of `D` and the twist places `Q(ϑ)`, the row lengths `c(τ) − z`
and the character `νϑ`; write `O_{p,ϑ}` for its descent pair. The lift of the pair is
`φ_{p,ϑ} = v₀^{2z}·(π_M·t₀)^{j}·φ_X ∈ 𝒜(O_{p,ϑ})`, with `j = Σ_τ (c(τ) − z)`, `v₀` the scale of the integral vacuum
(DivisibilityOfThetaDerivatives §4.6) and `t₀` the scale of Taylor series. The denominator is
`n_ν = M^{4fz}·(M·d)^{j}`, with `d` the integer of `K = ℚ(√−d)` (not `dim 𝒯`), the algebraic part is
`L^alg(p, ϑ) = ‖φ_{p,ϑ}‖²/Nm Q(ϑ)^{2z−1}`, and the integral algebraic part is `n_L·L^alg(p, ϑ)` with
`n_L = n_GL·n_ν²`, `n_GL` the common multiple of the orders of stabilisers of ThetaLiftChainsAndTheSeesawIdentity
§2.10. The pair has empty row if `c(τ) = z` at every `τ`. The name *algebraic part* is this roadmap's: `L^alg(p, ϑ)`
is a normalised squared norm, which (b) and 8.2 identify with the partial L-value `L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)` times a
positive constant independent of `ϑ`; in the literature the algebraic part of a critical Hecke L-value is its quotient
by a period, a product of CM periods divided by a power of `2πi` (AutomorphicPadicLFunctionsPartII §5.8 (Katz–Shimura
algebraicity for totally imaginary extensions)), and by 8.2 (c) `L^alg(p, ϑ)` is the quotient of
`L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)` by that period times a nonzero algebraic number independent of `ϑ`.

(b) Prove: `φ_{p,ϑ} ≠ 0`; `L^alg(p, ϑ) > 0`; there is `A ≠ 0`, independent of `ϑ`, with
`n_L·L^alg(p, ϑ) = A·L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)` for every tame character `ϑ`; and
`ratio(p, ϑ, +1) = L^alg(p, ϑ)/L^alg(p, 1)`.

(c) Prove: `φ_{p,ϑ}` is a nonzero multiple of the theta lift of the constant function `1`, and the group
`∏_{w ∈ 𝒞} GL_1(k_w)` fixes it; so it lies in the image of the idempotent `e_1` of 1.3 (c).

(d) Prove: for every critical pair `p`, tame character `ϑ` and `s = ±1`, `ratio(p, ϑ, s)` is a nonzero real number.

The rank-one lift of a main pair `p` twisted by `ϑ` in DeterminantsOfThetaLiftChains §1.3 (b) is `φ_{p,ϑ}`, its test
forms are the test forms of `O_{p,ϑ}` (1.3 (c)), and the line of the lift is `ℂ·φ_{p,ϑ}`.

**In standard terms.** By (b) and 8.2 (a), `L^alg(p, ϑ) = (A_p/n_L)·L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)` for every tame character
`ϑ`, with `A_p` the positive constant of 8.2, given there in closed form and independent of `ϑ`; and by 8.2 (b) the
numbers `A_p·L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)` are nonzero algebraic numbers. So the partial L-values `L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)`,
`ϑ` tame, are algebraic multiples of the one number `A_p⁻¹`: the form that Shimura's algebraicity of critical values
takes along finite-order twists, with `A_p⁻¹` in the place of a period. By 8.2 (c), `A_p⁻¹` is the period `P_p` of
AutomorphicPadicLFunctionsPartII §5.8 (Katz–Shimura algebraicity for totally imaginary extensions) times a nonzero
algebraic number, so `L^alg(p, ϑ)` is the algebraic part of the literature times a nonzero algebraic number
independent of `ϑ`; the ratios `ratio(p, ϑ, s)` involve neither.

*Needs:* 1.3, 2.1, 2.2, 2.3; DeterminantsOfThetaLiftChains §1.1; DivisibilityOfThetaDerivatives §1.6, §4.2, §4.6;
ThetaLiftChainsAndTheSeesawIdentity §2.10; OneSidedPrimeSumBoundsAndAdmissibleData §3.4.

[ShortProof], `New/OneLift/HeckeValues/CharacterLiftNorm.lean` (`New.Data.CriticalPair.HasLiftRank`,
`New.Data.CriticalPair.HasEmptyRow`, `New.Data.CriticalPair.rowLengthSum`, `New.Data.CriticalPair.denomBound`,
`New.Data.CriticalPair.lValueData`, `New.Data.CriticalPair.trivialLift`, `New.Data.CriticalPair.algPart`,
`New.Data.CriticalPair.integralAlgebraicPart`); `New/OneLift/HeckeValues/TwistedRatio.lean`
(`New.Data.CriticalPair.trivialLift_ne_zero`, `New.Data.CriticalPair.algPart_pos`,
`New.Data.CriticalPair.exists_ne_zero_algPart_eq_mul_L`, `New.Data.CriticalPair.exists_algPart_eq_mul_L`,
`New.Data.CriticalPair.ratio_eq_algPart_div`, `New.Data.CriticalPair.integralAlgebraicPart_ne_zero`,
`New.Data.CriticalPair.exists_integralAlgebraicPart_eq_mul_L`,
`New.Data.CriticalPair.ratio_eq_integralAlgebraicPart_div`, `New.Data.CriticalPair.ratio_ne_zero`,
`New.Data.CriticalPair.star_ratio`, `New.Data.CriticalPair.exists_ofAlgForm_trivialLift_eq_smul_lift`,
`New.LValueData.formAction_trivialLift`, `New.Data.CriticalPair.formAction_trivialLift`)

### 2.6 Products of squared L-values of a twist

*Origin:* particular to this proof: the product `L_*` of a twisted pair in terms of the untwisted product and the
ratios at the points `1, …, z`; heights along a regular family are insensitive to powers of the norm of the modulus.
The identity (a) is that of DeterminantsOfThetaLiftChains §1.2 (c), which states it for a ramified pair through the
product `Λ(ν, z; ξ)`; here it is stated for every critical pair and both signs, through the ratios.

*Method of the formal proof:* divide the two products factor by factor; the Euler factors at `Q(ϑ)` give the power of
`Nm Q(ϑ)`. For the heights, `Nm Q(θ_ι)` is an integer prime to the prime of `ι`, so multiplying by its powers changes
neither the `ι`-adic absolute value nor, after the product formula, the height.

(a) For a critical pair `p = (ν, z)` and `1 ≤ z′ ≤ z`, `p|_{z′} = (ν, z′)` is a critical pair. Prove: for a tame
character `ϑ` and `s = ±1`,
`L_*(𝒞 ∪ Q(ϑ), (νϑ^s)⁻¹, z) = Nm Q(ϑ)^{z²}·L_*(𝒞, ν⁻¹, z)·∏_{z′=1}^{z} ratio(p|_{z′}, ϑ, s)²`.

(b) Prove: let `θ` be a regular family of `m`-fold twists (DeterminantsOfThetaLiftChains §1.3), `y` a family of height
at
most `c`, `c ≤ c′`, and `y′` a family such that for every `ι` either `y′_ι = 0` or `y′_ι = Nm Q(θ_ι)^k·y_ι` for some
integer
`k` (depending on `ι`). Then `y′` has height at most `c′`.

*Needs:* DeterminantsOfThetaLiftChains §1.1, §1.2, §1.3; OneSidedPrimeSumBoundsAndAdmissibleData §1.2.

[ShortProof], `New/OneLift/HeckeValues/TwistedRatio.lean` (`New.Data.CriticalPair.lowerPoint`,
`New.Data.CriticalPair.lValueProd_eq_mul_prod_ratio_sq`, `New.Data.IsRegularFamily.heightLe_of_eq_zpow_mul`)

### 2.7 The period of a determinant theta kernel

*Origin:* adapted from the published construction of theta elements (Bertolini and Darmon (1996); in adelic form Chida
and Hsieh (2018)) and from the Euler factor computation of Tamagawa (1963): here the period of the theta kernel of
two definite spaces of the same rank whose datum is a character of the determinant, and its change when a prime is
added to the modulus.

*Method of the formal proof:* the datum `χ∘det` is the sum over `GL_n(O_E/𝔪)` of the translates of the indicator of the
unit matrix. Adding a prime `v` replaces the vacuum at `v` by `ψ_v∘det`; the difference is a sum over the subspaces `U`
of `k_v^n` of Hecke coefficients, evaluated by the `q`-binomial theorem.

Let `n` be a finite index set, `𝔪` a modulus of `E`, `c : Φ_E → ℕ`, and `α` a character of `[U(1)]` of weight `−c` with
tame part `ψ` trivial off the primes of `𝔪`. For a function `Ψ` on `n × n` matrices over `O_E/𝔪`, the determinant
kernel `K^det_Ψ(h)`, `h ∈ U(I_n)(𝔸_f)`, is the theta kernel of the pair `(I_n, I_n)` at `(1, h)`, both spaces carrying
`α`, with the datum `Ψ` and the polynomial `∏_τ det(x_τ)^{c(τ)}` in the matrix variables at the infinite places. The
period `P(𝔪)` is the class sum of `K^det_{χ∘det}` over `U(I_n)(E)\U(I_n)(𝔸_f)/K°`, `χ` the character of `O_E/𝔪` made
of `ψ` and `K°` the stabiliser of the standard lattice. Prove:

(a) `K^det_Ψ` is invariant under rational points on the left;

(b) `P(𝔪)` is the class sum of `g ↦ Σ_{y ∈ GL_n(O_E/𝔪)} K^det_{1[x = 1]}(g·ỹ)`, `ỹ ∈ K°` a lift of `y`;

(c) if the primes of `𝔪′` are those of `𝔪` and one further prime `v`, of norm `q`, then
`P(𝔪′) = ∏_{l=0}^{#n−1}(1 − q^l·α_n(v)⁻¹)·P(𝔪)`, where `α_n(v)` is the Frobenius value at `v` of `α` in rank `#n`.

`P(𝔪)` is the value at `g = 1` of the class sum over `h` of the kernel at `(g, h)`: the theta lift of the constant
function `1` by the pair `(I_n, I_n)` with the datum `χ∘det`, evaluated at the identity. Its size is stated in 4.2 (a),
which does not use this section: when `#n = 2e` is even and `α` is tame for `(𝔪, χ)` (DeterminantsOfThetaLiftChains,
Conventions), the class sum of 4.2 (a) at `g = 1` for the exponents `k = c` is `P(𝔪)`, so that 4.2 (a) says `γ·P(𝔪) = 1`
and `|P(𝔪)|² = L_*(places of 𝔪, α⁻¹υ₁^e, e)/C`, with `γ` and `C` as there. Statements (a)–(c) do not use this.

[ShortProof] uses the period in rank two, for the L-value at `z = 1`
(SelmerBoundsForAnticyclotomicTwists §5.2).

*Needs:* ThetaLiftChainsAndTheSeesawIdentity §1.6, §1.7, §2.16; DeterminantsOfThetaLiftChains §3.1.

[ShortProof], `New/OneLift/HeckeValues/PeriodAtOne.lean` (`New.Rows.detKernel`, `New.Rows.detPeriod`,
`New.Rows.detKernel_stdEmbFin_mul`, `New.Rows.detPeriod_eq_stdClassSum_sum`, `New.Rows.detPeriod_insert`)

## Layer 3: Gluing and the first factors

The definite space `V_j` of a single lift is split as `V″ ⊕ V°`. A form on `V″` (a first factor) and a form on `V°` are
glued to a form on `V_j` across a change of lattice at the chosen places, in such a way that the descent of the glued
form to `W_j` is a product of two theta kernels summed over a finite group. This layer sets up one exchange for a space
with a definite summand, the glued lattices and the descent of product forms with their denominators, the data of the
three exchanges of Layer 4 (the carrier, the choices `i` and the twist-free functions `𝖥_i`), and the first factors
`φ″_{ϑ,i}`, which are integral away from the twist and small at the trivial twist.

### 3.1 One exchange, and class sums at the level of a row stabiliser

*Origin:* particular to this proof: two consequences of the exchange identity (DeterminantsOfThetaLiftChains §3.10)
for a space `W = E^b ⊕ W′` with a standard definite summand. The exchange identity is particular to the route: it is
not the first term identity of the regularised Siegel–Weil formula, its nearest published relative
(DeterminantsOfThetaLiftChains §3.10, Origin), nor the Rallis inner product formula at equal rank from which 4.2 is
adapted, and no deduction of it from either is stated.

*Method of the formal proof:* for (b) the datum `χ(det x″)·Ψ′(x″⁻¹x′)` is matched with the product datum
`χ∘det ⊗ Ψ′`, and the kernel of a product datum on `E^b ⊕ W′` is the product of the kernels of the summands. For (c)
the class sum at full level is unfolded along the cosets of the level of the stabiliser, on which the datum is a
product by (a).

Let `R → S` be a homomorphism of commutative rings `φ`, `N` and `r` finite index sets, `e : r ↪ N` and `w` a matrix
over `S` with columns indexed by `N`. The row stabiliser `H(φ, w, e)` is the group of the `A ∈ GL_N(R)` whose columns
off `e` are those of `1` and with `w·φ(A) = w`. For a multiplicative character `χ` of `R`, the column datum is the
function of an `N × r` matrix `σ` over `R` equal to `χ(det σ_e)` (`σ_e` the rows `e` of `σ`) if `w·φ(σ) = w·ι_e` (`ι_e`
the inclusion matrix of `e`), and `0` otherwise.

(a) Prove: if `F` is a function of `N × c` matrices that is left invariant under `H(φ, w, e)`, then for `z ∈ GL_N(R)`
with the columns of `1` off `e`, `χ(det z)·F(z⁻¹y)·1[z ∈ H]` is the column datum at the columns `e` of `z` times
`F(y)`.

(b) Let `V′`, `W′` be hermitian spaces over `E` with bases indexed by `b`, `n`, let `W = E^b ⊕ W′`, `𝔪 ≠ (1)` a modulus,
`χ` a character of `O_E/𝔪`, `P` a polynomial in the variables of `W′`, `h′` a finite point of `U(E^b)` and `g` a point
of
`U(W′)(𝔸)`. Let `K` assign to each function `Φ` on `n × (b ⊔ n)` matrices modulo `𝔪` a function on `U(E^n)(𝔸_f)`, and
`c ∈ ℂ`. Let `a`, `β`, `β′` be characters of `[U(1)]`; the kernel of `(V′, W)` is taken with the characters
`(a, β·β′)`, the kernel of `(V′, E^b)` with `(a, β)` and the kernel of `(V′, W′)` with `(a, β′)`. Suppose that for
all `Φ`, `Ψ` matched for `χ⁻¹` (DeterminantsOfThetaLiftChains, Conventions), `c` times the class sum of `K(Φ)` at full
level equals the integral over `[U(V′)]` of the theta kernel of `(V′, W)` with datum `Ψ` and
polynomial `P` at `(x, (1, h′) ⊕ g)`. Prove: for every `Ψ′` on `n × b` matrices that is invariant under right
multiplication by `GL_b(O_E/𝔪)`, the function
`x ↦ θ^{V′,E^b}_{a,β}[χ∘det, 1](x, h′)·θ^{V′,W′}_{a,β′}[Ψ′, P](x, g)` is integrable on `[U(V′)]`, and its integral is
`c` times the class sum of `K(Φ)` for `Φ(x′ | x″) = χ(det x″)·Ψ′(x″⁻¹x′)`. Summed form: let `K` depend also on `h′`,
with the hypothesis for every `h′`, and let `coef` be a function on `U(E^b)(𝔸_f)`, `c₀ ∈ ℂ` and `F` a function on
`U(V′)(𝔸)` with `c₀·Σ_{h′} coef(h′)·θ^{V′,E^b}_{a,β}[χ∘det, 1](x, h′) = F(x)` for all `x`, the class sum over `U(E^b)`
at full level. Prove: for `Ψ′` and `Φ` as above,
`c·c₀·Σ_{h′} coef(h′)·(class sum of K(Φ)(h′)) = ∫_{[U(V′)]} F(x)·θ^{V′,W′}_{a,β′}[Ψ′, P](x, g) dx`.

(c) Let `α` be tame for `(𝔪, χ)` with weight `γ` (DeterminantsOfThetaLiftChains, Conventions), `β` a second character,
and `P` a polynomial whose Fock vector is fixed by the real group of `E^b`. Let `F` be left invariant under
`H = H(φ, w, e)` for a quotient `φ` of `O_E/𝔪`. Prove: the class sum at full level of the theta kernel of `(W, E^b)`
with
datum `χ(det x″)·F(x″⁻¹x′)` equals the class sum, at the level of the elements that reduce into `H`, of the kernel with
the datum equal to (column datum at the columns `e` of `x″`)·`F(x′)` if `x″` has the columns of `1` off `e`, and `0`
otherwise.

(d) Prove: if `𝔪 ≠ (1)` and `Ψ` is supported on matrices modulo `𝔪` that have a left inverse, then for hermitian spaces
`S`, `V` the theta kernel of `(S, V)` with datum `Ψ` and any polynomial is rapidly decreasing in the variable of
`U(S)(𝔸)`:
its product with every power of the height is bounded.

*Needs:* DeterminantsOfThetaLiftChains §3.1, §3.3, §3.10.

[ShortProof], `New/OneLift/ComparisonOperator/OneExchange.lean` (`New.Rows.rowStabilizer`, `New.Rows.columnDatum`,
`New.Rows.columnDatum_mul_ite_eq_ite_mem_rowStabilizer`,
`New.Rows.integrable_and_mul_stdClassSum_eq_integral_mul`, `New.Rows.mul_stdClassSum_eq_integral_mul_modKernel`,
`New.Rows.stdClassSum_rowStabilizer_eq`, `New.Rows.isRapid_modKernel`)

### 3.2 Divided splittings and glued lattices

*Origin:* particular to this proof: a lattice between `ϖO^n` and `O^n` at the chosen places that turns the congruence
of the block datum of a lift into conditions on the two blocks of a splitting.

*Method of the formal proof:* the lattice is spanned by the columns of the matrix that is the inclusion matrix on both
summands, by `L″_s = {u : su ≡ 0 mod ϖ}` in `V″` and by `ϖ` times the standard lattice of `V°`; its basis matrix `γ` is
made unitary at the conjugate places. The congruence for `γ⁻¹x` is solved block by block, and the freedom is a torsor
under the matrices that are `1` modulo `ϖ`.

Let `O` be a descent pair with `W` of rank `r` and `V = I_n`, `ϖ` an idele that generates the product of the chosen
places, `R₂ = O_E/(∏_{w ∈ 𝒞_O} w)²` and `R₂Q = O_E/((∏_{w ∈ 𝒞_O} w)²·∏_{w ∈ Q_O} w)`.

(a) A divided splitting of `O`, for index sets `N`, `m`, `a` and an embedding `z : r ↪ m`, is a bijection
`ε : N ⊔ m ≃ n` (so `V = V″ ⊕ V°` with `V″ = I_N`, `V° = I_m`), with embeddings `fix : r ↪ N` and `div : a ↪ N` such
that
`incl = ε ∘ fix`, and such that the diagram `k⁺` of `O` has no column of height `h` with `#N ≤ h < #n` and `k⁻` none
with
`#m ≤ h < #n`.

(b) A divided lattice is a point `γ ∈ U(V)(𝔸_f)` supported at the chosen places with `ϖγ⁻¹` integral; then
`ϖO^n ⊂ γO^n ⊂ O^n` at the chosen places. Its reduced inverse is the reduction of `ϖγ⁻¹` modulo `ϖ²`. The congruence
group `Γ` is the group of the `Y ∈ GL_r(R₂)` with `Y ≡ 1` modulo `ϖ`.

(c) For an `a × N` matrix `s` over `R₂`, an `n × r` matrix `x` over `R₂` is block normalised if its rows in `m` form the
inclusion matrix of `z`, and its rows `u` in `N` satisfy `su ≡ sι_fix` modulo `ϖ²` and `u ≡ ι_fix` modulo `ϖ`. A divided
lattice `γ` is glued for `s` if: (i) for every `x`, `(ϖγ⁻¹)x ≡ ϖι_incl` modulo `ϖ²` holds if and only if `xY` is block
normalised for some `Y ∈ Γ`, and then `Y` is unique; (ii) for some `K ∈ GL_N(R₂)` the columns of `ϖγ⁻¹` in `N`,
multiplied by `K` on the right, vanish modulo `ϖ` outside the range of `div`.

(d) Prove: for every `s` there is a divided lattice glued for `s`; and for a glued lattice the indicator of the
congruence `(ϖγ⁻¹)x ≡ ϖι_incl` is the sum over `Y ∈ Γ` of the indicators that `xY` is block normalised.

(e) For `h = (h″, h°) ∈ U(V″)(𝔸_f) × U(V°)(𝔸_f)` and vectors `y`, `η` of the weights `k⁺` on `V″` and `k⁻` on `V°`, the
product form is the class form `δ_{diag(h″,h°)γ}(y·η)` of 1.1, where `y·η` is the Cartan product, the projection of
`y ⊗ η` to the weight of `O`.

*Needs:* 1.1; ThetaLiftChainsAndTheSeesawIdentity §2.16, §2.2.

[ShortProof], `New/OneLift/ComparisonOperator/GluedLattices.lean` (`New.LevelPlaces.chosenModulusSq`,
`New.DescentPair.genIdele`, `New.Rows.DividedSplitting`, `New.Rows.DividedLattice`,
`New.Rows.DividedLattice.reducedInverse`, `New.Rows.DividedLattice.reduceAt_conj_eq_one`,
`New.Rows.DividedSplitting.congruenceGroup`, `New.Rows.DividedSplitting.IsBlockNormalised`,
`New.Rows.DividedSplitting.IsGlued`, `New.Rows.DividedSplitting.exists_isGlued`,
`New.Rows.DividedSplitting.IsGlued.indicator_eq_sum`, `New.Rows.DividedSplitting.productForm`,
`New.Rows.kernelVector`, `New.Rows.kernelClassSum`, `New.Rows.map_block_eq_blockGL`,
`New.Rows.places_levelModulus_false`, `New.Rows.atPlace_twistPlace_eq_one`)

### 3.3 The descent of product forms, and their denominators

*Origin:* particular to this proof: the descent to `W` of a form glued from two factors is a finite sum of products of
a theta kernel on `V″` and a theta kernel on `V°`; the glued form is integral up to a power of `M` bounded by the
shape of the weight.

*Method of the formal proof:* by 1.1 the descent of a class form at `diag(h″, h°)γ` is the conjugate kernel at that
point; moving `γ` to the datum gives the indicator of the congruence of 3.2, which is a sum over `Γ` of block
normalised indicators (3.2 (d)), and a block normalised indicator is a product of data on the two summands; the
polynomial of a Cartan product is the product of the polynomials. For the gauge, `γ⁻¹` has denominators only in the
directions of `div` and of `V°`, and a column of a tableau has distinct entries.

Let `O` be a descent pair, with a divided splitting, `s` an `a × N` matrix over `R₂`, `γ` a lattice glued for `s`, and
`b`, `b′` characters of `[U(1)]` with `b·b′ = ν_V`, the character of `V`. Let `w_s` be the matrix `s` stacked over
`ϖ·1`,
and `c_γ = χ_W(δ)/√|δ|^{r}` with `δ` the determinant of `γ` at the chosen places and `χ_W` the Hecke character attached
to the character of `W`.

(a) Prove: for `g ∈ U(W)(𝔸)`, the normalised descent of the product form of `((h″, h°), y, η)` at `g` is the complex
conjugate of `c_γ·Σ_{Y ∈ Γ} θ″(gỸ, h″)·θ°(gỸ, h°)`, where `Ỹ` is an integral lift of `Y`; `θ″` is the theta kernel of
`(W, V″)` with characters `(ν_W, b)`, the column datum of `(w_s, fix)` for the character of `R₂Q` made of the tame
part, and the polynomial of `ȳ` in the basis vectors of `W` of sign `+1`; and `θ°` is the theta kernel of `(W, V°)` with
characters `(ν_W, b′)`, the indicator of the inclusion matrix of `z` modulo `ϖ²`, and the polynomial of `η̄` in the
basis
vectors of sign `−1`.

(b) Prove: for a function `φ` on `U(V″)(𝔸_f)` with values in the weight `k⁺`, the normalised descent of the class sum,
over the classes `h″` at the level of the row stabiliser of `(w_s, fix)`, of the product forms of `((h″, h°), φ(h″), η)`
is the conjugate of `c_γ·Σ_{Y ∈ Γ} Θ″_φ(gỸ)·θ°(gỸ, h°)`, with `Θ″_φ` the class sum over `h″` of the kernels `θ″` formed
with `φ̄(h″)`.

(c) The denominator exponent of the splitting is
`e_den = Σ_τ (#a·#{columns of k⁺(τ) of height < #N} + #m·#{columns of k⁻(τ) of height < #m})`. Prove: for a prime `p`,
an embedding `ℂ → ℂ_p`, a nonzero natural number `M₀` in the product of the chosen places, and a glued lattice `γ`, the
`p`-adic gauge of the Cartan product `y·η` at the point `diag(h″, h°)γ` is at most `|M₀|_p^{−e_den}` times the gauge of
`y` at `h″` times the gauge of `η̄` at `h°` through the conjugate embedding.

*Needs:* 1.1, 3.1, 3.2; ThetaLiftChainsAndTheSeesawIdentity §1.5, §2.16, §2.17.

[ShortProof], `New/OneLift/ComparisonOperator/GluedForms.lean`
(`New.Rows.DividedSplitting.normalizedDescent_productForm`,
`New.Rows.DividedSplitting.normalizedDescent_stdClassSum_productForm`,
`New.Rows.DividedSplitting.denominatorExponent`, `New.Rows.DividedSplitting.weylGauge_cartanProduct_le`)

### 3.4 The data of the three exchanges: carrier, choices and the functions `𝖥_i`

*Origin:* definitions and conventions; (c) and (d) are particular to this proof.

*Method of the formal proof:* definitions. For (c) the tame part of the product of two characters with disjoint
supports is nontrivial exactly on the union. For (d) the vector is the image of the monomial under the Fock pairing of
the one-row weight, whose coordinates are integers after multiplication by the stated factorials.

Let `D` be the data, `1 ≤ j ≤ m`, and `ϖ = π_M`. Write `𝔪_c(ϑ) = (π_M)^c·∏_{v ∈ Q(ϑ)} v` for a tame character `ϑ` and
`c ≥ 1`.

(a) (spaces) `S` is the hermitian space with signs `+1` on `2m` and `−1` on `m` coordinates; `W♭ = I_{6m+1}`; the first
factor space `V″` is the standard definite space on the indices of `W_j`, of the padding `(I_j)⁻ ⊕ I_{3m−j}` (a
negative definite space of rank `j` and a standard definite space of rank `3m − j`) and of `W♭`, and `W′` denotes
`W_j ⊕ (I_j)⁻ ⊕ I_{3m−j} ⊕ W♭` on the same indices; the second factor space `V°` is the standard definite space on the
`r` indices of `W_j` and `t − 9m − 1 − r` further ones, so that `V_j = V″ ⊕ V°`. `O_j` is the `j`-th descent pair at the
trivial character, with diagrams `μ⁺ = k⁺`, `μ⁻ = k⁻` (ThetaLiftChainsAndTheSeesawIdentity §2.18).

(b) (characters and carrier) `χ′ = χ_M^j·ϑ`; `ν″ = μ_j⁰ϑ·υ₁^{j+⌊(t+k−1)/2⌋}`; `ν♭ = ν″/χ′`, which does not depend on
`ϑ`.
The carrier `φ°` is the theta lift to `U(S)` of the constant function `1` on the unitary group of the negative definite
space of rank `m`, with characters `υ₁^m` and `1`, trivial modulus and the polynomial `∏_τ det(y⁻_τ)^{2m}` in the `m ×
m`
blocks of variables of sign `−1`. For a character `c` of `[U(1)]`, `𝖺_c(h)` on `U(I_{3m})(𝔸_f)` is the class sum over
`U(I_m)` at full level of the theta kernel of `(I_m, I_{3m})` with characters `(c, 1)`, trivial modulus and polynomial
`1`, that is, the theta lift of the constant function `1` on `U(I_m)` to `U(I_{3m})`.
A choice `i` is a pair of a `3m × rk V″` matrix `Λ_i` modulo `ϖ²` and a class of `U(W♭)` at level `ϖ²` with a selection
of rows of a short basis of its lattice: for each infinite place `τ`, `Δ′` lists of `2m` of its `6m + 1` rows, where
`Δ′ = Δ/2 − (t + 1)/2`. For a choice `i`,
`𝖥_i(g) = ∫_{[U(S)]} φ°(x)·θ^{S,W′}[ψ_{Λ_i}, P·P♭_i](x, (g, 1, h♭_i)) dx`, `g ∈ U(W_j)(𝔸)`,
with characters `υ₁^m` and `ν♭υ₁^m`, the additive character `ψ_Λ(y) = ψ(tr(yΛ))` of matrices modulo `ϖ²`, the fixed
polynomial `P = ∏_τ det(y⁻_τ)^{e′(τ)}·∏_{h<k+j−1} det(y_{τ,h})^{μ⁺(τ,h)}` on the padded `W_j`, and `P♭_i` the product of
determinants on `W♭` that pairs the selected rows with the variables of sign `+1`. Here, with `r₊ = k + j − 1` the
number of signs `+1` of `W_j` and its basis numbered with the positive vectors first: `y⁻_τ` is the `m × m` block of the
variables in the `m` columns of sign `−1` of `S` and the `m` rows of sign `−1` of the padded `W_j` (the `j` basis
vectors of `(I_j)⁻`, then the `m − j` negative basis vectors of `W_j`); for `h < r₊`, `y_{τ,h}` is the `2m × 2m` block in
the `2m` columns of sign `+1` of `S` whose row `a` is the positive basis vector of `W_j` of number `h + a` if
`h + a < r₊` and the basis vector `a` of `I_{3m−j}` otherwise; and `e′(τ) = n_det(τ) + (r + 9m + 1) + m`, with
`n_det(τ) = Σ_{h<r₊} μ⁺(τ,h) + Δ′` the number of determinants at `τ`. The functions `𝖥_i` do not depend on any twist.

(c) Prove: if `ϑ` is a twist, `c ≥ 1`, and `ν` is a character of `[U(1)]` of weight `γ` whose tame part is `ψ·ψ_ϑ` with
`ψ` nontrivial exactly at the chosen places, then `ν` is tame for `𝔪_c(ϑ)` with weight `γ` and the character made of
`ψ·ψ_ϑ`; this applies to `χ′`. The places of `𝔪_c(ϑ)` are the chosen places and `Q(ϑ)`, and
`Nm Q(ϑ)·M^c ∈ 𝔪_c(ϑ)`.

(d) Prove: for lift data `X` (2.1) on an index set `n`, `e : {1, …, r} ↪ n` and a monomial `x^α` in `r` rows of degree
`ρ(τ)` at each `τ`, there is a vector `v` of the weight of `O_X` with integer coordinates whose conjugate has Fock
polynomial `(∏_τ ρ(τ)!/α!)·x^α` in the rows `e`, and which is fixed by the weight representation of every family
`(g_τ)` of invertible matrices, over any field of characteristic zero, whose columns `e` are those of the identity.

(e) For matrices `M_{τ,k}` of constants, the stacked determinant product is `∏_τ ∏_k det(M_{τ,k}; x_τ)`, the constant
rows stacked over the variable rows. Prove: under the substitution `x_τ ↦ c_τᵀx_τg_τᵀ` the product for the matrices
`M_{τ,k}g_τᵀ` goes to a scalar multiple of the product for `M_{τ,k}`; and if the substitution with column matrices
`diag(1_p, g_τ)` sends `F′` to a multiple of `F`, the coordinates of `F′` and `F` in their first `p` columns are related
by the Schur matrix of the weight.

*Needs:* 2.1; ThetaLiftChainsAndTheSeesawIdentity §2.1, §2.6, §2.18; DeterminantsOfThetaLiftChains §3.1;
DivisibilityOfThetaDerivatives §1.5, §1.6; OneSidedPrimeSumBoundsAndAdmissibleData §3.4.

[ShortProof], `New/OneLift/ComparisonOperator/ExchangeData.lean` (`New.Rows.carrierForm`, `New.Rows.carrierCoeff`,
`New.Rows.stackedDet`, `New.Rows.span_piM`, `New.Data.CarrierIndex`, `New.Data.FlatIndex`,
`New.Data.FirstFactorIndex`, `New.Data.SecondFactorIndex`, `New.Data.SecondFactorClasses`, `New.Data.DetIndex`,
`New.Data.ChoiceIndex`, `New.Data.untwistedDescentPair`, `New.Data.untwistedModulus`,
`New.Data.ideal_untwistedModulus_eq_span`, `New.Data.twistedChiMPow`, `New.Data.firstFactorChar`,
`New.Data.carrierChar`, `New.Data.paddedMinorProd`, `New.Data.choiceFn`, `New.Data.conjHolomorphicWeight`,
`New.Data.kernelWeight`, `New.Data.rowIndexOfNumber`, `New.Data.places_twistModulus`,
`New.Data.isTameFor_of_hasWeight`, `New.Data.isTameFor_twistedChiMPow`,
`New.Rows.exists_int_weylRep_invariant_fockPoly_eq_smul_monomial`);
`New/OneLift/ComparisonOperator/DeterminantProducts.lean` (`New.exists_det_fromCols_eq_mul_det`,
`New.Rows.twoSidedSubst`, `New.Rows.stackedDetProd`, `New.Rows.twoSidedSubst_stackedDetProd`,
`New.Rows.firstColsCoord`, `New.Rows.twoSidedSubst_firstColsCoord`);
`New/OneLift/ComparisonOperator/FirstFactors.lean` (`New.Data.normQ_mul_M_pow_mem_modulus`)

### 3.5 The polynomial map `ζ`, the datum `Ψ^add` and the series `Υ`

*Origin:* particular to this proof: the polynomial `P_V` of the lift along `W_j` is expanded in the coordinates of a
polynomial map `ζ` into the weight `μ⁺`, with explicit bounds for its size, degree and denominator.

*Method of the formal proof:* `P_V` is a product of determinants and so of weight `μ⁺` in its first columns (3.4 (e));
the squared norm of a product of determinants is bounded by the product over the determinants, each bounded through
Hadamard's inequality; the denominators come from the Gram matrix of the weight, of size bounded by the degree.

Let `D`, `j` and a tame character `ϑ` be as in 3.4, `r₊ = k + j − 1` the number of signs `+1` of `W_j`, and
`W^add = I_{3m−j} ⊕ W♭ ⊕ I_{3m}`.

(a) For a polynomial `F` in matrix variables and a weight `κ`, "`F` has weight `κ` and squared norm at most `b`" means
that `F` is the polynomial of a vector of weight `κ` whose squared norm for the invariant form of `κ` is at most `b`.
Prove: the constant `1` has weight `0` and squared norm at most `1`, and under finite products the weights add and the
bounds multiply.

(b) For a class of `U(W♭)` with selected rows (the second component of a choice) and a `(6m+1) × (6m+1)` matrix `Y`
over `E`, the constant rows `𝖼` are, for each infinite place `τ` and each column of `μ⁺(τ)` (with `Δ′` further columns
of height `r₊`, where `Δ′ = Δ/2 − (t + 1)/2` as in 3.4), a matrix with `2m` rows: for a column of height `h < r₊`,
row `a` is the basis vector of `W_j` at the positive index `h + a` if `h + a < r₊` and the basis vector `a` of
`I_{3m−j}` otherwise; for the `l`-th column of height `r₊`, the rows are the selected rows of `τ(Y)`, in the columns
of `W♭`. `P_V = ∏ det(𝖼; X z)` is the stacked determinant product, with variables `X` in the positive basis vectors
of `W_j` and `z` in `W^add`, and `ζ = ζ_{i,Y}(z)` is the vector of its coordinates of weight `μ⁺` in the columns
`X`. Prove: `P_V` is the polynomial of `ζ(z)`, and, with the short basis of the class, `P_V = Σ_l (polynomial of the l-th unit vector in the letters of sign +1)(X)·ζ_l(z)` after any renaming of
the two sets of columns.

(c) Prove: if `φ` is a ring endomorphism of `ℂ` and `|φ(τ(Y_{ab}))| ≤ M⁴`, `|φ(z_x)| ≤ M⁴` for all entries and
values, then the squared norm of `φ(ζ(z))` is at most `(M⁹)^{(12m+1)·n_det}`, with `n_det` the total number of
determinants over the infinite places.

(d) Prove: there are a degree `d ≤ (10m + 1)·n_det` and an integer `0 < H ≤ (d^d)³`, both independent of `i` and `Y`,
such
that every coordinate of `H·ζ_{i,Y}` is homogeneous of degree `d` in `z` with coefficients in every subring of `ℂ`
containing the conjugates of the entries of `Y`.

(e) The datum `Ψ^add_Λ` on matrices `z` modulo `𝔪₂(ϑ)` with columns in `W^add` is `0` unless the columns on `I_{3m−j}`
and
`W♭` are those of the identity matrix on the indices of `V″`, and is then `Σ_{g ∈ GL_{3m}(O_E/ϖ²)} ψ_Λ(z′g)`, `z′` the
columns on `I_{3m}` modulo `ϖ²`. The series `Υ_{ϑ,i}(h)`, `h ∈ U(V″)(𝔸_f)`, has the coordinates
`Υ_l = θ^{(I_j)⁻,V″}[1_{id}](1, h)·Σ_{h′} 𝖺_{χ′}(h′)·θ^{W^add,V″}[Ψ^add_{Λ_i}, ζ_l]((1, h♭_i, h′), h)`,
the class sum over `h′ ∈ U(I_{3m})` at full level, the second kernel with both characters `ν″` and the first with
characters `υ₁^j` and `ν″`, and `ζ` formed with the short basis at the class `h♭_i`.

*Needs:* 3.2, 3.4; ThetaLiftChainsAndTheSeesawIdentity §1.6, §2.2, §3.5.

[ShortProof], `New/OneLift/ComparisonOperator/LineCoordinates.lean` (`New.HasWeightNormSqLe`,
`New.HasWeightNormSqLeIf`, `New.HasWeightNormSqLe.nonneg`, `New.HasWeightNormSqLe.one`,
`New.HasWeightNormSqLe.mul`, `New.HasWeightNormSqLe.prod`, `New.HasWeightNormSqLeIf.prod`, `New.Data.AddedIndex`,
`New.Data.constantRows`, `New.Data.stackedDetProdCoords`, `New.Data.addedDatum`, `New.Data.leftSideSeries`,
`New.Data.toPoly_stackedDetProdCoords`, `New.Data.weylNormSq_comp_eval_stackedDetProdCoords_le`,
`New.Data.exists_isHomogeneousOverEntries_smul_stackedDetProdCoords`);
`New/OneLift/ComparisonOperator/FirstFactors.lean` (`New.Data.renameRowsCols_stackedDetProd_eq_sum`)

### 3.6 The first factors are integral away from the twist and small at the trivial twist

*Origin:* adapted from the published integrality of theta series with integral data (Böcherer and Schmidt (2000);
Harris, Li and Skinner (2005)) and from T. Yang (1997): here for the series `Υ` of 3.5 (e), built from three definite
theta kernels summed over the classes of two groups, with a single constant that serves every choice and every twist.

*Method of the formal proof:* the three kernels in `Υ` (that of `((I_j)⁻, V″)`, that of `(W^add, V″)`, and that of
`(I_m, I_{3m})` inside `𝖺_{χ′}`) are kernels of definite pairs, and ThetaLiftChainsAndTheSeesawIdentity §1.5 and §1.7
give for each a nonzero constant after which it is integral and has bounded conjugates. The polynomial map `ζ` enters
with the denominator and size of 3.5 (c), (d); the two class sums add only denominators that divide `n_GL`
(ThetaLiftChainsAndTheSeesawIdentity §2.10); and since the modulus contains `Nm Q(ϑ)·M^c` (3.4 (c)), the finite data
stay integral at every prime not dividing `Nm Q(ϑ)`. The constant `c″` collects these factors.

A vector `y` of weight `μ⁺` on `V″` is integral and small at `(ϑ, h)`, `h ∈ U(V″)(𝔸_f)`, if for every prime `p` not
dividing `Nm Q(ϑ)` and every embedding `ℂ → ℂ_p` the `p`-adic gauge of `y` at `h` is at most `1`, and, when `Q(ϑ) = ∅`,
every conjugate of `y` under an automorphism of `ℂ` has squared norm at most `exp(f·m·b·(log b)²)`.

Prove: for `1 ≤ j ≤ m` there is `c″ ≠ 0`, independent of `i`, `ϑ` and `h`, such that the first factor
`φ″_{ϑ,i}(h) = conj(c″·Υ_{ϑ,i}(h))` is integral and small at `(ϑ, h)` for every choice `i`, every tame character `ϑ` and
every `h`.

*Needs:* 3.4, 3.5; ThetaLiftChainsAndTheSeesawIdentity §1.4, §1.5, §1.7, §2.10; DivisibilityOfThetaDerivatives §4.10.

[ShortProof], `New/OneLift/ComparisonOperator/FirstFactors.lean` (`New.Data.IsIntegralAndSmall`,
`New.Data.exists_isIntegralAndSmall_leftSideSeries`)

## Layer 4: Three exchanges, and products span

This layer removes the twist from the theta series of the first factors. Two uses of the exchange identity express the
carrier through a class sum of twisted kernels (4.2); a third shows that a scalar multiple of that series on `U(W_j)` is
the function `𝖥_i`, in which no twist appears, the scalar being `c′_ϑ/c″` with `c″` the scale of 3.6 and `|c′_ϑ|²` equal
to a constant over the product `Γ_j(ϑ)` of Hecke values of 4.1 (4.3). Sections 4.4 to 4.6 then show that products span:
no nonzero good form on `W_j` is orthogonal to every product of an `𝖥_i` with a theta kernel of `(W_j, V°)`.

### 4.1 The pairs of the three exchanges and the product `Γ_j`

*Origin:* definitions and conventions.

*Method of the formal proof:* definitions; the conditions of a critical pair are checked from the inequalities of the
data.

Let `D` be the data and `1 ≤ j ≤ m`. The points are `z₊ = m`, `z₋ = m/2` and `z_* = 7·(m/2) + ⌊k/2⌋`. The three exchange
pairs of `j` are the critical pairs
`p_* = (μ_j⁰·υ₁^n, z_*)` with `n = j + ⌊(t − 11m − 1)/2⌋`, of weight `−(κ_j(τ) − n)` and tame part `ω^j`;
`p_± = (υ₁^{−z_±}·χ_M^{±j}, z_±)`, of weight `−z_±` at every place and tame part `ω^{±j}`.
For a twist `ϑ`,
`Γ_j(ϑ) = L_*(𝒞 ∪ Q(ϑ), (ν_*ϑ)⁻¹, z_*)·L_*(𝒞 ∪ Q(ϑ), (ν₊ϑ)⁻¹, z₊)·L_*(𝒞 ∪ Q(ϑ), (ν₋ϑ⁻¹)⁻¹, z₋)`,
with `ν_*`, `ν_±` the characters of the three pairs and `L_*` as in the Conventions. It is not divided by its value at
the trivial twist.

*Needs:* DeterminantsOfThetaLiftChains §1.1; DivisibilityOfThetaDerivatives §1.6;
OneSidedPrimeSumBoundsAndAdmissibleData
§3.3, §3.4.

[ShortProof], `New/OneLift/ComparisonOperator/ThreeExchanges.lean` (`New.Data.signPoint`, `New.Data.mainPairPoint`,
`New.Data.exchangePair`, `New.Data.heckeValueProd`)

### 4.2 The first two exchanges: the carrier as a class sum of twisted kernels

*Origin:* adapted from the Rallis inner product formula for a character at equal rank (Yamana (2014); T. Yang (1997)),
in which the functional equation turns the central value into a product of Hecke L-values at the points `1, …, e`, and
from J.-S. Li (1992), the nonvanishing and holomorphy of theta lifts of characters in the stable range: here as two
applications of the exchange identity, with the ramified data treated explicitly.

*Method of the formal proof:* (a) is the exchange identity (DeterminantsOfThetaLiftChains §3.10) for the pair
`(I_m, I_m)` with determinant data, where the side with the trivial group is the constant `1`. (b) applies the exchange
identity to `S` and the definite space of rank `3m` and then (a) to the remaining kernel of two definite spaces of rank
`m`. (c): the class sum in (b) is of full level and rapidly decreasing (3.1 (d)), and the kernel with the polynomial
`det^{2m}` in the negative variables is holomorphic.

Let `E` be a CM field with Weil data and `m = 2e > 0` even.

(a) Prove: for exponents `k(τ) ≥ 0` there is a constant `C` such that every character `α` of `[U(1)]` of weight `−k`
that
is tame for `(𝔪, χ)` has a number `γ` with `|γ|² = C/L_*(places of 𝔪, α⁻¹υ₁^e, e)` and
`γ·Σ_h θ^{I_m,I_m}_{α,α}[χ∘det, ∏_τ det(y_τ)^{k(τ)}](g, h) = 1` for all `g ∈ U(I_m)(𝔸)`, the class sum over `U(I_m)` at
full level.

(b) Prove: there is a constant `C` such that every character `c` of `[U(1)]` of weight `0` that is tame for `(𝔪, χ)` has
a
number `γ` with `|γ|² = C/(L_*(places of 𝔪, c⁻¹υ₁^m, m)·L_*(places of 𝔪, cυ₁^e, e))` and
`γ·Σ_h 𝖺_c(h)·θ^{S,I_{3m}}_{υ₁^m,c}[χ∘det, 1](x, h) = φ°(x)` for all `x ∈ U(S)(𝔸)`, the class sum over `U(I_{3m})` at
full
level, `𝖺_c` and the carrier `φ°` as in 3.4 (b).

(c) Prove: if `E` has a character of `[U(1)]` of weight `0` that is tame for some `(𝔪, χ)`, then for every integer `N`
of
`E` the carrier is continuous, left invariant under the rational points of `U(S)`, right invariant under the principal
congruence subgroup of level `N` and rapidly decreasing; and for some numbering of the basis of `S` with the positive
vectors first, it is holomorphic of weight `(0; 3m)` at every infinite place: on the real group, every left translate
of the carrier has an analytic continuation to the products `hb`, `b` invertible and triangular for that numbering.

*Needs:* 3.1, 3.4; DeterminantsOfThetaLiftChains §3.1, §3.10.

[ShortProof], `New/OneLift/ComparisonOperator/ThreeExchanges.lean`
(`New.Rows.exists_mul_stdClassSum_modKernelStdSpace_eq_one`, `New.Rows.exists_mul_stdClassSum_eq_carrierForm`,
`New.Rows.carrierForm_mem_rapidOfLevel_and_isAdelicHol`)

### 4.3 The third exchange: the twist survives only as a number

*Origin:* particular to this proof: the twist enters the theta series `Ξ^ex_{ϑ,i}` on `U(W_j)` only through a scalar.
Multiplied by `c′_ϑ`, the series becomes `𝖥_i`, which does not depend on `ϑ`, and `|c′_ϑ|²` is a fixed constant over
`Γ_j(ϑ)`, a product of powers of the norms of the places of the modulus and of squared Hecke L-values.

*Method of the formal proof:* substitute 4.2 (b) for the carrier in `𝖥_i` and exchange the integral over `[U(S)]`
against the class sum over `U(V″)` by 3.1 (b), with the additive character `ψ_Λ` made invariant by summing over
`GL_{3m}`; the three constants multiply to a number of squared modulus `C/Γ_j(ϑ)`. The left side is rewritten at the
level of a row stabiliser by 3.1 (c).

Let `D` be the data, `1 ≤ j ≤ m`. For a twist `ϑ` and a choice `i`, the left side `Ξ^ex_{ϑ,i}(g)`, `g ∈ U(W_j)(𝔸)`,
is the class sum over `h ∈ U(V″)` at full level, and over the classes `h′` of `U(I_{3m})` against the coefficients
`𝖺_{χ′}(h′)`, of the theta kernels of `(I_{3m} ⊕ W′, V″)`, where `I_{3m} ⊕ W′ = W_j ⊕ (I_j)⁻ ⊕ W^add` (3.4 (a), 3.5),
with the characters `(χ′·ν♭υ₁^m, ν″)`, the modulus `𝔪₂(ϑ)`, the datum `(x′ | x″) ↦ χ′(det x″)·ψ^inv_{Λ_i}(x″⁻¹x′)`
(`x′` the `3m` columns of `I_{3m}`, `x″` the square block of the columns of `W′`) and the polynomial `P_V` of 3.5 (b)
formed with the short basis of the class of `i`, at the points `(1, h′) ⊕ (g, 1, 1, h♭_i)` of `U(I_{3m} ⊕ W′)(𝔸)` (the
identity on the padding `(I_j)⁻ ⊕ I_{3m−j}`) and `h` of `U(V″)`; here
`ψ^inv_Λ = Σ_{g ∈ GL_{3m}(O_E/ϖ²)} ψ_Λ(·g)`.

(a) Prove: there are a constant `C` and numbers `c′_ϑ`, one for each twist `ϑ`, such that `|c′_ϑ|² = C/Γ_j(ϑ)` and
`c′_ϑ·Ξ^ex_{ϑ,i}(g) = 𝖥_i(g)` for every choice `i` and every `g ∈ U(W_j)(𝔸)`.

(b) Prove: if `Λ_i = u·w` for matrices `u`, `w` modulo `ϖ²`, then `Ξ^ex_{ϑ,i}` is the theta series on `U(W_j)` of the
series
`Υ_{ϑ,i}` of 3.5 (e): the class sum over `h ∈ U(V″)`, at the level of the row stabiliser of `w`, of the theta kernels of
`(W_j, V″)` of the `j`-th descent pair at `ϑ` with the character `ν″`, the column datum of `w`, and the vectors
`Υ_{ϑ,i}(h)` (the function `Θ″` of 3.3 (b)).

*Needs:* 3.1, 3.3, 3.4, 3.5, 4.1, 4.2.

[ShortProof], `New/OneLift/ComparisonOperator/ThreeExchanges.lean` (`New.Data.thirdExchangeLeftSide`,
`New.Data.exists_mul_thirdExchangeLeftSide_eq_choiceFn`, `New.Data.thirdExchangeLeftSide_eq_kernelClassSum`)

### 4.4 Decay of Fock matrix coefficients and sparse theta sums

*Origin:* adapted from the published estimates for the convergence of theta lifts and for theta series away from the
cusps (the term of the zero vector dominates a theta sum over a lattice without short vectors): here with explicit
constants, and with a finite datum chosen so that the lattice of the sum is sparse.

*Method of the formal proof:* integration by parts against the Gaussian gives the decay in `y` of the Heisenberg
coefficient of a homogeneous Fock vector; a mean over additive characters modulo `𝔪` replaces the theta sum by a sum
over the sublattice of matrices divisible by `𝔪`, whose nonzero terms are bounded by the decay.

(a) Prove: let `ι` be a nonempty finite set with signs `ε`, `P` a polynomial on `ℂ^ι` with `P(cx) = c^d P(x)` for real
`c`,
`v` its Fock vector, `σ ∈ U(ε)` and `0 ≠ y ∈ ℂ^ι`. For natural numbers `A ≥ d + #ι` and `n`,
`|⟨v, ϱ(y)ω(σ)v⟩| ≤ (4(A + n))^n·|y|^{−2n}·‖σ‖^{#ι+2n}·⟨v, v⟩`, with `ϱ` the Heisenberg action, `ω` the Weil
representation, `|y|` the Euclidean norm and `‖σ‖` the operator norm.

(b) Prove: for hermitian spaces `S`, `T` over `E` of ranks `n`, `n′ ≥ 1` and a natural number `N ≠ 0` in the different
of `E`, `λ₁(S)·λ₁(T)/(6N(f·n)²·n′·n) ≤ λ₁(Hom(S, T))`, where `λ₁` is the first minimum of the lattice, cut at `1`.

(c) Prove: let `S`, `T` be hermitian spaces of ranks at least `1` with characters `a`, `b` of weights `γ`, `γ′`, `g`,
`h` adelic points, `𝔪` a modulus, `c ∈ E^×` such that `c·α·z` is integral for every integral finite adele `z` that
vanishes modulo `𝔪` (`α` the self-dual idele of the Weil data), `λ` the first minimum of `Hom(S, T)` moved by
`(g, h)`, `m₀ > 0` with `m₀·|τ(c)| ≤ √(2π·Im τ(j))·λ` at every infinite place `τ`, `q` larger than the number of
complex variables of `Hom(S, T)` at the infinite places, and `Q` a polynomial homogeneous of degree `d` under real
scalings with Fock vector `v`. Then there is a function `Ψ` on matrices modulo `𝔪` such that for all real points `u`, `u′`
`|θ^{S,T}_{a,b}[Ψ, Q](gu, hu′) − ⟨v, Ω(u, u′)v⟩| ≤ (100(d + 2q)/m₀²)^q·(‖u‖·‖u′‖)^{3q}·|⟨v, v⟩|`,
`Ω` the real Weil representation of the pair with weights `(γ, γ′)` and `‖u‖` the largest operator norm at a place.

(d) (sparse sums on the data) Prove: let `V`, `V′` be hermitian spaces over `E` of ranks between `1` and `t`, with
characters of `[U(1)]` of weights `γ`, `e`, and `Q` homogeneous of degree `d ≤ b^{3/2}` under real scalings. If
`λ₁(Vg)·λ₁(V′g′) ≥ b^{−13}`, there is a function `Ψ` on matrices modulo `ϖ²` such that for all real points `h`, `h′`
`|θ^{V,V′}[Ψ, Q](gh, g′h′) − c_Q(h, h′)| ≤ b^{−20n_*}·(‖h‖·‖h′‖)^{6n_*}·|c_Q(1, 1)|`,
where `c_Q(h, h′) = ⟨v_Q, Ω(h, h′)v_Q⟩` and `n_* = 2f·t³`.

*Needs:* ThetaLiftChainsAndTheSeesawIdentity §1.6, §3.5; DivisibilityOfThetaDerivatives §1.1, §1.4, §4.1;
OneSidedPrimeSumBoundsAndAdmissibleData §3.3.

[ShortProof], `New/OneLift/ComparisonOperator/ThetaKernelEstimates.lean`
(`New.Fock.norm_fockInner_realHeisenbergOp_le`, `New.Rows.firstMinimum_mul_le_hom`,
`New.Rows.exists_norm_modKernel_sub_fockInner_le`); `New/OneLift/ComparisonOperator/ProductsSpan.lean`
(`New.Data.exists_datum_norm_modKernel_sub_polyMatrixCoeff_le`)

### 4.5 The isolation estimate

*Origin:* adapted from the published bounds for integrals of matrix coefficients of holomorphic discrete series with
a large gap (Harish-Chandra's integrability, with the basic function as a quotient of products of minors): here a
mean over the peaks of a holomorphic form that isolates the value at `1` of a bounded function.

*Method of the formal proof:* the integral of `|m_{u′}|·‖h‖^{6n_*}` is compared with `∫|m_u|²` through the explicit
formula for the minors on the Cartan decomposition; at a peak `x` of `F` the reproducing formula for holomorphic
functions of weight `u` writes `F(x)·K(1)` as the weighted integral, which vanishes, so `K₀(1)` is bounded by the error
`δ` times the first integral divided by `|F(x)|`, at least half the supremum.

Let `D` be the data, `n_* = 2f·t³`, `s` signs on `n` indices with `1 ≤ n ≤ t`, and an order that puts the signs `+1`
first. A weight `u = (u_τ)` is admissible here if each `u_τ` is dominant within each sign block and its entries at the
signs `−1` exceed those at the signs `+1` by at least `300n_*`. The basic holomorphic function on the real group
`G_∞ = ∏_τ U(diag s)` is the model function `m_u = m^hol_u` of HolomorphicDiscreteSeriesOfUnitaryGroups §6.3 for that
order, `m_u(h) = ∏_τ m^hol_{u_τ}(h_τ)`, each factor a quotient of principal minors of weight `u_τ`; `‖h‖` is the
largest operator norm at a place, and a bounded function `F` has a peak at `g` if `|F(g)| > sup|F|/2`.

(a) Prove: for admissible `u`, `u′` with `|u_τ(i)| ≤ 5b`: `∫_{G_∞}|m_u|² > 0`, the function `|m_{u′}(h)|·‖h‖^{6n_*}` is
integrable, and `∫_{G_∞}|m_{u′}(h)|·‖h‖^{6n_*} dh ≤ b^{n_*}·∫_{G_∞}|m_u|²`.

(b) Prove: let `u`, `u′` be as in (a), `F` a continuous function on the adelic group that is holomorphic of weight `u`
in the archimedean variable and has a peak, and `K₀` a bounded function on `G_∞`. Suppose that for every peak `x` of
`F` there is a function `K` on `G_∞`, holomorphic of weight `u − u′`, with `|K(h) − K₀(h)| ≤ δ·‖h‖^{6n_*}` for all `h`
and
`∫_{G_∞} conj(F(xh))·K(h)·m_{u′}(h) dh = 0`. Then `|K₀(1)| ≤ (4b^{n_*} + 1)·δ`.

*Needs:* OneSidedPrimeSumBoundsAndAdmissibleData §3.3; HolomorphicDiscreteSeriesOfUnitaryGroups §§4.1, 5.4, 5.5, 6.3, 6.4 (holomorphic functions of a weight on the real
group `G_∞ = ∏_τ U(diag s)` of signs `s` on `n ≥ 1` indices, for an injective order that puts the signs `+1` first: a
function is holomorphic of weight `u` if it extends to a function of tuples of matrices, analytic at the products of
group elements with invertible triangular matrices, that takes the character of weight `u` of the triangular matrix as
a factor; if each `u_τ` decreases weakly within each block of equal signs, the product `m_u` of the quotients of
principal minors of the weights `u_τ` is holomorphic of weight `u`, and every `F` holomorphic of weight `u` with
`F·conj(m_u)` integrable has `∫ F·conj(m_u) = F(1)·∫|m_u|²`; if moreover the entries of `u_τ` at the signs `−1` exceed
those at the signs `+1` by more than `500n³ + A + n + 1`, the quotient of minors of weight `u_τ` is the discrete series
coefficient `c_λ` of `2λ = 2u_τ + 2ρ`, a parameter of gap `500n³ + A`; for a parameter of gap `h` and `c ≤ h`,
`|c_λ(g)| ≤ (2/‖g‖)^c` in the operator norm; and for a parameter of gap `500n³ + B` with `|2λ_a| ≤ L` and `c > 8n²`,
the function `deg_λ·(2/‖g‖)^c` is integrable on `U(diag s)` with integral at most `8·(2000(n + L + 1)⁶)^{2n²}·2^c`,
where `deg_λ > 0` is the inverse of `∫|c_λ|²`).

[ShortProof], `New/OneLift/ComparisonOperator/ThetaKernelEstimates.lean`
(`New.Data.integral_norm_holMinorsPi_mul_pow_le`, `New.Data.norm_apply_one_le_of_forall_isPeak`)

### 4.6 Products span

*Origin:* adapted from the basis problem, whether theta series generate a given space of modular forms (Eichler (1973);
Waldspurger (1978/79); Böcherer (1989)), and from J.-S. Li (1992): here the products of the functions `𝖥_i`, which do
not depend on the twist, with the theta kernels of `(W_j, V°)` leave no nonzero good form on `U(W_j)` orthogonal to
all of them.

*Method of the formal proof:* suppose `y ≠ 0`; its peaks are not deep in a cusp. Four steps. (1) The integral `𝖥^g` of
the carrier times a kernel on `(S, W̃)` times a basic function over the real group of `S` is a combination of the
`𝖥_i`. (2) For every combination `𝖥` of the `𝖥_i`, the integral of `y·𝖥·m_{u°}` over the real group at any point is
zero, `u°` the weight on `W_j` of the kernels of `(W_j, V°)`.
(3) At every peak `g`, `𝖥^g(gh)` is close to `𝖥⁰(h)` for one bounded `𝖥⁰` with `𝖥⁰(1) ≠ 0`, by the sparse sums of 4.4 at
a peak of the carrier. (4) The isolation estimate 4.5 makes `𝖥⁰(1)` too small.

Let `D` be the data and `1 ≤ j ≤ m`. For a function `ζ` from the classes of `U(V°)` at principal level `ϖ²` to the
weight
`μ⁻`, the pairing `⟨ζ, θ°(g, ·)⟩` is
`Σ_c θ^{W_j,V°}[1_{incl}, polynomial of conj ζ(c) in the negative basis vectors](g, c)`,
the sum over the classes, with the indicator of the inclusion matrix of `W_j` in `V°` modulo `ϖ²`; the kernels
`θ^{W_j,V°}` are taken with the characters `(ν_W, υ₁^{m/2−j})`, `ν_W` the character of `W_j` in the untwisted pair
`O_j`.

(a) Prove: the carrier has a peak `g₁` with `λ₁(S g₁) ≥ (5b^{3/2})^{−1/2}`.

(b) Prove: for every `g₁ ∈ U(S)(𝔸)` and every function `Ψ` on matrices modulo `ϖ²`, there are coefficients `c_i` with
`Σ_i c_i 𝖥_i(g) = ∫_{G_∞(S)} φ°(g₁h)·θ^{S,W̃}[Ψ, P](g₁h, (g, 1))·m_{u₁}(h) dh` for all `g ∈ U(W_j)(𝔸)`, where `W̃` is
the padded
`W_j`, `P` the polynomial of 3.4 (b), `u₁ = (−Δ′; 6m + 1)` at every `τ` (the entry `−Δ′` at the signs `+1` of `S`,
`6m + 1` at the signs `−1`), and the kernel `θ^{S,W̃}` is taken with the characters `(υ₁^m, ν♭υ₁^m)`.

(c) Prove: there is a bounded function `𝖥⁰` on the real group of `W_j` with `𝖥⁰(1) ≠ 0` such that for every adelic `g`
with
`λ₁(W_j g) ≥ (5b^{24})^{−1/2}` some combination `𝖥` of the `𝖥_i` has
`|𝖥(gh) − 𝖥⁰(h)| ≤ 2b^{−19n_*}·|𝖥⁰(1)|·‖h‖^{6n_*}` for all real `h`.

(d) (products span) Prove: if `y ∈ 𝒢(W_j)` satisfies `∫_{[U(W_j)]} y(g)·𝖥_i(g)·⟨ζ, θ°(g, ·)⟩ dg = 0` for every choice
`i` and
every `ζ`, then `y = 0`.

*Needs:* 3.4, 4.2, 4.4, 4.5; ThetaLiftChainsAndTheSeesawIdentity §2.7, §3.5;
SiegelWeilAndRallisFormulasOnUnitaryGroups §4.6 (the reproducing formula: at each point, the integral over the real
group of a rapidly decreasing automorphic function of a level against a holomorphic discrete series coefficient is a
combination, with coefficients that do not depend on the function, of its integrals against theta kernels to a definite
space of rank more than twice the source rank); HolomorphicDiscreteSeriesOfUnitaryGroups §6.4 (a bounded nonzero
function, in particular a nonzero rapidly decreasing form of a level, has a peak, a point where its absolute value
exceeds half its supremum; let `F` be a function on the adelic unitary group of a hermitian space of signs `s` that is
left invariant under the rational points, right invariant under the principal level of an integer `p` of `E` with
`p̄ = −p` whose imaginary part at every infinite place is positive and at most `A′`, `A′ ≥ 1`, and holomorphic at every
adelic translate, for an order that puts the signs `+1` first, of a weight `u` with `u_τ(i) + 1 ≤ u_τ(j)` whenever
`s_i = +1` and `s_j = −1` and with entries of absolute value at most `A`, `A ≥ 2`; then at every peak `g` of `F` the
first minimum of the lattice moved by `g`, the length of its shortest nonzero vector cut off at `1`, is at least
`(A·A′)^{−1/2}`, so the peaks are not deep in a cusp).

[ShortProof], `New/OneLift/ComparisonOperator/ProductsSpan.lean` (`New.Data.exists_isPeak_carrierForm`,
`New.Data.exists_sum_choiceFn_eq_integral`, `New.Data.integral_mul_sum_choiceFn_eq_zero`,
`New.Data.exists_choiceFn_approx`, `New.Data.thetaKernelPairing`,
`New.Data.eq_zero_of_integral_choiceFn_thetaKernelPairing`)

## Layer 5: Periods of false lifts

Three operators vanish on a false lift on the definite space `V = I_n` of a descent pair: the descent to `W`, the
hyperplane sums at the chosen places, and the Hecke polynomial of one split place at its test value. From this the
layer derives the vanishing of all its theta descents, to `W` for every datum that is the vacuum off the level (5.1) and
then to `W ⊕ ℍ^N` for `N` hyperbolic planes (5.2, 5.3), and from these the vanishing of its periods against theta
kernels of `(W, I_l)` over the second summand of a splitting `I_n = I_N ⊕ I_l` (5.4). Layer 7 uses the periods to show
that the glued forms are orthogonal to the false lifts.

### 5.1 The bottom of the tower: from the block datum to all data

*Origin:* particular to this proof: a form on a definite group whose descents with the block datum vanish, and which
the hyperplane sums at the chosen places annihilate, has vanishing descents for all data unramified off the level.

*Method of the formal proof:* for (b), WeilRepresentationsOnBanachSpacesOfData §8.10 (a) reduces the claim to data
`v_P ⊗ Ψ ⊗ vac`, and, as in §5.3 (a) there, `Ψ` may be taken to be the indicator of a coset of `i!` times the integral
matrices, `i` large. Two cases, according to the centre `x` of the coset: if `x` has an integral block ratio at every
level place, averaging over the level group gives a multiple of a `U(W)`-translate of the block datum, covered by the
hypothesis; if not, the hyperplane sums at a place where it has none supply the vanishing. For (a), the equivariance of
the descent under the real group carries the vanishing from the polynomial of the highest vector to every polynomial.

Let `O` be a descent pair with `W` of rank `r ≥ 1` and `V = I_n`, and `S_O` the set of the level places and their
conjugates. For a hermitian space `W′`, a character `a` of `[U(1)]`, and a function `Y` on `U(V)(𝔸)`, "the descents of
`Y`
to `W′` twisted by `a` vanish off `S_O`" means: for every Schwartz datum `f` on `Hom(W′, V)(𝔸)` that is the vacuum at
the
finite places outside `S_O`, the function `g ↦ ∫_{[U(V)]} θ_f(g, h)·a(det h)·Y(h) dh` on `U(W′)(𝔸)` is zero.

For a form `y ∈ 𝒜(O)`, the hyperplane sums annihilate `y` if, for every family of rows `λ_w ∈ k_w^r` at the chosen
places, not all zero, the product over the chosen places of the elements
`Σ_{s} ψ_w(det s)⁻¹·s ∈ ℂ[GL_r(k_w)]`, the sum over the invertible `s = 1 + vλ_w` with `v` any column, kills `y`. An
`n × r` matrix `x` over the completion at a level place `w` has an integral block ratio if its block `x′` of the rows of
`incl` is invertible and `x″x′⁻¹` is integral (`x″` the other rows), and `≡ 0` modulo `w` if `w` is a chosen place.

(a) Prove: if a parameter `l₀` on `W` fits `O` and the normalised descent of `Ξ ∈ 𝒜(O)` is `0`, then for every
polynomial `P` the descent to `W`, twisted by `ν_W`, of the conjugate of the matrix coefficient of `Ξ` at the highest
vector, with the datum `v_P ⊗ Ψ_bl ⊗ vac`, vanishes.

(b) Prove: let `y ∈ 𝒜(O)` and `u` a linear form on the weight. If the tame parts `ψ_w` are nontrivial at the twist
places,
the hyperplane sums annihilate `y`, and the descents of the conjugate of the coefficient `u∘y` with the data
`v_P ⊗ Ψ_bl ⊗ vac` vanish for all polynomials `P`, then the descents of that function to `W` twisted by `ν_W` vanish
off `S_O`.

*Needs:* ThetaLiftChainsAndTheSeesawIdentity §2.16, §2.17; WeilRepresentationsOnBanachSpacesOfData §§5.3, 5.4, 8.10 (vanishing of theta descents as a
predicate: for hermitian spaces `W′`, `V`, a character `a` of `[U(1)]`, a set `S` of finite places and a function `Y`
on `U(V)(𝔸)`, the descents of `Y` to `W′` twisted by `a` vanish for the data that are vacua above `S` if for every
datum `f` on `Hom(W′, V)(𝔸)` fixed by the vacuum projection at the places of `S` and their conjugates the function
`g ↦ ∫_{[U(V)]} θ_f(g, h)·a(det h)·Y(h) dh` on `U(W′)(𝔸)` is zero; if `Y` is automorphic, this passes to the right
translate of `Y` by an element that is integral at every place of `S`; and for `V` definite, `Y` automorphic and a set
`A` of finite places disjoint from its conjugate, it holds for `S` the complement of `A ∪ Ā` as soon as the descents
vanish for the data `v_P ⊗ Ψ ⊗ vac`, obtained from the vacuum by the Schrödinger operator of a Schwartz–Bruhat function
`Ψ` above `A` and the Fock vector `v_P` of a polynomial `P` at the real places).

[ShortProof], `New/OneLift/FalseLifts/BottomOfTower.lean` (`New.DescentPair.HyperplaneSumsAnnihilate`,
`New.HasIntegralBlockRatio`, `New.DescentPair.descentsVanish_of_hyperplaneSumsAnnihilate`,
`New.DescentPair.isConjDisjoint_places`, `New.DescentPair.smul_chosenGLRep_eq_apply_of_triangular`,
`New.IsSchwartzBruhat.eventually_const`);
`New/OneLift/FalseLifts/PeriodsOfFalseLifts.lean` (`New.Rows.lift_polyVector_blockDatum_eq_zero`)

### 5.2 Vanishing of descents passes to the sum with hyperbolic planes

*Origin:* adapted from the tower property of theta lifts (Rallis (1984a); for unitary groups C. Wu (2021); Ginzburg,
Jiang and Soudry (2009); Jiang and Wu (2016)): here the step from `W` to `W ⊕ ℍ^l` for a function on a definite group of
large rank killed by a Hecke polynomial at a small point. (b) follows from the trivial bound for the Hecke operators on
bounded functions, `T_{w,i}` being a sum of as many translations as its double coset has single cosets
(WeilRepresentationsOnBanachSpacesOfData §9.1 (b)).

*Method of the formal proof:* the constant term of the descent to `W ⊕ ℍ^l` along the Siegel parabolic of the planes
is a descent to `W`, which vanishes, so the zero term contributes nothing; the rest is bounded (the bound for the theta
functional minus its zero term along one plane is proved here, as part of (a), not taken from the background); the
descent inherits a Hecke equation at `w`, and its root is too small for a nonzero bounded spherical function (b).

(a) Prove: let `W` be a hermitian space of rank `r′` and `V` a positive definite hermitian space of rank `r′ + t′`,
`A` a set of finite places disjoint from its conjugate, `a` a character of `[U(1)]`, and `Y` an automorphic function on
`U(V)(𝔸)` whose descents to `W` twisted by `a`
vanish off `A ∪ Ā`. Let `w` be a split place outside `A ∪ Ā` with the base change of `a` unramified at `w̄`, and let `Y`
be
spherical at `w` and killed by the Hecke polynomial at `w` at a point `X` with `|X| = q_w^{1−t′−r′/2}`. If `W′` is the
sum of
`W` and `l` hyperbolic planes and `2r′ + 2l + 3 < r′ + t′`, then the descents of `Y` to `W′` twisted by `a·υ₁^l` vanish
off
`A ∪ Ā`.

(b) (small roots) Prove: a bounded function `F` on the adelic unitary group of a hermitian space of rank `n′` that is
spherical at a split place `w` and killed by the Hecke polynomial at `w` at a point `X` with `q_w^{n′+1}·|X| ≤ 1` is
zero.

*Needs:* 5.1; AdelicUnitaryGroupsAndAlgebraicModularForms §3.6, WeilRepresentationsOnBanachSpacesOfData §§6.9, 9.3 (the mixed model of the Weil representation for a splitting of a hermitian space
`W′` into `W` and `p` hyperbolic planes, and the transfer of the Hecke polynomial through the transposed theta lift:
the slice `φ ↦ φ[x]`, for an adelic matrix `x`, is a continuous map from the data on `Hom(W′, V)` to the data on
`Hom(W, V)`, and `φ[0]` is the zero term of `φ` along the isotropic frame; for a Levi element with components
`m ∈ GL_p(𝔸)` and `g₀ ∈ U(W)(𝔸)`, `(ω_{aυ₁^p,b}(g, h)φ)[x] = χ_V(det m)⁻¹·|det m|^{n′/2}·ω_{a,b}(g₀, h)(φ[h⁻¹xm])`, with
`n′` the rank of `V` and `χ_V(y) = b(y/ȳ)υ(y)^{−n′}`; an element `u` of the unipotent radical acts on the slices by
`(ω(u, 1)φ)[x] = c(u, x)·ϱ(y(u, x))(φ[x])` with a number `c(u, 0) = 1` and a translation `y(u, 0) = 0`; the Iwasawa
decomposition `U(W′)(𝔸) = N·M·K`, with `N` the unipotent radical, `M` the Levi elements and `K` the stabiliser of the
lattice that is unitary at the infinite places; and, for spaces `S`, `T` of ranks `n` and `m = n + k`, a split place
`w` of norm `q`, characters `a`, `b` whose base changes are unramified at `w̄`, a datum `f` on `Hom(S, T)` that is the
vacuum at `w̄`, and an automorphic function `y` of rapid decay on `U(T)(𝔸)` that is spherical at `w`, the transposed
lift `F` of `y` with the datum `f` is spherical at `w`, and the transposed lift of `H_w(X)y` is
`∏_{l<k}(1 − q^l αX)·H_w(q^k αβ⁻¹X)F` for every `X`, where `α` and `β` are the Frobenius values at `w̄` of `a` in rank
`n` and of `b` in rank `m`, the value at a uniformiser of the Hecke character of the character in that rank times
`q^{n/2}`, respectively `q^{m/2}`).

[ShortProof], `New/OneLift/FalseLifts/HyperbolicPlaneStep.lean` (`New.SiegelWeil.descentsVanish_add_planes`,
`New.SiegelWeil.eq_zero_of_heckePolyOp_eq_zero`, `New.SiegelWeil.DescentsVanish.integral_homSlice_eq_zero`,
`New.SiegelWeil.exists_norm_theta_sub_zeroTerm_le`, `New.SiegelWeil.lift_eq_zero_of_heckePolyOp_eq_zero`)

### 5.3 The tower of descents of a false lift

*Origin:* particular to this proof: the descents of a false lift vanish on the whole tower `W ⊕ ℍ^N` within the range
`2r + 2N + 3 < n`.

*Method of the formal proof:* 5.1 gives the vanishing on `W` for all data; the test value `X_*(w)` has the modulus
required by 5.2 (a), which is applied once with `N` planes.

Prove: let `O` be a descent pair with `r ≥ 1`, `l₀` a parameter on `W` that fits `O`, and suppose that the tame parts
are
nontrivial at the twist places. Let `Ξ ∈ 𝒜(O)` lie in the kernels of the normalised descent and of `H_w(X_*(w))` for
one split place `w` off the level, and let the hyperplane sums at the chosen places annihilate it (5.1). If
`2r + 2N + 3 < n`, then for every vector `ζ` of the weight the descents to `W ⊕ ℍ^N`, twisted by `ν_W·υ₁^N`, of the
conjugate of `h ↦ ⟨ζ, Ξ(h)⟩_ρ` vanish off `S_O`.

*Needs:* 1.3, 5.1, 5.2.

[ShortProof], `New/OneLift/FalseLifts/PeriodsOfFalseLifts.lean` (`New.Rows.descentsVanish_hyperbolicSum`)

### 5.4 Periods of false lifts over a block vanish

*Origin:* adapted from the published principle that theta periods over a subgroup vanish once the theta lifts along a
tower vanish (C. Wu (2021); Ginzburg, Jiang and Soudry (2009)): here for a form on a definite `U(I_N ⊕ I_l)`, with
periods over `U(I_l)` against theta kernels of `(W, I_l)` written as class sums.

*Method of the formal proof:* the product of the kernel of `(W, I_l)` with the kernel of `(W, I_N)` at a fixed point is
a kernel of `(W, I_n)` restricted to the block; a Fourier coefficient of the descent to `W ⊕ ℍ^N` along the planes, with
the datum varied, isolates the period over the block `I_l`, which therefore vanishes by 5.3.

Let `O`, `l₀`, `Ξ` and `w` be as in 5.3, and let `ε : N ⊔ l ≃ n` split `I_n = I_N ⊕ I_l` with `2r + 2#N + 3 < n`.

(a) Let `κ` be a weight on `I_l`, `C` a conjugate-linear map from the weight `κ` to the weight of `O` that is
equivariant
for the real points of `U(I_l)`, and `ϑ` a function on `U(I_l)(𝔸_f)` with values in `κ` each coordinate of which, moved
by
the real points, is a multiple of a conjugate theta kernel of `(W, I_l)` at a fixed point of `U(W)(𝔸)`, with the
character `ν_W`, some character of `I_l`, and a datum that is the vacuum off `S_O`. Prove: for `h₁ ∈ U(I_N)(𝔸_f)` and
`x`
supported at the level places, the function `h ↦ ⟨C(ϑ(h)), Ξ(diag(h₁, h)x)⟩_ρ` on `U(I_l)(𝔸_f)` is left invariant under
the
rational points, and its class sum vanishes at every level that fixes it.

(b) Prove: the same conclusion holds for `r = 1` and `2#N + 5 < n` when `Ξ` is a false lift at `w` for the mean `e_1`
over
`∏_{w ∈ 𝒞_O} GL_1(k_w)` and `Z = ker(normalised descent)`, provided the tame parts are nontrivial at all level places;
in that case the hyperplane sums annihilate every form in the image of `e_1`.

(c) (point forms) Prove: with `x` supported at the chosen places, `Y`, `e′` as in 1.1 (c) with the rows `e′` in `I_N`, a
modulus `𝔪` with places among the level places, a datum `Ψ` modulo `𝔪`, and a level `K` of `U(I_l)` that fixes `Ψ` and,
after conjugation by `x`, the matrices `Y_w`: the class sum over `K` of
`h ↦ ⟨(point form of (diag(h₁, h)x, Y, e′))(C(k_Ψ(g, h))), Ξ⟩` is zero, where `k_Ψ(g, h)` is the vector of the conjugate
theta kernels of `(W, I_l)` at `(g, h)` with datum `Ψ`, one for each basis polynomial of weight `κ`.

(d) (product forms) Prove: for a divided splitting of `O` (3.2) with `V° = I_l`, such that `(∏_{w ∈ 𝒞_O} w)²` is
generated by an integer of `E`, a divided lattice `γ`, `x ∈ U(I_N)(𝔸_f)`, a vector `y` of weight `k⁺`, a character
`b`, a datum `Ψ` modulo `ϖ²` and `g ∈ U(W)(𝔸)`, the class sum over `h ∈ U(I_l)` at principal level `ϖ²` of the inner
products with `Ξ` of the product forms of `((x, h), y, conj k_Ψ(g, h))`, with `k_Ψ` of weight `k⁻`, is zero.

*Needs:* 1.1, 1.3, 3.2, 5.3.

[ShortProof], `New/OneLift/FalseLifts/PeriodsOfFalseLifts.lean`
(`New.Rows.integral_conj_pairTheta_mul_algFormCoeff_eq_zero`, `New.Rows.stdClassSum_gramForm_eq_zero`,
`New.Rows.stdClassSum_gramForm_eq_zero_of_rank_one`, `New.Rows.hyperplaneSum_apply_eq_zero_of_rank_one`,
`New.Rows.stdClassSum_period_eq_zero`, `New.Rows.DividedSplitting.stdClassSum_inner_productForm_eq_zero`);
`Lib/Weil/Periods/DescentVanishing.lean` (`New.SiegelWeil.integral_blockEmb_eq_zero_of_descentsVanish`)

## Layer 6: Heights of Hecke values

The squared norm of the lift of a main pair is integral up to an explicit denominator and, as a function of the twist,
is given by one group-ring element at each modulus. Its conjugates at the trivial twist have the size `Σ_τ s_∞(κ(τ))` of
the derivatives it is made of. At a prime `ℓ`, a test form pairs with the twisted lift with small valuation, and a
bound for the denominator of the projection to the line of the lift then bounds the valuation of the twisted squared
norm from above. Together these give the height of the inverse ratio of a main pair along a regular family of
twists, `6β_tot − h_dir`: this is where the cost `h_dir` of one direction enters the lower bound. The product `Γ_j` of
Layer 4 is a product of such ratios.

### 6.1 Denominators of the lift, and one group-ring element for all twists

*Origin:* adapted from the integral group-ring elements that interpolate twisted Hecke L-values
(Katz (1978); as theta elements, Bertolini and Darmon (1996), Chida and Hsieh (2018)): here only the side of the squared
norms of theta lifts from `U(1)`. The integral measures of (a) are given by elements of the group ring (Mathlib's
`MonoidAlgebra`) over the class group of `U(1)` at the tame level, with the presentation by points of `U(1)(𝔸)` used by
[ShortProof] expressed as a theorem on them.

*Method of the formal proof:* the lift is a finite sum of values of the theta kernel of a point datum, whose jets are
integral away from the modulus after multiplication by `n_ν` (ThetaLiftChainsAndTheSeesawIdentity §1.5). Expanding
`‖φ‖²` over the classes of `U(1)` and the units at the modulus gives a double sum of values of the tame character times
pairings that depend on the modulus only; the stabiliser orders divide `n_GL`.

*Proof route:* (a) A point `u ∈ U(1)(𝔸)` has a class `[u] ∈ Cl_Q`, and `ϑ′(u) = ϑ′([u])` for every tame `ϑ′` with
`Q(ϑ′) = Q`. By `MonoidAlgebra.lift_single` and additivity, `Σ_a c_a·ϑ′(u_a) = ϑ′(Σ_a c_a[u_a])`, so a presentation
by points gives `Θ = Σ_a c_a[u_a] ∈ R_Q[Cl_Q]`; conversely `Θ = Σ_g a_g[g]` is presented by points `u_g` in the classes
`g` with the coefficients `a_g`.

Let `D` be the data, `p = (ν, z)` a critical pair with `z ≥ 2`, `ϑ` a tame character, and the notation of 2.5.

(a) Let `Q = Q(ϑ)`. The class group of `U(1)` at the tame level `Q` is the quotient `Cl_Q` of `[U(1)]` by the image of
the norm-one ideles that are integral at every finite place and `≡ 1` modulo every place of `Q`, the class group of
level `S = Q` of IdelicReciprocityCountsAndCyclotomicClassGroups §7.1; it is a finite abelian group (§7.1 (b) there).
SelmerBoundsForAnticyclotomicTwists §2.3 writes the same group with finite ideles. A tame character `ϑ′` with
`Q(ϑ′) = Q` has weight `0` and tame part trivial off `Q` (OneSidedPrimeSumBoundsAndAdmissibleData §3.4), so it factors
through `Cl_Q` (IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (d)). `R_Q` is the ring of the
`c ∈ ℂ` with `|j(c)| ≤ 1` for every prime `l` not dividing `Nm Q` and every ring homomorphism `j : ℂ → ℂ_l`, and
`R_Q[Cl_Q]` is its group ring over `Cl_Q` (Mathlib `MonoidAlgebra R_Q Cl_Q`), on which a character `ϑ′` of `Cl_Q` is
evaluated by its `R_Q`-linear extension, `ϑ′(Σ_g a_g[g]) = Σ_g a_g·ϑ′(g)` (Mathlib `MonoidAlgebra.lift`). A function
`F` of the tame characters is an *integral measure at the modulus `Q`* if there is `Θ ∈ R_Q[Cl_Q]` with `F(ϑ′) = ϑ′(Θ)`
for every tame character `ϑ′` with `Q(ϑ′) = Q`. Prove the presentation: `F` is an integral measure at `Q` exactly when
there are finitely many points `u_a ∈ U(1)(𝔸)` and numbers `c_a ∈ R_Q` such that `F(ϑ′) = Σ_a c_a·ϑ′(u_a)` for every
tame character `ϑ′` with `Q(ϑ′) = Q`. This presentation is a theorem, not a second definition. Prove: if `F` is an
integral measure at `Q`, so is `ϑ′ ↦ |F(ϑ′)|²`.

The name *integral measure* is this roadmap's: it is a measure on the finite group `Cl_Q` with values in `R_Q`, read on
the tame characters with one set of places `Q`. These are all the characters of `Cl_Q`, the set `Q` being part of the
datum of a tame character, and the characters of a finite abelian group separate the elements of its complex group ring,
so `Θ` is determined by `F`; no compatibility between different `Q` is asked. It is not a `p`-adic measure in the sense
of Katz (1978), a bounded measure on a Galois group of conductor `p^∞` times a fixed ideal that interpolates critical
Hecke L-values (AutomorphicPadicLFunctionsPartII §8.5 (Critical Hecke-value interpolation over totally imaginary
fields)), and no comparison with such a measure is stated.

(b) Prove: `φ_{p,ϑ}(h) = Σ_c k_{p,ϑ}(g_c, h)`, where `k_{p,ϑ}(g, h)` is the vector of the jets, with variables scaled by
`π_M·t₀`, of the theta function at `(g, h)` of the point datum (the vacuum scaled by `v₀^{2z}` off the level places; at
the level places the indicator of the columns that reduce to the fixed basis vector at the chosen places and have
entry `1` in that position at `Q(ϑ)`), and `c` runs over the pairs of a class of `U(1)(E)\U(1)(𝔸_f)/J` and a family of
units of the residue fields at `Q(ϑ)`, with `g_c` the representative times an integral lift of the inverse family.

(c) Prove: for a prime `l` not dividing `Nm Q(ϑ)` and an embedding `j : ℂ → ℂ_l`, `n_ν·φ_{p,ϑ}` is integral at `j`; the
integral algebraic part `n_L·L^alg(p, 1)` at the trivial twist is integral at every `ι`; and
`ϑ′ ↦ n_L·L^alg(p, ϑ′)` is an integral measure at `Q(ϑ)` for every `ϑ`.

*Needs:* 2.1, 2.5; ThetaLiftChainsAndTheSeesawIdentity §1.5, §1.7, §2.10; DivisibilityOfThetaDerivatives §4.6, §4.10;
OneSidedPrimeSumBoundsAndAdmissibleData §3.4 (tame characters); IdelicReciprocityCountsAndCyclotomicClassGroups
§7.1 (b), (d) (the class group of `U(1)` of level `Q` and its characters); Mathlib (`MonoidAlgebra`,
`MonoidAlgebra.lift`, `MonoidAlgebra.lift_single`).

[ShortProof], `New/OneLift/HeckeValues/AlgebraicPartIntegrality.lean` (`New.Data.TameChar.IsIntegralMeasure`,
`New.Data.TameChar.IsIntegralMeasure.norm_sq`, `New.Data.CriticalPair.pointDatum`,
`New.Data.CriticalPair.pointKernel`, `New.Data.CriticalPair.trivialLift_apply`,
`New.Data.CriticalPair.weylGauge_denomBound_smul_pointKernel_le_one`,
`New.Data.CriticalPair.denomBound_smul_trivialLift_mem_integralForms`,
`New.Data.CriticalPair.integralAlgebraicPart_mem_integralAway`,
`New.Data.CriticalPair.norm_integralAlgebraicPart_one_le_one`, `New.Data.CriticalPair.TrivialLiftIndex`,
`New.Data.CriticalPair.liftPoint`, `New.Data.CriticalPair.kernelPairing`,
`New.Data.CriticalPair.norm_sq_trivialLift_eq_sum`,
`New.Data.CriticalPair.isIntegralMeasure_integralAlgebraicPart`)

### 6.2 Sizes of the conjugates and the height of the untwisted squared norm

*Origin:* adapted from Shimura's algebraicity and reciprocity for critical Hecke L-values of CM fields, read on the
squared norm of a theta lift: here with the size `Σ_τ s_∞(c(τ) − z)` of the derivatives and explicit errors.

*Method of the formal proof:* by 2.4 a conjugate of `‖φ‖²` under `Aut(ℂ/K)` is a multiple, of explicit modulus, of the
squared norm of the lift of the conjugate character; by 2.3 that is an L-value, between `ζ(2)^{−f}` and `ζ(2)^{f}`
in absolute value at `z ≥ 2`, times factorials and powers of the scales, which assemble to
`Σ_τ (log ρ(τ)! + ρ(τ)·log(M/Ω))`. For the height, the denominator `n_ν` and the size combine, and a main pair has row
lengths within `x^{42}` of `κ(τ)`.

Let `s_∞(i) = log i! + i·log(M/Ω)` (OneSidedPrimeSumBoundsAndAdmissibleData §4.1).

(a) Prove: for every index set `n` and every automorphism `σ` of `ℂ` over `K` there is a constant `c` such that for
every
critical pair `p = (ν, z)` with `#n = 2z ≥ 4`, `ν` of weight `−c_p`, there is a real `r` with `−4f ≤ r`, with `r ≤ 4f`
if `p`
has empty row, and `log|σ(‖φ_{p,1}‖²)| = c + r + Σ_τ s_∞(c_p(τ) − z)`.

(b) Prove: for a pair `p` with empty row, `|σ(n_L·L^alg(p, 1))| ≤ exp(x^{34})` for every automorphism `σ` of `ℂ`.

(c) Prove: for every index set `n` with `#n` even and `4 ≤ #n ≤ t`, and every character `μ` of `[U(1)]` of weight `0`
with
tame part `ψ` trivial off the chosen places, there is a critical pair `p = (ν, z)` with empty row on `n`, tame part `ψ`
and
`ν·υ₁^{#n/2} = μ`.

(d) Prove: for a main pair `p` for `j`, `κ(τ) ≤ c_p(τ) − z ≤ κ(τ) + x^{42}` at every `τ`; and the constant family
`ι ↦ ‖φ_{p,1}‖²` has height at most `β_tot − Σ_τ s_∞(κ(τ))`.

*Needs:* 2.3, 2.4, 2.5, 6.1; DeterminantsOfThetaLiftChains §1.1; OneSidedPrimeSumBoundsAndAdmissibleData §1.2, §3.3,
§4.1; DivisibilityOfThetaDerivatives §1.6.

[ShortProof], `New/OneLift/HeckeValues/AlgebraicPartSize.lean`
(`New.Data.CriticalPair.exists_log_norm_map_norm_sq_trivialLift_eq_add_sum_jetSize`,
`New.Data.CriticalPair.norm_map_integralAlgebraicPart_le`, `New.Data.exists_hasEmptyRow`,
`New.Data.CriticalPair.HasEmptyRow.hasLiftRank`, `New.Data.CriticalPair.IsMainPair.negWeight_sub_z_mem_Icc`,
`New.Data.heightLe_norm_trivialLift_sq`)

### 6.3 The central action, and the denominator of products of projections to the line of a lift

*Origin:* particular to this proof: a bound for the denominator of the projection to the line of a lift from `U(1)`
(1.4) bounds the `ι`-adic absolute value of the inner product of the projections of two test forms, at the cost of the
class number of `U(1)`.

*Method of the formal proof:* the finite adelic `U(1)` acts on forms through the centre; twisted by the character of
`V` this action fixes the lift, permutes the kernel forms and commutes with the Hecke polynomials, so it preserves
test forms. The inner product of the projections of `Ξ`, `Ξ′` to the line is `⟨Ξ, φ⟩⟨φ, Ξ′⟩/‖φ‖²`; the operator `Λ` of
1.4
on the line is a scalar `λ` with `|ι(λ)| ≥ exp(−β)`, and `λ·pr Ξ′` paired with the mean of the translates of `Ξ` is
integral; the mean over the classes of `U(1)` costs the `ℓ`-part of the class number.

Let `X` be lift data over the field `E` of the data, with lift `φ = φ_X` and `O = O_X`.

(a) For a finite point `z` of `U(1)`, `T_z` is right translation of forms on `V` by the scalar matrix of `z`, multiplied
by the value at `z` of the character of `V`: the action of the centre of `U(V)` normalised by that character. Prove:
`⟨x, T_z y⟩ = ⟨T_{z⁻¹}x, y⟩`; `T_{z⁻¹}K_X(g) = K_X(gz)`; and `T_z φ = φ`.

(b) Prove: let `ℓ` be a prime, `ι : ℂ ≃ ℚ̄_ℓ` and `β` real. Suppose that the projection to the line `ℂφ` has denominator
at
most `β` at `ι` for `O` and the idempotent `e_1` of 1.3 (c), and that all stabilisers of the classes of
`U(1)(E)\U(1)(𝔸_f)/J_X` are trivial. Then for all test forms `Ξ`, `Ξ′` of `O` at `ℓ`,
`|ι⟨pr Ξ, pr Ξ′⟩| ≤ exp(β)·ℓ^{v_ℓ(h_X)}`, where `pr` is the orthogonal projection to `ℂφ` and `h_X` the number of those
classes, the class number of `U(1)` at the level `J_X`.

CongruencesOfTwistedThetaLifts §7.2 (e) applies (b) to the line of the lift of a main pair, which gives the second
clause of DeterminantsOfThetaLiftChains §1.3 (b).

**In standard terms.** In the notation of 8.1, with `W` of rank one and `dim ℂφ ≤ 1`, the hypothesis of (b) on the
denominator holds with `β = (len_ι(Cong_ι(ℂφ)) + v_ℓ(n_O))·log ℓ`, where `Cong_ι(ℂφ)` is the congruence module of the
line of the lift in the forms of `𝒜(O)` integral at `ι` and `n_O` is a common multiple of the orders `#Aut(h)` at the
level of `O` (8.1 (a), (c)). So, when the classes of `U(1)(E)\U(1)(𝔸_f)/J_X` have trivial stabilisers,
`|ι⟨pr Ξ, pr Ξ′⟩| ≤ ℓ^{len_ι(Cong_ι(ℂφ)) + v_ℓ(n_O) + v_ℓ(h_X)}` for all test forms `Ξ`, `Ξ′` of `O` at `ℓ`.

*Needs:* 1.2, 1.3, 1.4, 2.1, 2.2.

[ShortProof], `New/OneLift/HeckeValues/CentralAction.lean` (`New.LValueData.centralRep`,
`New.LValueData.normalizedCentralOp`, `New.LValueData.coe_centralRep_apply`,
`New.LValueData.inner_normalizedCentralOp`, `New.LValueData.normalizedCentralOp_kernelForm`,
`New.LValueData.normalizedCentralOp_trivialLift`, `New.Selmer.DenominatorLe.norm_inner_starProjection_le`)

### 6.4 A test form whose pairing with the lift has small valuation

*Origin:* adapted from the published sharpness of divisibility for values of theta functions with complex
multiplication and from congruence arguments for ratios of Petersson norms (Prasanna (2006); Coates, Liang and
Sujatha (2010), after Katz (1977)): here an integral form orthogonal to the false lifts whose pairing with the lift of
a main pair has the valuation forced on the derivatives, up to an auxiliary L-value at `2`.

*Method of the formal proof:* the index set of rank `2z` is split in four blocks. A point form (1.1) with a column
that is nonzero modulo the chosen places on a block of size `12` and a standard vector on the others is glued, by a
class sum, with the lift of a pair `q₂` with empty row on a block of rank `4`; it is integral by 6.1 and 3.3, and
orthogonal to the false lifts by 5.4 (b), (c). Its pairing with the lift is, by 1.1 (d) and 2.2, a product of a theta
value on the first blocks, whose valuation is the one forced on the derivatives because the bound of
DivisibilityOfThetaDerivatives is attained (its §5.6), and of the squared norm of the lift of `q₂ϑ`, which is the ratio
of `q₂` up to a constant. A twist of the class sum by a character of the class group keeps one term of largest
`ι`-adic absolute value.

(a) Prove: let `l` be a prime, `ι : ℂ → ℂ_l` an embedding, `S` a finite set of finite places of a CM field `E`, and `Γ ⊃
U(1)(E)`, `K` a compact open subgroup of `U(1)(𝔸_f)` containing the principal level at `S`, with finitely many classes
`Γ\U(1)(𝔸_f)/K`, all with trivial stabiliser. For every function `s` on `U(1)(𝔸_f)` there are a point `z` and a
character
`χ` of `[U(1)]` of weight `0` with tame part trivial off `S` such that
`|ι(s(1))| ≤ |ι(Σ_g χ(gz)·s(gz)/#(Γ\U(1)(𝔸_f)/K))|`, the sum over a fixed set of representatives `g` of the classes.

(b) Prove: let `1 ≤ j ≤ m`, `p` a main pair for `j`, and `q₂ = (ν₂, 2)` a pair with empty row on an index set with `4`
elements. There is `c₀ ≠ 0` with `|σ(c₀)| ≤ exp(f·m·b/k + 3x^{34})` for every automorphism `σ` of `ℂ`, such that for
every
prime `l`, every embedding `ι : ℂ → ℂ_l` and every twist `ϑ` with `Nm Q(ϑ)` prime to `l` there is a test form `Ξ` of
`O_{p,ϑ}`
at `l` with `|ι(c₀·ratio(q₂, ϑ, +1))|·l^{−S_l} ≤ |ι⟨Ξ, φ_{p,ϑ}⟩|`, where `S_l = Σ_τ s_l(κ(τ), τ)` is the sum over the
infinite
places of the local prime sums at `l` (the total `S_l` of OneSidedPrimeSumBoundsAndAdmissibleData §4.1, written `F(l)` in
CompositeThetaLiftsAndShortForms §2.1).

*Needs:* 1.1, 1.3, 2.2, 2.5, 3.3, 3.4, 5.4, 6.1, 6.2; DivisibilityOfThetaDerivatives §5.5, §5.6;
OneSidedPrimeSumBoundsAndAdmissibleData §4.1 (the local prime sums and their total);
CompositeThetaLiftsAndShortForms §2.1, §2.2.

[ShortProof], `New/OneLift/HeckeValues/TwistedValueHeights.lean` (`New.rationalU1_sup_integralU1_le_comap`,
`New.exists_norm_le_norm_twisted_classSum`, `New.Data.exists_mul_eq_norm_map_le_norm_map_mul`,
`New.Data.pointForm_mem_integralForms`, `New.Data.CriticalPair.trivialLiftClassSum`,
`New.Data.CriticalPair.trivialLiftClassSum_mem`, `New.Data.CriticalPair.smul_apply_trivialLiftClassSum`,
`New.Data.CriticalPair.kernelForm_eq_modKernelStdSpace_of_hasEmptyRow`, `New.Data.twistRow`, `New.Data.testColumn`,
`New.Data.testColumn_injective`, `New.Data.inner_pointForm_kernelForm`,
`New.Data.isTestForm_trivialLiftClassSum_pointForm`, `New.Data.exists_isTestForm_inner_kernelForm_eq`,
`New.Data.exists_root_prod_integralAlgebraicPart`, `New.Data.exists_isTestForm_le_norm_inner_trivialLift`)

### 6.5 The height of the inverse ratio of a main pair

*Origin:* particular to this proof: along a regular family of twists, the inverse ratio of twisted to untwisted
L-values of a main pair has height at most `6β_tot − h_dir`.

*Method of the formal proof:* by 2.5 the ratio is `‖φ_{p,ϑ}‖²/(Nm Q(ϑ)^{2z−1}·‖φ_{p,1}‖²)`. At `ι` above `ℓ`, with
`ϑ = θ_ι^j` and `φ = φ_{p,ϑ}`, `‖φ‖² = ⟨Ξ, φ⟩⟨φ, Ξ′⟩/⟨pr Ξ, pr Ξ′⟩` for two test forms: `Ξ` given by 6.4 (b) at `ι`,
and `Ξ′` given by 6.4 (b) at `ι` composed with complex conjugation (6.4 (b) controls the pairing with `φ` at one
embedding only). Up to a power of `Nm Q`, which costs nothing (2.6 (b)), the inverse ratio is then the product of four
families, whose heights add: the untwisted squared norm, of height `β_tot − Σ_τ s_∞(κ(τ))` (6.2 (d)); the pairing
`⟨pr Ξ, pr Ξ′⟩` of the projections to the line of the lift, of `ι`-adic absolute value at most `exp(γ(ℓ))` by the second
clause of DeterminantsOfThetaLiftChains §1.3 (b) for the denominator bound `γ` of the family, hence of height `β_tot`;
the squared inverse ratio of the ramified pair `q₂`, of height `2x₁`; and `ratio(q₂, ϑ)²/(⟨Ξ, φ⟩⟨φ, Ξ′⟩)`, of height
`2β_tot + Σ_τ s_fin(κ(τ), τ)` by 6.4 (b), because the constant `c₀` has small conjugates and
`2·Σ_ℓ S_ℓ log ℓ ≤ Σ_τ s_fin(κ(τ), τ)` over every finite set of primes. As `x₁ ≤ β_tot`, the sum is at most
`6β_tot − h_dir`.

Prove: let `θ` be a regular family of `m`-fold twists (DeterminantsOfThetaLiftChains §1.3), `1 ≤ j ≤ m`, and `p` a main
pair for `j`. Then the family `ι ↦ ratio(p, θ_ι^j, +1)⁻¹` has height at most `6β_tot − h_dir`.

*Needs:* 2.5, 2.6, 6.2, 6.4; DeterminantsOfThetaLiftChains §1.1, §1.3; OneSidedPrimeSumBoundsAndAdmissibleData
§1.2, §4.1, §4.2; CompositeThetaLiftsAndShortForms §2.2.

[ShortProof], `New/OneLift/HeckeValues/TwistedValueHeights.lean` (`New.Data.heightLe_inv_ratio`)

### 6.6 The height of the inverse of `Γ_j(θ^j)/Γ_j(1)`

*Origin:* particular to this proof: the product of Hecke values of the three exchanges is a product of `k/2` ratios of
main pairs and `5m` ratios of ramified pairs, up to a power of the norm of the modulus.

*Method of the formal proof:* by 2.6 (a) each of the three factors `L_*` of `Γ_j` is its untwisted value times a power
of
`Nm Q` and the squares of the ratios at the points `1, …, z`; the pair `p_*` at a point `z ≤ z_*` is counted as a main
pair for `j` when `7·(m/2) < z ≤ z_*` (there are `k/2` such points) and as a ramified pair for `z ≤ 7·(m/2)`, and the
pairs `p_±` at all their points are ramified. Heights add (6.5 for the main pairs, the small ratios of the family for
the ramified ones).

(a) Prove: for `1 ≤ j ≤ m` there are an integer `e ≥ 0`, finite families `(p_a)_{a ∈ A}` of main pairs for `j` with
`2·#A = k` and `(q_b)_{b ∈ B}` of ramified pairs with signs `s_b`, `#B = 5m`, all independent of the twist, such that
for
every twist `ϑ`
`Γ_j(ϑ) = Nm Q(ϑ)^e·(∏_{a ∈ A} ratio(p_a, ϑ, +1)·∏_{b ∈ B} ratio(q_b, ϑ, s_b))²·Γ_j(1)`.

(b) Prove: for a regular family `θ` of `m`-fold twists and `1 ≤ j ≤ m`, the family `ι ↦ (Γ_j(θ_ι^j)/Γ_j(1))⁻¹` has
height at
most `10m·x₁ + k·(6β_tot − h_dir)`.

*Needs:* 2.6, 4.1, 6.5; DeterminantsOfThetaLiftChains §1.1, §1.3, §1.4.

[ShortProof], `New/OneLift/HeckeValues/TwistedValueHeights.lean`
(`New.Data.isMainPair_lowerPoint_exchangePair_none`, `New.Data.isRamified_lowerPoint_exchangePair`,
`New.Data.heckeValueProd_eq_mul_prod_ratio_sq`, `New.Data.exists_heckeValueProd_eq_mul_prod_ratio`,
`New.Data.heightLe_inv_heckeValueProd_div`)

## Layer 7: The comparison operator and the cost of one lift

The first factors are glued to tuples of forms on `V°`. The adjoint of the gluing map, applied to the lift `Θ_{j,ϑ}`, is
a twist-free injective map `Θ°` divided by the number `c′_ϑ` of Layer 4 (the gluing identity), and the glued forms are
orthogonal to the false lifts. The comparison operator `U_ϑ`, an integer multiple of `glue_ϑ·glue_ϑ*`, then compares
the Gram determinant of the lift at a twist with that at the trivial twist: `vol(Θ_{j,ϑ}|𝒢(W_j))·det(pr U_ϑ)`
depends on `ϑ` only through `Γ_j(ϑ)`. Bounds for
`det(pr U_ϑ)` at `ι`, from the denominator bound of a regular family, and for the conjugates of `det(pr U_1)`, with the
height of `Γ_j` from Layer 6, give the cost of one lift.

### 7.1 Tuples of forms on `V°`, the gluing map and the slices of lifts

*Origin:* particular to this proof: forms on `V_j` built from the first factors and arbitrary forms on the
complementary block, whose pairing with a lift is the pairing of `y·𝖥_i` with the theta kernel of the block. (e) is
the global seesaw identity for the seesaw pair of `U(V″) × U(V°) ⊂ U(V_j)` and `U(W_j) ⊂ U(W_j) × U(W_j)`, in the form
it takes for the definite group `U(V″) × U(V°)` (paragraph *In standard terms* below).

*Method of the formal proof:* the splitting `V_j = V″ ⊕ V°` is a divided splitting of every descent pair `O_j(ϑ)`, and
for
each choice `i` a lattice glued for `Λ_i` exists (3.2), the same for all twists. The pairing of a lift with a glued
form is the integral of `y` against the descent of the glued form, which by 3.3 (b) is a sum over the congruence group
of products `Ξ_{ϑ,i}·θ°`; a good form is invariant under the congruence group, and 4.3 replaces `Ξ_{ϑ,i}` by
`𝖥_i/c′_ϑ` up to the scale `c″`.

*Proof route:* (e) By the definition of the adjoint and DeterminantsOfThetaLiftChains §2.1 (b),
`⟨ζ, glue_ϑ^* Θ_{j,ϑ} y⟩ = ⟨glue_ϑ ζ, Θ_{j,ϑ} y⟩ = ∫_{[U(W_j)]} conj(D(g))·y(g) dg`, with `D` the normalised
descent of `glue_ϑ ζ`; the integral converges absolutely, `y` being rapidly decreasing
(ThetaLiftChainsAndTheSeesawIdentity §2.7) and theta kernels of moderate growth
(WeilRepresentationsOnBanachSpacesOfData §6.4 (a)). The descent is linear, and `glue_ϑ ζ` is `M^{l₁}` times the sum,
over the choices `i` and the classes `c` of `U(V°)`, of the class sums of product forms of 3.3 (b) for `γ = γ_i`,
`s = Λ_i`, `φ = φ″_{ϑ,i}`, `η = ζ_i(c)` and `h° = h°_c`, with the characters `b = ν″` (4.3 (b)) and
`b′ = υ₁^{m/2−j}` (4.6), whose product is the character of `V_j`. So by 3.3 (b), 7.1 (d) and the definition of
`⟨ζ_i, θ°(g, ·)⟩` (4.6), `conj(D(g)) = M^{l₁}·Σ_i c_{γ_i}·Σ_{Y ∈ Γ} Ξ_{ϑ,i}(gỸ)·⟨ζ_i, θ°(gỸ, ·)⟩`, a finite sum,
which is exchanged with the integral. `y` is fixed by `J_M` (ThetaLiftChainsAndTheSeesawIdentity §2.7), which
contains the integral lifts `Ỹ` of the elements of `Γ`, these being `≡ 1` modulo `ϖ`; the substitution `g ↦ gỸ⁻¹`
makes the `#Γ` terms equal. The integrands are rapidly decreasing because `y` is and the other factors have moderate
growth.

Let `D` be the data, `1 ≤ j ≤ m`, `ϑ` a twist, `O_j(ϑ)` the `j`-th descent pair
(ThetaLiftChainsAndTheSeesawIdentity §2.18), and the notation of 3.4.

(a) `𝒜^⊕` is the space of tuples `ζ = (ζ_i)`, one function for each choice `i`, from the classes of `U(V°)` at principal
level `ϖ²` (all of whose stabilisers are trivial) to the weight `μ⁻`, with the inner product that is the plain sum over
choices and classes of the invariant pairings of the values. A tuple is integral at an embedding `ℂ → ℂ_l` if all its
values are (through the conjugate vector at the conjugate embedding), and `‖ζ‖²_σ` is the sum over choices and classes
of the squared norms of the `σ`-conjugates of the values.

(b) The splitting of 3.4 (a), with `fix` the inclusion of the indices of `W_j` in those of `V″`, `z` their inclusion in
those of `V°`, and `div` an embedding of the `3m` indices of `S` in those of `V″`, is a divided splitting of `O_j(ϑ)`.
For
each choice `i`, `γ_i` is a divided lattice glued for `Λ_i`, chosen independently of `ϑ`, and `J_{Λ_i}` is the level of
`U(V″)` of the row stabiliser of `Λ_i` stacked over `ϖ·1`. With `c″` and `φ″_{ϑ,i}` as in 3.6, and `l₁ = e_den` the
denominator exponent (3.3 (c)), the gluing map is
`glue_ϑ(ζ) = M^{l₁}·Σ_i Σ_{c} Σ_{h} (product form of ((h, h°_c), φ″_{ϑ,i}(h), ζ_i(c)) for γ_i)`,
`c` over the classes of `U(V°)` with representatives `h°_c` and `h` over the classes of `U(V″)` at level `J_{Λ_i}`; it
is a
linear map `𝒜^⊕ → 𝒜(O_j(ϑ))`.

(c) Prove: `⟨ζ, glue_ϑ^* φ⟩ = M^{l₁}·Σ_i Σ_c Σ_h ⟨φ″_{ϑ,i}(h)·ζ_i(c), φ(diag(h, h°_c)γ_i)⟩_ρ` for `φ ∈ 𝒜(O_j(ϑ))`.

(d) The theta series of the first factor is `Ξ_{ϑ,i}(g) = Σ_h θ″(g, h)`, the class sum at level `J_{Λ_i}` of the kernels
of
`(W_j, V″)` with the column datum of `Λ_i` stacked over `ϖ·1` and the polynomial of the conjugate of `φ″_{ϑ,i}(h)`,
that is, of `c″·Υ_{ϑ,i}(h)`. Prove: `Ξ_{ϑ,i} = c″·Ξ^ex_{ϑ,i}`, with `Ξ^ex_{ϑ,i}` the left side of the third exchange
(4.3 (b)), and there are a constant `C` and numbers `c′_ϑ` with
`|c′_ϑ|² = C/Γ_j(ϑ)` and `c′_ϑ·Ξ_{ϑ,i} = c″·𝖥_i` for all `i` and all twists `ϑ`.

(e) Prove: for `y ∈ 𝒢(W_j)` and `ζ ∈ 𝒜^⊕`, the inner product of `ζ` with `glue_ϑ^* Θ_{j,ϑ} y` is
`Σ_i M^{l₁}·c_{γ_i}·#Γ·∫_{[U(W_j)]} y(g)·Ξ_{ϑ,i}(g)·⟨ζ_i, θ°(g, ·)⟩ dg`, with `c_{γ_i}` the scalar of the lattice `γ_i`
(3.3) and `Γ` the
congruence group (3.2), both independent of `ϑ`; the integrands are rapidly decreasing.

**In standard terms.** (e) is the global seesaw identity (MetaplecticAutomorphicForms §6.15 (Global see-saw and
spectral projection)) for the seesaw pair of `U(V″) × U(V°) ⊂ U(V_j)` and `U(W_j) ⊂ U(W_j) × U(W_j)`, with the
compatible characters `b·b′ = ν_V` (WeilRepresentationsOnBanachSpacesOfData §6.3 (b)), for the datum of 3.3 (a), a sum
over `Γ` of pure tensors. As `U(V″) × U(V°)` is definite, the pairings over it are, up to the factors `d·[K₀ : K]` of
AdelicUnitaryGroupsAndAlgebraicModularForms §6.4 (b), (c), `d` the dimension of the weight and `K` the level, finite
class sums of algebraic forms, and the identity reduces to the exchange of these sums with the integral over
`[U(W_j)]`. The data are images of Schwartz–Bruhat functions, on which the kernels are constant multiples of those of
MetaplecticAutomorphicForms §5.1, and a lift by such a kernel is a constant multiple of the global theta lift of the
complex conjugate function (WeilRepresentationsOnBanachSpacesOfData §10.4 (b), §10.7 (e)).

*Needs:* 1.1, 3.2, 3.3, 3.4, 3.5, 3.6, 4.3, 4.6; ThetaLiftChainsAndTheSeesawIdentity §2.7, §2.10, §2.17, §2.18;
DeterminantsOfThetaLiftChains §2.1; WeilRepresentationsOnBanachSpacesOfData §6.4.

[ShortProof], `New/OneLift/ComparisonOperator/GluingMaps.lean` (`New.Rows.hookNumberMinus`, `New.Data.FormTuples`,
`New.Rows.IsIntegralFormTuple`, `New.Rows.formTupleNormSq`, `New.Rows.splittingV`, `New.Rows.gluingLevel`,
`New.Rows.classAut_gluingLevel_eq_bot`, `New.Rows.glueLattice`, `New.Rows.isGlued_glueLattice`,
`New.Rows.firstFactorScale`, `New.Rows.firstFactor`, `New.Rows.firstFactorPairing`,
`New.Rows.firstFactorPairing_eq_mul_thirdExchangeLeftSide`, `New.Rows.exists_mul_firstFactorPairing_eq`,
`New.Rows.twistFactor`, `New.Rows.exists_norm_twistFactor_sq_eq`, `New.Rows.twistFactor_mul_firstFactorPairing`,
`New.Rows.glue`, `New.Rows.inner_adjoint_glue`, `New.Rows.conj_normalizedDescent_glue`,
`New.Rows.inner_adjoint_glue_goodLift_eq_integral`, `New.Rows.inner_adjoint_glue_goodLift_eq_sum_integral`)

### 7.2 Integrality and size of the gluing map

*Origin:* particular to this proof: the gluing map keeps integrality away from the twist and is short at the trivial
twist.

*Method of the formal proof:* the first factors are integral and small (3.6), the Cartan product at the glued point
has denominator at most `M^{l₁}` (3.3 (c)), which the factor `M^{l₁}` repays; the stabilisers at the gluing levels are
trivial. For the size, the number of classes, the hook number of `μ⁻` and `M^{2l₁}` are bounded by `exp` of powers of
`x` and of `f·m·b·(log b)²`.

Prove, for `1 ≤ j ≤ m` and a twist `ϑ`:

(a) for a prime `l` not dividing `Nm Q(ϑ)` and an embedding `ℂ → ℂ_l`, `glue_ϑ(ζ)` is integral whenever `ζ` is;

(b) `‖glue_1(ζ)‖²_σ ≤ exp(2f·m·b·(log b)²)·‖ζ‖²_σ` for every `ζ ∈ 𝒜^⊕` and every automorphism `σ` of `ℂ`;

(c) the hook number `hk` of `μ⁻` (the squared Fock norm of its highest vector, an integer) is at most `exp(x^{999})`.

**In standard terms.** By 7.1 (b) and 3.2 (a), `μ⁻` has no column of height at least the rank of `V°`; so, by
IntegralRepresentationsOfGeneralLinearGroups §1.1 (i) and the paragraph **In standard terms** of its §2.2, `hk` is the
product, over the places, of the hook lengths of the Young diagrams of `μ⁻`. (c) does not use this value.

*Needs:* 3.3, 3.6, 7.1; ThetaLiftChainsAndTheSeesawIdentity §2.10; OneSidedPrimeSumBoundsAndAdmissibleData §3.3;
IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b) (the hook number and its bound).

[ShortProof], `New/OneLift/ComparisonOperator/GluingMaps.lean` (`New.Rows.isIntegralAndSmall_firstFactor`,
`New.Rows.weylGauge_firstFactor_le_one`, `New.Rows.weylNormSq_firstFactor_le`, `New.Rows.glue_mem_integralForms`,
`New.Rows.hookNumberMinus_le`, `New.Rows.M_pow_denominatorExponent_sq_mul_le_exp`,
`New.Rows.weylNormSq_evalForm_productForm_le`, `New.Rows.normSqAt_glue_le`)

### 7.3 The map `Θ°`, the gluing identity and orthogonality to the false lifts

*Origin:* adapted from the published use of seesaw identities to pair a lift with an integral form built from theta
series of the factors of a subgroup (Böcherer, Dummigan and Schulze-Pillot (2012); Prasanna (2006)): here for the lift
`W_j → V_j` and the subgroup `U(V″) × U(V°)`, with the twist confined to one number. (a) is the global seesaw identity
for the definite group `U(V″) × U(V°)`, written with class sums as 7.1 (e) (paragraph *In standard terms* of 7.1),
composed with the third exchange 4.3 (a) in the form 7.1 (d).

*Method of the formal proof:* (a) is 7.1 (d), (e). For (b), a false lift is killed by the hyperplane sums at the chosen
places (as every form in the image of `e₀` is), by the descent (it is orthogonal to the lifts, and the descent is the
adjoint of the lift) and by `H_w(X_*(w))`, so its periods over `U(V°)` against theta kernels of `(W_j, V°)` vanish
(5.4 (a), (d)); by 7.1 (c) the pairing of a glued form `glue_ϑ(Θ° y)` with it is a sum of such periods. (c) is "products
span" (4.6 (d)). For (d): if `c′_ϑ = 0` then `Θ° = 0` by (a), so `𝒢(W_j) = 0` by (c); but `dim 𝒢(W_j)` is the
dimension `d_T` of the target forms (SecondMomentsOfPoincareSeries §2.3 (b)), which is positive
(SecondMomentsOfPoincareSeries §5.7 (c)).

Let `c°_i = M^{l₁}·c_{γ_i}·#Γ·c″`, a nonzero number independent of the twist, and let `Θ° : 𝒢(W_j) → 𝒜^⊕` be the map
whose inner
product with a tuple `ζ` is `Σ_i c°_i·∫_{[U(W_j)]} y(g)·𝖥_i(g)·⟨ζ_i, θ°(g, ·)⟩ dg`. Prove:

(a) (gluing identity) `c′_ϑ·glue_ϑ^*∘Θ_{j,ϑ} = Θ°` on `𝒢(W_j)`, for every twist `ϑ`;

(b) for `y ∈ 𝒢(W_j)`, the form `glue_ϑ(Θ° y)` is orthogonal to the false lifts for `e₀` and the orthogonal complement of
the range of `Θ_{j,ϑ}` on `𝒢(W_j)` (1.3); more generally the periods of 5.4 (a) vanish for every false lift `Ξ` of
`O_j(ϑ)` for `e₀` and that complement, for splittings `V_j = I_N ⊕ I_l` with `r + 2#N + 3 < t`;

(c) `Θ°` is injective;

(d) `c′_ϑ ≠ 0` for every twist `ϑ`; hence `Γ_j(ϑ)/Γ_j(1) = |c′_1|²/|c′_ϑ|²` is a nonzero real number.

[ShortProof] calls (a) the seesaw identity (`New.Rows.twistFactor_smul_adjoint_glue_comp`).

*Needs:* 1.3, 4.6, 5.4, 7.1; ThetaLiftChainsAndTheSeesawIdentity §2.5, §2.7; DeterminantsOfThetaLiftChains §2.1;
SecondMomentsOfPoincareSeries §2.3 (b) (`dim 𝒢(W_j) = d_T`), §5.7 (c) (`d_T > 0`).

[ShortProof], `New/OneLift/ComparisonOperator/GluingMaps.lean` (`New.Rows.hyperplaneSum_apply_eq_zero`,
`New.Rows.normalizedDescent_eq_zero_of_mem_orthogonal`, `New.Rows.tamePart_twistPlace_ne_one`,
`New.Rows.stdClassSum_gramForm_eq_zero_of_mem_falseLiftsAt`, `New.Rows.sum_slice_eq_zero_of_mem_falseLiftsAt`,
`New.Rows.thetaKernelPairing_adjoint_glue_eq_zero`, `New.Rows.glueFactor`, `New.Rows.periodLift`,
`New.Rows.inner_periodLift`, `New.Rows.twistFactor_smul_adjoint_glue_comp`,
`New.Rows.isOrthogonalToFalseLifts_glue_periodLift`, `New.Rows.periodLift_injective`,
`New.Rows.twistFactor_ne_zero`)

### 7.4 The comparison operator

*Origin:* adapted from the published method that controls the norm of the lift of a single eigenform by means of an
integral form and a congruence denominator (Hida (1981); Böcherer, Dummigan and Schulze-Pillot (2012); X. Zhang
(2018)): here a single operator treats the whole space of lifts of the good forms at once.

*Method of the formal proof:* by 7.3 (a), `⟨Θ_ϑ y′, glue_ϑ glue_ϑ^* Θ_ϑ y⟩ = |c′_ϑ|^{−2}⟨Θ° y′, Θ° y⟩`, and `Θ°` is
injective.
A tight frame of tuples with integral conjugate values writes `hk²·glue_ϑ glue_ϑ^*` as a sum of operators of rank one
`φ ↦ ⟨glue_ϑ f_a, φ⟩·glue_ϑ f_a`, which keep integrality by 7.2 (a) because the class-sum pairing of integral forms is
integral after multiplication by `n_GL`; the size at `ϑ = 1` is 7.2 (b), (c) with the number of frame vectors.

A comparison operator for `j` is a family of endomorphisms `U_ϑ` of `𝒜(O_j(ϑ))`, one for each twist `ϑ`, such that:

1. `Γ_j(ϑ)/Γ_j(1) ≠ 0` for every `ϑ`;
2. there is an endomorphism `U°` of `𝒢(W_j)`, with `⟨y, U° y⟩ > 0` for `y ≠ 0`, such that
   `⟨Θ_{j,ϑ} y′, U_ϑ Θ_{j,ϑ} y⟩ = (Γ_j(ϑ)/Γ_j(1))·⟨y′, U° y⟩` for all `ϑ` and all `y, y′ ∈ 𝒢(W_j)`;
3. `U_ϑ` takes every lift `Θ_{j,ϑ} y` to a form orthogonal to the false lifts for `e₀` and the complement of the lifts;
4. for every prime `l` not dividing `Nm Q(ϑ)` and every embedding `ι : ℂ → ℂ_l`, `U_ϑ` preserves the forms integral at
   `ι`;
5. `‖U_1 φ‖²_σ ≤ exp(3f·m·b·(log b)²)²·‖φ‖²_σ` for every `φ` and every automorphism `σ` of `ℂ`.

(a) Prove: for every family `(δ_c)` of rational points of `U(V°)`, one for each class `c`, there are tuples
`f_a ∈ 𝒜^⊕`, `a` in a finite set, with `Σ_a ⟨f_a, ζ⟩·f_a = hk²·ζ` for all `ζ`, with the conjugate of every value
`f_a(i, c)` carried by the weight representation of `δ_c` to a vector with integer coordinates, and `‖f_a‖²_σ ≤ hk²`
for every `σ`.

(b) Prove: `U_ϑ = n_GL·hk²·glue_ϑ∘glue_ϑ^*` is a comparison operator for `j`.

*Needs:* 1.3, 7.1, 7.2, 7.3, 4.1; ThetaLiftChainsAndTheSeesawIdentity §2.10; DeterminantsOfThetaLiftChains §2.1.

[ShortProof], `New/OneLift/LiftVolumeHeight.lean` (`New.Data.IsComparisonOperator`, `New.Data.comparisonOp`,
`New.Data.heckeValueProd_div_eq`, `New.Data.adjoint_glue_goodLift`, `New.Data.inner_goodLift_comparisonOp`,
`New.Data.isOrthogonalToFalseLifts_comparisonOp`, `New.Data.TightFrameIndex`,
`New.Data.exists_frame_weightRep_eq_intCast`, `New.Data.exists_tight_frame_formTuples`,
`New.Data.comparisonOp_eq_sum`, `New.Data.comparisonOp_mem_integralForms`, `New.Data.normSqAt_comparisonOp_le`,
`New.Data.isComparisonOperator_comparisonOp`)

### 7.5 The cost of one lift

*Origin:* particular to this proof: along a regular family of twists, the ratio of the untwisted to the twisted Gram
determinant of one lift has height at most `d·k·(log b·β_tot − h_dir)`.

*Method of the formal proof:* write `vol_j(ϑ) = vol(Θ_{j,ϑ}|𝒢(W_j))`, so that `Z_j(θ) = vol_j(θ^j)`. By (a),
`vol_j(1)/vol_j(ϑ) = (Γ_j(ϑ)/Γ_j(1))^{−d}·det(pr U_ϑ)/det(pr U_1)`, used at `ϑ = θ_ι^j`. The first factor
has
height at most `d·(10m·x₁ + k(6β_tot − h_dir))` by 6.6 (b). For the second, take `H = det(pr U_1)⁻¹`: its inverse has
conjugates bounded by (c), and `det(pr U_ϑ)` has `ι`-adic absolute value at most `exp(d·r·γ(ℓ))` by (b) and the
denominator bound of the family, with `Σ_ℓ γ(ℓ) ≤ β_tot`. The sum of the three bounds is at most
`d·k·(log b·β_tot − h_dir)` by the inequalities of the data.

Let `d = dim 𝒢(W_j) = dim 𝒯`, and for a comparison operator `U` let `pr U_ϑ` be the endomorphism
`z ↦ pr(U_ϑ z)` of the range of `Θ_{j,ϑ}` on `𝒢(W_j)`, `pr` the orthogonal projection to that range.

(a) Prove: for a comparison operator `U` there is `C ≠ 0` with
`vol(Θ_{j,ϑ}|𝒢(W_j))·det(pr U_ϑ) = C·(Γ_j(ϑ)/Γ_j(1))^d` for every twist `ϑ`.

(b) Prove: let `U` be a comparison operator, `ϑ` a twist, `ι` above a prime `ℓ` not dividing `Nm Q(ϑ)`, and suppose that
the first clause of DeterminantsOfThetaLiftChains §1.3 (b) holds for `(ι, ϑ, j)` with `β`. Then
`|ι(det(pr U_ϑ))| ≤ exp(d·r·β)`.

(c) Prove: for a comparison operator `U`, `|σ(det(pr U_1))| ≤ exp(3d·f·m·b·(log b)²)` for every automorphism `σ` of `ℂ`;
and
the projection to the lifts of a form orthogonal to the false lifts has `‖pr y‖²_σ ≤ ‖y‖²_σ` at every `σ`.

(d) (the cost of one lift) Prove: for a regular family `θ` of `m`-fold twists (DeterminantsOfThetaLiftChains §1.3) and
`1 ≤ j ≤ m`, the family `ι ↦ Z_j(1)/Z_j(θ_ι)` has height at most `d·k·(log b·β_tot − h_dir)`. Here
`Z_j(θ_ι) = vol(Θ_{j,θ_ι^j}|𝒢(W_j))`: the `j`-th power of the twist is part of the definition of `Z_j`
(DeterminantsOfThetaLiftChains, Conventions), and `Z_j(1)/Z_j(θ_ι)` is the ratio of (a) at `ϑ = θ_ι^j`.

Since `β_tot = f·a·(log b)³/(m·k)`, the bound in (d) is `d·(f·a·(log b)⁴/m − k·h_dir)`, the form in which
DeterminantsOfThetaLiftChains §6.2 uses it. This is the only place where `h_dir` enters Theorem C.

*Needs:* 1.5, 6.6, 7.4; DeterminantsOfThetaLiftChains §1.3, §2.1, Conventions (`Z_j`);
OneSidedPrimeSumBoundsAndAdmissibleData §1.2, §3.3, §4.1, §4.2; SecondMomentsOfPoincareSeries §2.3.

[ShortProof], `New/OneLift/LiftVolumeHeight.lean` (`New.Data.normDet_sq_mul_det_compression`,
`New.Data.norm_map_det_le_pow`, `New.LevelPlaces.LevelForm.normSqAt_smul`,
`New.LevelPlaces.LevelForm.normSqAt_nonneg`, `New.LevelPlaces.LevelForm.normSqAt_pos`,
`New.DescentPair.exists_smul_mem_integralForms_maximal`, `New.Data.finrank_range_goodLift`,
`New.Data.range_goodLift_le_range_inf_ker`, `New.Data.normSqAt_starProjection_range_goodLift_le`,
`New.Data.liftCompression`, `New.Data.IsComparisonOperator.exists_normDet_sq_mul_det_eq`,
`New.Data.IsComparisonOperator.norm_padic_det_liftCompression_le`,
`New.Data.IsComparisonOperator.norm_map_det_liftCompression_le`, `New.Data.heightLe_liftDeterminant_ratio`)

## Layer 8: Comparison with the standard theory

The standard theory is the reference for the objects of the route that have a standard counterpart, and this layer
states how they are related. The denominator of a projection (1.4) is compared in 8.1 with the congruence module of a
subspace in the lattice of the forms integral at a prime, the congruence module of PadicFamilies §1.7 (The congruence
module of an augmentation) for an augmentation attached to the subspace, which is also that of every augmentation of a
commutative algebra of integral endomorphisms, with complex span stable under adjoints, whose eigenspace the subspace
is. The algebraic part of a pair (2.5) is compared in 8.2 with the partial Hecke L-value of the twisted character,
and with the algebraic part that the literature forms with CM periods. Two further comparisons are stated in other
places: the norm identity 2.3 (b) is a rank-one case of the Rallis inner product formula, and the formula for sharp
data on which it rests is compared with that formula in
SiegelWeilAndRallisFormulasOnUnitaryGroups §7.2 (d), (e) (paragraph *In standard terms* of 2.3); the class-sum inner
product of algebraic forms is a positive multiple of the Petersson product (Conventions). Where a supplier states the
standard object in the generality needed, it is used where it is introduced, and no comparison is needed here: the Hecke
polynomials (1.2), the group rings of the integral measures (6.1) and the model function (4.5); and 7.1 (e), with the
gluing identity 7.3 (a), is read as the seesaw identity in the paragraph *In standard terms* of 7.1. The exchange
identity of DeterminantsOfThetaLiftChains §3.10, which Layers 3 and 4 apply, is particular to the route: it is not the
first term identity of the regularised Siegel–Weil formula, and no comparison with that identity is stated. Layers 1 to
7 do not use this layer.

### 8.1 The denominator of a projection and the congruence module

*Origin:* the canonical congruence module of PadicFamilies §1.7 (The congruence module of an augmentation), taken for
an augmentation attached to a subspace of forms, with its presentation as a quotient of projections expressed as a
theorem; this roadmap's own formulation reads the denominator of 1.4 through it. [ShortProof] states no such
comparison.

*Proof route:* (a) Every class of `U(V)(E)\U(V)(𝔸_f)/K_O` has a representative whose components above `ℓ` are integral
(AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (b)); the classes are finitely many (§4.4 (b)), and a form is
determined by its values at the representatives (§6.3 (a)). The gauge is unchanged by the rational points and by the
points integral above `ℓ`, the character of `K_O` has finite order, and at a point integral above `ℓ` a vector has
gauge at most `1` exactly when its coordinates lie in `𝔬_ι` (§6.6 (a)). So `𝒜(O)_ι` is the set of the forms whose
values at the representatives have all their coordinates in `𝔬_ι`: the intersection of `𝒜(O)`, embedded by its values
at the representatives in a finite product of copies of the weight, with the product of the coordinate lattices, a
free `𝔬_ι`-module of finite rank. A finitely generated torsion-free module over a valuation ring is free; the quotient
of that free module by the intersection embeds in a complex vector space, so it is torsion-free, hence free, and the
intersection is a direct summand, free of rank `dim 𝒜(O)`, which spans `𝒜(O)` because every vector has a nonzero
multiple in the product of the coordinate lattices. The same argument applies to `𝒜(O)_ι ∩ Z` and to `𝒴_ι(Z, e)`, the
intersections of `𝒜(O)_ι` with `Z` and with the orthogonal complement of the false lifts. The false lifts for `e` and
`Z^⊥` lie in `Z^⊥`, so `𝒜(O)_ι ∩ Z ⊆ 𝒴_ι(Z, e)`, and `pr_Z` is the identity there; the images
`pr_Z(𝒴_ι(Z, e)) ⊆ pr_Z(𝒜(O)_ι)` are finitely generated and torsion-free, hence free, and they contain `𝒜(O)_ι ∩ Z`,
which spans `Z`. A form `y ∈ 𝒜(O)_ι` has `pr_Z y ∈ 𝒜(O)_ι` exactly when `y − pr_Z y ∈ 𝒜(O)_ι ∩ Z^⊥`, which gives the
isomorphism; and `len_ι` adds along a chain `𝔐 ⊆ 𝔑 ⊆ 𝔓` of free modules of the same rank, being the valuation of a
determinant, which gives the inequality. (b) Over a valuation ring every matrix has a Smith normal form, the entry of
least valuation dividing all the others: there are a basis `(φ_i)` of `pr_Z(𝒴_ι(Z, e))` and nonzero `δ_i ∈ 𝔬_ι` with
`(δ_i φ_i)` a basis of `𝒜(O)_ι ∩ Z`, and `len_ι(Den_ι(Z, e)) = −Σ_i log_ℓ|ι(δ_i)|`. An endomorphism `Λ` of `Z` makes
every `Λ(pr_Z y)`, `y ∈ 𝒴_ι(Z, e)`, integral exactly when it maps `pr_Z(𝒴_ι(Z, e))` into `𝒜(O)_ι ∩ Z`, that is, when
the `i`-th row of its matrix in the basis `(φ_i)` has its entries in `δ_i𝔬_ι`; then `det Λ ∈ (∏_i δ_i)·𝔬_ι`, and
`Λ = diag(δ_i)` attains `|ι(det Λ)| = ∏_i |ι(δ_i)|`. (c) Take `Λ = n_O·diag(δ_i)`, with `diag(δ_i)` from (b): it keeps
the projections integral, and `|ι(det Λ)| = ℓ^{−dim Z·v_ℓ(n_O) − len_ι(Den_ι(Z, e))}`, which is at least
`exp(−dim Z·r·β)` by the hypothesis. For `y ∈ 𝒴_ι(Z, e)` the form `φ = diag(δ_i)(pr_Z y)` is integral at `ι`, and for
`y′` integral at every embedding `ℂ → ℂ_ℓ`, in particular at `ι` composed with complex conjugation,
`⟨y′, Λ(pr_Z y)⟩ = n_O·⟨y′, φ⟩` lies in `𝔬_ι` by AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (f), which applies
to the level of a descent pair, defined by reductions at places no two of which are equal or conjugate, with a
character of finite order (ThetaLiftChainsAndTheSeesawIdentity §2.16; AdelicUnitaryGroupsAndAlgebraicModularForms §3.9
(c)). The bound for `Cong_ι(Z)` gives the one for `Den_ι(Z, e)` by (a). (d) As `𝒜(O)_ι` is torsion-free, its elements
killed by an ideal of `ℋ` are those of its elements that lie in the subspace of `𝒜(O)` killed by that ideal. For
`h ∈ ℋ`, `h − aug(h)` lies in `𝔭`, so the subspace killed by `𝔭` is `Z`. As `ℋ` is commutative, so is its complex
span, which contains the adjoint of every `h ∈ ℋ`: `ℋ` consists of commuting normal operators on `𝒜(O)`. Commuting
normal operators on a finite-dimensional complex vector space with a positive definite hermitian form have a common
orthonormal basis of eigenvectors, so `𝒜(O)` is the orthogonal sum of the joint eigenspaces `Z_χ` of the characters
`χ` of `ℋ` that occur, and the complex span of `ℋ`, a unital algebra of operators scalar on every `Z_χ` that separates
these characters, is the algebra of all such operators. As `ℂ` is flat over `𝔬_ι`, that span is `ℂ ⊗_{𝔬_ι} ℋ`, so
`aug` extends to a character of it, which is one of the `χ`, and `Z = Z_aug`. The projection `pr_Z` lies in the
complex span of `ℋ`, so some nonzero multiple of `pr_Z` by an element of `𝔬_ι` lies in `ℋ`, and it annihilates `𝔭`,
which acts by `0` on `Z`; so the subspace killed by `Ann_ℋ(𝔭)` lies in `ker pr_Z = Z^⊥`. Conversely, for `χ ≠ aug`
there is `h ∈ 𝔭` with `χ(h) ≠ 0`, and every `h′ ∈ Ann_ℋ(𝔭)` has `χ(h)·h′y = h′hy = 0` for `y ∈ Z_χ`; so `Z^⊥`, the sum
of the `Z_χ` with `χ ≠ aug`, is killed by `Ann_ℋ(𝔭)`. So the congruence module of PadicFamilies §1.7 is
`𝒜(O)_ι/((𝒜(O)_ι ∩ Z) ⊕ (𝒜(O)_ι ∩ Z^⊥))`, the sum being direct. For `Z ≠ 0`, `ℋ_Z` satisfies these hypotheses: it is
commutative and contains `1`, and `aug_Z` is surjective; by (a), `pr_Z(𝒜(O)_ι)` is finitely generated and
`𝒜(O)_ι ∩ Z` spans `Z`, so `δ·pr_Z` and `δ·(1 − pr_Z)` lie in `ℋ_Z` for some nonzero `δ ∈ 𝔬_ι`; hence the complex
span of `ℋ_Z` is that of `pr_Z` and `1 − pr_Z`, stable under adjoints as `pr_Z` is self-adjoint, and the space on
which every `h` acts by `aug_Z(h)` is the kernel of `δ·(1 − pr_Z)`, which is `Z`. So (d) with `ℋ = ℋ_Z` gives
`Cong_ι(Z) = 𝒜(O)_ι/((𝒜(O)_ι ∩ Z) ⊕ (𝒜(O)_ι ∩ Z^⊥))`, and the isomorphism of (a) gives its presentation.

Let `O` be a descent pair with `W` of rank `r`, `ℓ` a prime, `ι : ℂ ≃ ℚ̄_ℓ` as in 1.4, and `𝔬_ι` the ring of the
complex numbers whose image under `ι` has absolute value at most `1`, a valuation ring of `ℂ` with value group `ℓ^ℚ`,
which is not discrete. `𝒜(O)_ι` is the `𝔬_ι`-module of the forms of `𝒜(O)` integral at `ι`; by
AdelicUnitaryGroupsAndAlgebraicModularForms §8.6 (b), applied to the level formed by the elements of `K_O` on which
its character is trivial, these are the forms of `𝒜(O)` whose image under the map `φ ↦ φ_ι` of that section takes its
values in the lattice spanned over the integers of `ℂ_ℓ` by the minor-product basis of the weight, the integral
structure of the algebraic modular forms with `ℓ`-adic coefficients. For `𝔬_ι`-modules `𝔐 ⊆ 𝔑`, free of the same
finite rank, the *normalised length* `len_ι(𝔑/𝔐)` is `−log_ℓ` of the absolute value, after `ι`, of the determinant of
the matrix that expresses a basis of `𝔐` in a basis of `𝔑`; it does not depend on the bases, and it is the sum of the
`−log_ℓ|ι(δ)|` over the elementary divisors `δ` of `𝔐` in `𝔑`. For `e ∈ ℂ[G_O]` and a subspace `Z ⊂ 𝒜(O)` with
orthogonal projection `pr_Z`, `𝒴_ι(Z, e)` is the module of the forms of `𝒜(O)_ι` orthogonal to the false lifts for `e`
and `Z^⊥` (1.3 (b)). For `Z ≠ 0`, `ℋ_Z` is the `𝔬_ι`-algebra of the endomorphisms `a·pr_Z + b·(1 − pr_Z)` of `𝒜(O)`,
`a, b ∈ 𝔬_ι`, that preserve `𝒜(O)_ι`, and `aug_Z(a·pr_Z + b·(1 − pr_Z)) = a`. The *congruence module* of `Z` is
`Cong_ι(Z) = Ψ_{aug_Z}(𝒜(O)_ι)`, the congruence module of PadicFamilies §1.7 (The congruence module of an augmentation)
of the `ℋ_Z`-module `𝒜(O)_ι` at `aug_Z`, and `Cong_ι(0) = 0`. Its presentation
`Cong_ι(Z) ≅ pr_Z(𝒜(O)_ι)/(𝒜(O)_ι ∩ Z)`, induced by `pr_Z`, is part of (a) below: a theorem, not a second definition;
`len_ι(Cong_ι(Z))` is the normalised length of `pr_Z(𝒜(O)_ι)/(𝒜(O)_ι ∩ Z)`. `Den_ι(Z, e) = pr_Z(𝒴_ι(Z, e))/(𝒜(O)_ι ∩ Z)`
is the submodule of that quotient formed by the projections of the forms of `𝒴_ι(Z, e)`.
`n_O` is a positive common multiple of the orders `#Aut(h)` of the stabilisers of the classes at the level of `O`, and
`v_ℓ` is the `ℓ`-adic valuation of integers. Prove:

(a) `𝒜(O)_ι` is a free `𝔬_ι`-module of rank `dim 𝒜(O)` that spans `𝒜(O)`;
`𝒜(O)_ι ∩ Z ⊆ pr_Z(𝒴_ι(Z, e)) ⊆ pr_Z(𝒜(O)_ι)` are free of rank `dim Z`; `pr_Z` induces an isomorphism
`𝒜(O)_ι/((𝒜(O)_ι ∩ Z) ⊕ (𝒜(O)_ι ∩ Z^⊥)) ≅ pr_Z(𝒜(O)_ι)/(𝒜(O)_ι ∩ Z)`, and with (d) for `ℋ_Z` the presentation
`Cong_ι(Z) ≅ pr_Z(𝒜(O)_ι)/(𝒜(O)_ι ∩ Z)`; and `len_ι(Den_ι(Z, e)) ≤ len_ι(Cong_ι(Z))`.

(b) For a real `β`, these are equivalent: there is an endomorphism `Λ` of `Z` with `|ι(det Λ)| ≥ exp(−dim Z·r·β)` such
that `Λ(pr_Z y)` is integral at `ι` for every `y ∈ 𝒴_ι(Z, e)`; and `len_ι(Den_ι(Z, e))·log ℓ ≤ dim Z·r·β`. In
particular, if the projection to `Z` has denominator at most `β` at `ι` (1.4), then
`len_ι(Den_ι(Z, e))·log ℓ ≤ dim Z·r·β`.

(c) If `(len_ι(Den_ι(Z, e)) + dim Z·v_ℓ(n_O))·log ℓ ≤ dim Z·r·β`, in particular if
`(len_ι(Cong_ι(Z)) + dim Z·v_ℓ(n_O))·log ℓ ≤ dim Z·r·β`, then the projection to `Z` has denominator at most `β` at
`ι`.

(d) Let `ℋ` be a commutative `𝔬_ι`-subalgebra of the endomorphisms of `𝒜(O)_ι`, acting on `𝒜(O)` by extension of
scalars, whose complex span in the endomorphisms of `𝒜(O)` is stable under adjoints for the inner product of `𝒜(O)`;
let `aug : ℋ → 𝔬_ι` be a surjective homomorphism of `𝔬_ι`-algebras with kernel `𝔭`, and suppose that `Z` is the space
of the `y ∈ 𝒜(O)` with `hy = aug(h)y` for every `h ∈ ℋ`. Then the elements of `𝒜(O)_ι` killed by `𝔭` are those of
`𝒜(O)_ι ∩ Z`, those killed by `Ann_ℋ(𝔭)` are those of `𝒜(O)_ι ∩ Z^⊥`, and `Cong_ι(Z)` is the congruence module of
PadicFamilies §1.7 (The congruence module of an augmentation) of the `ℋ`-module `𝒜(O)_ι` at `aug`, the quotient of
`𝒜(O)_ι` by the sum of its submodules killed by `𝔭` and by `Ann_ℋ(𝔭)`; for `Z ≠ 0`, `ℋ_Z` and `aug_Z` satisfy these
hypotheses, so every such augmentation gives the module `Cong_ι(Z)` defined with `ℋ_Z`.

The hypothesis of (d) bears on the complex span of `ℋ`, and not on `ℋ`, which contains `𝔬_ι·1`: for `ℓ = 5` and `ι`
with `|ι(2 + i)| < 1`, `a = (2 + i)/(2 − i)` lies in `𝔬_ι` and its complex conjugate `a⁻¹` does not, so the adjoint
`a⁻¹·1` of `a·1 ∈ ℋ` does not preserve `𝒜(O)_ι`, which is free and nonzero when `aug` exists.

For `Z` the range of `Θ_{j,ϑ}` on `𝒢(W_j)` and `e = e₀`, the condition of (b) is the first clause of
DeterminantsOfThetaLiftChains §1.3 (b), the clause that 7.5 (b) uses. The denominator records only the projections of
the integral forms orthogonal to the false lifts, and the pairings of their images with the forms integral at every
embedding: it bounds `Den_ι(Z, e)`, and the implication stated here goes from a bound for `Cong_ι(Z)` to a bound for
the denominator.

The lengths that are attached to a congruence module over a discrete valuation ring (the finite-length statement of
PadicFamilies §1.7; LengthBoundsInPadicFamilies §1.7a) do not serve here, for two reasons. The base is `𝔬_ι`: as an
`𝔬_ι`-module `𝔬_ι/ℓ𝔬_ι` has infinite length, the ideals generated by the `ℓ^{1/k}` forming an infinite chain, so these
lengths are not defined; and to descend to a subfield of `ℂ` on which `ι` induces a discrete valuation, `Z` would have
to be defined over that subfield, which is not established for the range of `Θ_{j,ϑ}`, to which 7.5 (b) applies the
definition. The lattice is `𝒴_ι(Z, e)` and not `𝒜(O)_ι`: for `Z` a Hecke-stable space spanned by lifts, the
denominators are bounded with Hecke operators (CongruencesOfTwistedThetaLifts §6.8, §6.9), which act by one scalar on
each joint eigenspace of the Hecke polynomial operators, so they do not separate `Z` from `Z^⊥` inside an eigenspace
that meets both, and the bound of CongruencesOfTwistedThetaLifts §6.9 does not concern that part of `Cong_ι(Z)`. The
forms of `e𝒜(O) ∩ Z^⊥` in such an eigenspace have the Hecke polynomials of a lift, so they are false lifts (2.2 (e)),
and a form orthogonal to the false lifts has no component along them.

Check: in `ℂ²` with the standard inner product and the lattice `𝔬_ι²`, the line `Z = ℂ·(1, 1)` has
`pr_Z(𝔬_ι²) = 𝔬_ι·(1/2, 1/2)`, and `pr_Z(𝔬_ι²)/(𝔬_ι² ∩ Z) ≅ 𝔬_ι/2𝔬_ι` has normalised length `1` if `ℓ = 2` and `0`
otherwise: `(1, 1)` and `(1, −1)`, which span `Z` and `Z^⊥`, are congruent modulo `2`.

*Needs:* 1.3, 1.4; ThetaLiftChainsAndTheSeesawIdentity §2.16; DeterminantsOfThetaLiftChains §1.3;
AdelicUnitaryGroupsAndAlgebraicModularForms §3.9 (c), §4.4 (b), §6.3 (a), §6.6 (a), (b), (f), §8.6 (b); PadicFamilies
§1.7 (The congruence module of an augmentation).

### 8.2 The algebraic part and the partial Hecke L-value

*Origin:* this roadmap's own formulation: the algebraic part of 2.5 as the partial Hecke L-value of the twisted
character times a constant independent of the twist, in closed form, and the algebraicity of the products of these
L-values with that constant, the form that Shimura's algebraicity of critical values of Hecke L-functions of CM
fields, named in the origin of 2.5, takes along finite-order twists; and the comparison of that constant with the
period of the Katz–Shimura algebraicity theorem. [ShortProof] proves 2.3, 2.5 and 6.1 and states no such comparison.

*Proof route:* (a) The lift data `X` of `(p, ϑ)` (2.5 (a)) have `#n = 2z`, the chosen places `𝒞`, the twist places
`Q(ϑ)`, the row lengths `c(τ) − z` and the character `νϑ`, so 2.3 (b) with `k = z` gives
`‖φ_X‖² = C·∏_{w∈𝒞}(q_w − 1)·∏_τ (c(τ) − z)!·dim ρ_{O_{p,ϑ}}·L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)·Nm Q(ϑ)^{2z−1}`, `Nm Q(ϑ)` being the
product of the norms of the places of `Q(ϑ)` (DeterminantsOfThetaLiftChains, Conventions). Multiplying by
`|v₀^{2z}·(π_M·t₀)^j|²` and dividing by `Nm Q(ϑ)^{2z−1}` gives (a); no factor other than the L-value depends on `ϑ`. As
the L-value is not `0` (2.5 (b)), the number `A` of 2.5 (b) is determined, and it is `A_p`. (b) By 6.1 (c) and the
presentation of 6.1 (a), `n_L·L^alg(p, ϑ) = Σ_a c_a·ϑ(u_a)` with finitely many `u_a ∈ U(1)(𝔸)` and coefficients `c_a`
such that `|ι′(c_a)| ≤ 1` for every prime `l` not dividing `Nm Q(ϑ)` and every ring homomorphism `ι′ : ℂ → ℂ_l` (the
homomorphisms written `j` in 6.1; here `j` is the sum of the row lengths). A transcendental number has, for every prime
`l`, a ring homomorphism `ι′ : ℂ → ℂ_l` that sends it to an element of absolute value above `1`: send it to a
transcendental element of `ℂ_l` of absolute value above `1` and extend along a transcendence basis, `ℂ_l` being
algebraically closed of the same transcendence degree as `ℂ`. So every `c_a` is algebraic. A tame character has weight
`0` and a tame part supported on `Q(ϑ)`, so it is trivial on an open subgroup of the compact group `[U(1)]`, which has
finite index, and its values are roots of unity. Hence `n_L·L^alg(p, ϑ)` is algebraic, and it is positive by 2.5 (b). At
`ϑ = 1` it is integral at every `ι` (6.1 (c)); every embedding of a number field into `ℚ̄_ℓ` extends to an isomorphism
`ℂ ≃ ℚ̄_ℓ`, so it is an algebraic integer. By 2.5 (b) the ratio is the quotient of the values at `ϑ` and at `1`. (c) On
finite ideles `χ_p` is `x ↦ ν⁻¹(x/x̄)·|x|^z`: an algebraic Hecke character, unramified off `𝒞` and its conjugates, with
exponents `z + c(τ)` and `z − c(τ)` at the embedding of the CM type at `τ` and at its conjugate
(IdelicReciprocityCountsAndCyclotomicClassGroups §8.5 (c), for the character `ν⁻¹`, the power `z` of the idele norm and
no power of the splitting character), and with algebraic values
(IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (a)); the ideal exponent of
AutomorphicPadicLFunctionsPartII §0.1 is the opposite of that exponent. It has the sum `−2z` on every pair of
conjugate embeddings and is negative exactly on the CM type, as `c(τ) + z > 0` and `c(τ) − z ≥ 0`; so the type is
critical. At `ϑ = 1`, (b) gives `A_p·L^{𝒞}(z, ν⁻¹) ∈ ℚ̄^×`. The conductor `𝔣` of `χ_p` is
stable under conjugation, since `ν̃(x̄) = ν̃(x)⁻¹`, and `L^{𝒞}` is the Euler product without the factors at `𝒞` and at
its conjugates; so `L^{𝒞}(z, ν⁻¹)` is `L_𝔣(χ_p, 0)` times the factors `1 − χ_p(w)` at the places `w ∤ 𝔣` that lie in
`𝒞` or are conjugate to a place of `𝒞`, which are algebraic. It is not `0` (2.5 (b)); so
AutomorphicPadicLFunctionsPartII §5.8 makes `L^{𝒞}(z, ν⁻¹)/P_p` a nonzero algebraic number, and `A_p·P_p` is the
quotient of the two. The identity is (a) with `A_p` written as `(A_p·P_p)/P_p`.

Let `D` be the data and `p = (ν, z)` a critical pair with `z ≥ 2`, `ν` of weight `−c`, with the notation of 2.5
(`j = Σ_τ (c(τ) − z)`, `v₀`, `t₀`, `n_L`). The weight representation `ρ_{O_{p,ϑ}}` has the single row `c(τ) − z` at
each `τ` and does not depend on `ϑ`, and `C = vol[U(I_{2z})]·vol[U(1)]/ζ_{E⁺}(2z)` is the constant of 2.3 (b) for
`#n = 2z`. Put `A_p = n_L·|v₀|^{4z}·|π_M·t₀|^{2j}·C·∏_{w∈𝒞}(q_w − 1)·∏_τ (c(τ) − z)!·dim ρ_{O_{p,ϑ}}`, a positive real
number. Prove:

(a) `n_L·L^alg(p, ϑ) = A_p·L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)` for every tame character `ϑ`; so the number `A` of 2.5 (b) is `A_p`.

(b) For every tame character `ϑ`, `A_p·L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)` is a nonzero algebraic number, and an algebraic integer
for `ϑ = 1`; hence `ratio(p, ϑ, +1)` (DeterminantsOfThetaLiftChains §1.1) is a nonzero algebraic number.

(c) Let `χ_p = ν̃⁻¹·N^{−z}`, `N` the absolute norm of ideals, the algebraic Hecke character of `E` whose L-function at
`s = 0` is that of `ν̃⁻¹` at `z`. Its ideal exponent in the sense of AutomorphicPadicLFunctionsPartII §0.1
(`χ_p((λ)) = λ^{β−α}` for `λ ≡ 1` modulo the conductor `𝔣`) is `−(c(τ) + z)` at the embedding of the CM type of the
Weil data at `τ` and `c(τ) − z` at its conjugate; as `2 ≤ z ≤ c(τ)`, it is a critical type there, with `α = c + z` on
that CM type, written `Σ`, and `β = c − z` on the complement, so that AutomorphicPadicLFunctionsPartII §5.8 applies
with `E` in the place of both its fields `L` and `K`. Let `P_p = Ω₀^{α+β̄}/(2πi)^{|β|}` be the period of
AutomorphicPadicLFunctionsPartII §5.8 for `Σ`, for any choice of the period data that it assumes (a CM abelian variety
of type `Σ` with its `O_E`-structure, differential bases and torsion data, defined over a number field), so that
`L_𝔣(χ_p, 0)/P_p` is algebraic. Prove: `A_p·P_p` is a nonzero algebraic number, and
`n_L·L^alg(p, ϑ) = (A_p·P_p)·L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)/P_p` for every tame character `ϑ`.

So the route's algebraic part `L^alg(p, ϑ)` is `L^{𝒞∪Q(ϑ)}(z, (νϑ)⁻¹)/P_p`, the algebraic part that the literature
forms with CM periods, times the nonzero algebraic number `A_p·P_p/n_L`, which does not depend on `ϑ`; the character
`(ν̃ϑ̃)⁻¹·N^{−z}` has the type of `χ_p`, `ϑ` being of weight `0`, so `P_p` is its period too. The two have the same
ratios `ratio(p, ϑ, s)`, in which neither `A_p` nor `P_p` occurs, and both are algebraic. Integrality does not pass
from one to the other. `P_p` depends on its period data: multiplying the differential of the basis at the embedding of
`Σ` at `τ` by a nonzero algebraic number `u` multiplies `P_p` by `u^{2c(τ)}` (AutomorphicPadicLFunctionsPartII §5.1).
So for every `ι` there are period data for which the nonzero algebraic number `L^{𝒞}(z, ν⁻¹)/P_p` is not integral at
`ι`, whereas `n_L·L^alg(p, 1)` is integral at every `ι` (6.1 (c)). Layer 6 rests on the route's normalisation through
this integrality, through that of `n_L·L^alg(p, ϑ)` at the primes not dividing `Nm Q(ϑ)` (6.1 (c)), and through the
sizes of the conjugates under automorphisms of `ℂ` (6.2). The integrality of AutomorphicPadicLFunctionsPartII §5.7 is
that of the value in the normalisation `𝒩_(α,β)` of AutomorphicPadicLFunctionsPartII §5.2, which is the division by
`P_p` up to a nonzero algebraic number, multiplied by the factor `χ_p(𝔠)N𝔠 − 1` of an auxiliary ideal `𝔠` prime to
`𝔣` (and by `1 − χ_p(𝔠′)` for a second ideal when `𝔣 = (1)`), in the ring generated by the base ring of the period
data and the integers of the field of values of `χ_p`, with `𝔣` and the norms of the auxiliary ideals inverted. The
measure of AutomorphicPadicLFunctionsPartII §8.5 is bounded at a prime `ℓ` that is unramified in `E` and at which `Σ`
is ordinary, which for the CM type of the data means that `ℓ` splits in `K = ℚ(√−d)`; its integrals are these values
times `ℓ`-adic periods, local factors and a sign.

*Needs:* 2.3, 2.5, 6.1; DeterminantsOfThetaLiftChains, Conventions (characters of `[U(1)]`, the base change, `L^S`,
tame characters, `Nm Q(ϑ)`); DeterminantsOfThetaLiftChains §1.1 (critical pairs, the ratio of a pair);
IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (a) (the values of an algebraic Hecke character are algebraic);
IdelicReciprocityCountsAndCyclotomicClassGroups §8.5 (c) (the base change times a power of the idele norm is an
algebraic Hecke character, with its exponents and its unramified places); AutomorphicPadicLFunctionsPartII §0.1
(Lifted CM types and critical coefficient indices); AutomorphicPadicLFunctionsPartII §5.8 (Katz–Shimura algebraicity
for totally imaginary extensions).

## Downstream consumers

- DeterminantsOfThetaLiftChains §1.3 uses the false lifts and forms orthogonal to them (1.3), the test forms (1.3 (c))
  and the lifts of the main pairs (2.5); its §6.2 uses the cost of one lift (7.5 (d)).
- CongruencesOfTwistedThetaLifts §2.2 uses the lift of a character from `U(1)` to `U(2z)` (2.1, 2.5); its §6.8 and §6.9
  use the false lifts (1.3) and the denominator of a projection (1.4); its §7.2 uses the step from a denominator bound
  on the line of a lift to the inner products of projected test forms (6.3 (b)).
- SelmerBoundsForAnticyclotomicTwists §5.2 uses the integral algebraic part as an L-value and as an integral measure
  (2.5, 6.1) and the period of the determinant kernel with its Euler factors (2.7) and its size (4.2 (a)).
- Theorem C (DeterminantsOfThetaLiftChains §6.3) uses 7.5 (d) through DeterminantsOfThetaLiftChains §6.2.

## Scope and ownership

### Owned here

- Point forms, the adjoint of the Hecke polynomial for conjugated pairings, false lifts, test forms and the
  denominator of the projection to a subspace of forms on the definite space of a descent pair (Layer 1).
- The lift of a character from `U(1)` to a definite unitary group, its squared norm as a Hecke L-value, its Galois
  conjugates, its integrality and size, and the period of the determinant theta kernel (Layers 2 and 6).
- Glued lattices, product forms and their descents; the data of the three exchanges; the first factors; the three
  exchanges; products span (Layers 3 and 4).
- The vanishing of the periods of false lifts (Layer 5).
- The comparison operator and the cost of one lift (Layer 7).
- The comparison of the denominator of a projection with the congruence module, and of the algebraic part with the
  partial Hecke L-value and with the algebraic part formed with CM periods (Layer 8).

### Not owned here

- Descent pairs, theta kernels between definite spaces, their integrality and size, labels and the good idempotent:
  ThetaLiftChainsAndTheSeesawIdentity.
- Critical pairs, ratios, regular families of twists, the lift of a descent pair and its norm, the exchange
  identity, the determinants `Z_j` and `Z`: DeterminantsOfThetaLiftChains.
- The existence of regular families of twists and the bound for denominators: CongruencesOfTwistedThetaLifts and
  SelmerBoundsForAnticyclotomicTwists.
- The divisibility of derivatives of theta functions and its sharpness: DivisibilityOfThetaDerivatives.
- The comparison of the inner product formula for sharp data with the Rallis inner product formula:
  SiegelWeilAndRallisFormulasOnUnitaryGroups §7.2.
- The comparison of algebraic forms and class sums with automorphic forms and Petersson products:
  AdelicUnitaryGroupsAndAlgebraicModularForms §5.1, §8.5, §8.6.
- The Hecke polynomials at split places, their adjoints and their commutation (1.2):
  WeilRepresentationsOnBanachSpacesOfData §9.2.
- The global seesaw identity, of which 7.1 (e) is the form for a definite subgroup (paragraph *In standard terms* of
  7.1): MetaplecticAutomorphicForms §6.15.
- Group rings and the evaluation of characters on them (6.1): Mathlib (`MonoidAlgebra`, `MonoidAlgebra.lift`).
- The finiteness of the class group of `U(1)` of level `Q`, and its characters as the characters of weight `0` with
  tame part trivial off `Q` (6.1 (a)): IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (b), (d).
- The periods of critical Hecke L-values and the algebraicity of the quotients (8.2 (c)):
  AutomorphicPadicLFunctionsPartII §5.8.

## Exact supplier contracts

### From ThetaLiftChainsAndTheSeesawIdentity

§1.3 to §1.7 (conjugation, sizes and `p`-adic gauges of jets; data modulo an ideal; integrality and size of definite
theta kernels); §2.1, §2.2, §2.5 to §2.7, §2.10 (spaces, weights, labels and `e₀`, characters and levels, good forms,
stabiliser orders and `n_GL`); §2.16 to §2.18 (descent pairs, the block datum and the descent, the pairs of the
chain); §3.5 (lattice bounds).

### From DeterminantsOfThetaLiftChains

Conventions (characters of `U(1)`, `L_*`, tame characters for a modulus, matched functions, `Z_j`); §1.1 to §1.4
(pairs, ratios, regular families, heights of inverse ratios); §2.1, §2.2 (the lift of a descent pair and its norm);
§3.1, §3.3, §3.10 (theta integrals with finite data, matched functions, the exchange identity for a definite space
with determinant data).

### From OneSidedPrimeSumBoundsAndAdmissibleData

§1.2 (heights), §1.3 (conjugate norms), §2.2 (the field), §3.2 to §3.4 (the data, their sizes, twists and characters),
§4.1, §4.2 (prime sums, `h_dir`, `s_∞`).

### From DivisibilityOfThetaDerivatives

§1.1, §1.4 to §1.6 (the different, Weil data, chosen places, characters of `U(1)` and pairs); §4.1, §4.2, §4.6, §4.7,
§4.10 (the Weil model, the scale `t₀`, the integral vacuum and `v₀`, conjugates and integrality of jets); §5.5, §5.6
(the valuation bound and its sharpness).

### From other roadmaps

CompositeThetaLiftsAndShortForms §2.1, §2.2 (the numbers at a prime, and the prime sums grouped by primes);
SecondMomentsOfPoincareSeries §2.3 (`dim 𝒢(W_j) = dim 𝒯`), §5.7 (c) (`d_T > 0`); FiniteReductiveGroups §5.7
(idempotents of labels); DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a (class-set inner products and the
Petersson product); SiegelWeilAndRallisFormulasOnUnitaryGroups §1.5 (c), §4.5, §4.6 (the vacuum sum in rank one as an
L-value, the inner product formula for sharp data, the reproducing formula by theta lifts to a large definite group),
and its §7.2 (d), (e) for the comparison of the first two with the Rallis inner product formula;
HolomorphicDiscreteSeriesOfUnitaryGroups §4.1, §5.4, §5.5, §6.3,
§6.4 (products of principal minors and the model function, bounds for `c_λ`, peaks of holomorphic forms);
WeilRepresentationsOnBanachSpacesOfData §5.3, §5.4, §6.4, §6.9, §8.10, §9.2, §9.3 (data above a set of places, growth
of theta kernels, mixed models, vanishing of descents, Hecke polynomials at split places and through theta lifts);
AdelicUnitaryGroupsAndAlgebraicModularForms §3.6 (the Iwasawa decomposition), §3.9 (c), §4.4 (b), §6.3 (a), §6.4 (c),
§6.6 (a), (b), (f) (levels given by reductions at finitely many places, finiteness of classes, class sums as Petersson
products, the `p`-adic gauge and the integrality of class-sum pairings), and its §5.1, §8.5 (c), §8.6 (a), (b)
(the Petersson product as the inner product of `L²` for the quotient measure, forms of a parameter as cusp forms,
algebraic forms and their gauge as algebraic modular forms with `p`-adic coefficients and their lattice);
IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b) (the hook number `H(κ)` as the Fock norm of the highest
weight vector, and its bound `H ≤ (L^L)^3` for `‖κ‖ ≤ L`);
IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (b), (d) (the class group of `U(1)` of level `Q`, finite, and
the characters of weight `0` with tame part trivial off `Q` as its characters), §7.5 (a), §8.5 (c) (the values of an
algebraic Hecke character, and the base change times a power of the idele norm as an algebraic Hecke character with its
exponents and unramified places).
LengthBoundsInPadicFamilies §1.7a, named in 8.1 for the lengths over a discrete valuation ring that do not serve
there; no statement of this roadmap rests on it.

### From general roadmaps of the library

PadicFamilies §1.7 (The congruence module of an augmentation), for the definition of `Cong_ι(Z)` and 8.1 (d), and the
reading of 1.4; PadicFamilies §1.8 (The congruence ideal of an augmentation), named in 1.4 for what a congruence
ideal is.
MetaplecticAutomorphicForms §6.15 (Global see-saw and spectral projection), with its §5.1, named in 7.1 and 7.3 for
what the seesaw identity is; no statement of this roadmap rests on it.
AutomorphicPadicLFunctionsPartII §0.1 (Lifted CM types and critical coefficient indices) and
AutomorphicPadicLFunctionsPartII §5.8 (Katz–Shimura algebraicity for totally imaginary extensions), for 8.2 (c), the
comparison of the algebraic part of 2.5 with the algebraic part of a critical Hecke L-value in the literature;
AutomorphicPadicLFunctionsPartII §5.1 (Ideal structures and compatible complex periods) and
AutomorphicPadicLFunctionsPartII §5.2 (Critical-value normalization), named in 8.2 for the dependence of the period
on its data and for the normalisation of critical values in the literature;
AutomorphicPadicLFunctionsPartII §5.7 (Regularized integrality and algebraicity), named in 8.2, and
AutomorphicPadicLFunctionsPartII §8.5 (Critical Hecke-value interpolation over totally imaginary fields), named in 6.1
and 8.2, for what integrality and a `p`-adic measure are in the literature for that normalisation. No statement of
Layers 1 to 7 rests on them.
Mathlib: `MonoidAlgebra`, `MonoidAlgebra.lift` and `MonoidAlgebra.lift_single`, for the integral measures of 6.1.

## References

- `[ShortProof]`: the folder `grh` of <https://github.com/lsernau/grh-lean> at commit
  `72fead102f663d5c7a407964a13dc0cf9d977207`; this roadmap covers `src/New/OneLift`.
- M. Bertolini, H. Darmon, *Heegner points on Mumford–Tate curves*, Invent. Math. 126 (1996).
- S. Böcherer, *Siegel modular forms and theta series* (1989).
- S. Böcherer, N. Dummigan, R. Schulze-Pillot, *Yoshida lifts and Selmer groups* (2012).
- S. Böcherer, C.-G. Schmidt, *p-adic measures attached to Siegel modular forms* (2000).
- M. Chida, M.-L. Hsieh, *Special values of anticyclotomic L-functions for modular forms*, J. reine angew. Math. 741
  (2018).
- J. Coates, Z. Liang, R. Sujatha, *The Tate–Shafarevich group for elliptic curves with complex multiplication II*
  (2010).
- M. Eichler, *The basis problem for modular forms and the traces of the Hecke operators* (1973).
- D. Ginzburg, D. Jiang, D. Soudry, *Poles of L-functions and theta liftings for orthogonal groups* (2009).
- B. Gross, *Algebraic modular forms*, Israel J. Math. 113 (1999), 61–93.
- M. Harris, J.-S. Li, C. Skinner, *The Rallis inner product formula and p-adic L-functions* (2005).
- H. Hida, *Congruences of cusp forms and special values of their zeta functions* (1981).
- D. Jiang, C. Wu, *On (χ, b)-factors of cuspidal automorphic representations of unitary groups I* (2016).
- N. Katz, *p-adic L-functions for CM fields*, Invent. Math. 49 (1978); and the work of 1977 after which Coates, Liang
  and Sujatha (2010) is cited in `[ShortProof]`.
- J.-S. Li, *Non-vanishing theorems for the cohomology of certain arithmetic quotients*, J. reine angew. Math. 428
  (1992).
- K. Prasanna, *Integrality of a ratio of Petersson norms and level-lowering congruences* (2006).
- S. Rallis, *On the Howe duality conjecture* (1984), cited as Rallis (1984a).
- S. Rallis, *Injectivity properties of liftings associated to Weil representations* (1984), cited as Rallis (1984b).
- T. Tamagawa, *On the ζ-functions of a division algebra*, Ann. of Math. 77 (1963).
- J.-L. Waldspurger, *Engendrement par des séries thêta de certains espaces de formes modulaires* (1978/79).
- C. Wu, *Poles of Eisenstein series and theta lifts for unitary groups*, arXiv:2104.11954 (2021).
- S. Yamana, *L-functions and theta correspondence for classical groups* (2014).
- T. Yang, *Theta liftings and Hecke L-functions* (1997).
- X. Zhang, *Special L-values and Selmer groups of Siegel modular forms of genus 2* (2018).
