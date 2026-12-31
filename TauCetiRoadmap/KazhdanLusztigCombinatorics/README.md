# Roadmap: combinatorial Kazhdan–Lusztig and R-polynomials

Construct the R and Kazhdan–Lusztig polynomial families of a Coxeter system,
including the inverse family of §1.4,
their descent recursions, distinguished-subexpression and Bruhat-path
interpretations, and a nonrecursive lattice-path formula. The scope is
combinatorial: it does not include cells, W-graph representations, category O,
Soergel modules or intersection cohomology.

## Conventions

Use an actual `CoxeterSystem M W`, its simple reflections, native length and
right descents. Products of words are read from left to right. Consume `CoxeterSystem.BruhatLE` and its native
subword criterion, including independence from the chosen reduced expression. Write `d(u,v)=ℓ(v)-ℓ(u)` only for comparable elements.
Polynomials have integer coefficients and indeterminate q.

The expression `q^d P(1/q)` means the bounded polynomial reciprocal
`Σ_(i=0)^d [q^i]P · q^(d-i)`. Degree bounds justify this interpretation;
no negative-power formal power series is assumed. Bruhat intervals and their
directed paths are finite even if W is infinite.

## Layer 1: the two polynomial families

### 1.1 Bruhat intervals and descent infrastructure

Use native `CoxeterSystem.BruhatLE`, its subword characterization, lifting
property and strict length comparison. Derive the finite intervals needed for the R/P families; §1.2 proves
the Eulerian and incidence/Möbius identities. Use `cs.BruhatLE` directly in the signatures.
Consume `CoxeterSystem.length`, `IsReduced`, `IsRightDescent` and their
length laws. Consume `TauCeti.matsumoto` from Coxeter/Matsumoto, and
`CoxeterSystem.exchangeCondition`, `strongExchange`, `deletionCondition`
from Coxeter/StrongExchange. The Eulerian/Möbius theorem is established in §1.2 after construction of R;
finite intervals and lifting in this subsection precede it.

*Needs:* TauCeti Coxeter Bruhat/subword/lifting declarations, Mathlib Coxeter
systems, finite sublists and group products; the Matsumoto and strong
exchange declarations above. Source: Björner–Brenti,
Theorem 2.2.2 and the lifting property. Native target: `interval_finite`.

### 1.2 R-polynomial existence, uniqueness and recursion

Prove the unique family with zero outside Bruhat order, `R_(u,u)=1`, and,
for a right descent s of v,

`R_(u,v)=R_(us,vs)` if s is a right descent of u;
`R_(u,v)=q R_(us,vs)+(q-1)R_(u,vs)` otherwise.

Uniqueness is induction on `ℓ(v)`; existence must also prove consistency
between descent choices. Use Coxeter braid/exchange relations in that proof.
Prove that comparable R-polynomials are monic of degree `d(u,v)`, with
constant coefficient `(-1)^d`. Check `R_(e,s)=q−1` and, in S₃,
`R_(e,w₀)=q³−2q²+2q−1`.

Prove the twisted-convolution identity
Σ_(u≤a≤v)(−1)^d(u,a) R_(u,a)R_(a,v)=δ_(u,v)
by constructing the semilinear Hecke bar involution on the algebra generated
by `CoxeterSystem.heckeLeftMul` over ℤ[v,v⁻¹] at c=v−v⁻¹ and using bar²=id;
rescale its normalized basis H_x to T_x=v^ℓ(x)H_x, with q=v², to obtain
the displayed R-polynomial coefficients;
prove reciprocal symmetry of R before clearing its Laurent powers.
At q=0, the established R constant coefficients give the Eulerian identity
Σ_(u≤a≤v)(−1)^ℓ(a)=0 for u<v. The incidence-algebra recursion then gives
μ(u,v)=(−1)^d(u,v), rather than taking that equivalent formula as an input.
Björner–Brenti Corollary 2.7.10 is a parabolic-quotient statement; specialize
J=∅ (all intervals full), and Corollary 2.7.11 states the full-group
Eulerian consequence.

*Needs:* 1.1, integer polynomial and Laurent-polynomial arithmetic; `CoxeterSystem.heckeLeftMul`
and `heckeRightMul`; the actual supplied laws are
`heckeLeftMul_mul_self`, `heckeRightMul_mul_self`,
`prod_map_heckeLeftMul_braidWord`,
`commute_heckeLeftMul_heckeRightMul` and
`ext_of_commute_heckeRightMul` in Coxeter/Hecke/Operator.
For finite W consume `CoxeterSystem.prod_map_heckeRightMatrix_braidWord`
in Coxeter/Hecke/Matrix, the matrix form in the rescaled normalization
q=v². `CoxeterSystem.heckeRightMatrix_eq_toMatrix_heckeRightMul`
supplies that its matrices are v times the normalized right operators at
c=v−v⁻¹; homogeneity of the braid relation gives the operator form.
Extend the right-operator braid relation to
arbitrary W by conjugating the left action with inversion of the group basis.
Also consume `TauCeti.matsumoto`. Source: Theorem 5.1.1 and
Proposition 5.1.3, pp. 132–133. Native: `RConditions`, `exists_unique_R`.

### 1.3 Kazhdan–Lusztig existence and uniqueness

Prove the unique family with support on comparable pairs, diagonal one,
`2 deg P_(u,v)<d(u,v)` for `u<v`, and
`q^d P_(u,v)(1/q)=Σ_(u≤a≤v) R_(u,a)P_(a,v)`.
Construct the family by polynomial truncation and prove that the upper
coefficients satisfy the same reciprocal relation; merely computing the
lower coefficients does not establish existence. Prove `P_(u,v)(0)=1`
using the Eulerian Möbius identity for Bruhat intervals.

For a right descent s of v, set c=1 if s is a right descent of u, and c=0
otherwise. Prove the right-descent recurrence of Theorem 5.1.7:
P_(u,v)=q^(1−c)P_(us,vs)+q^c P_(u,vs)
−Σ_(u≤z≤vs, s right descent of z) μ(z,vs)q^((ℓ(v)−ℓ(z))/2)P_(u,z).
Here μ(z,w) is the coefficient of q^((ℓ(w)−ℓ(z)−1)/2) in P_(z,w)
when the length difference is odd, and zero otherwise. Prove parity compatibility before
representing the half-exponents by natural integers.

For a finite Weyl group, compare this family with the KL polynomials of
SpringerResolutionAndCharacteristicCycles §11.3. Write H_s for that owner's
normalized generators, (H_s−v)(H_s+v⁻¹)=0, and T_x=v^ℓ(x)H_x for the
unnormalized standard basis, with q=v² and (T_s−q)(T_s+1)=0. Prove
C′_y=v^(−ℓ(y))Σ_(x≤y)P_(x,y)(v²)T_x
=Σ_(x≤y)v^(ℓ(x)−ℓ(y))P_(x,y)(v²)H_x,
and bar(T_y)=q^(−ℓ(y))Σ_(x≤y)(−1)^d(x,y)R_(x,y)(q)T_x.
Uniqueness of the reciprocal/degree characterization identifies the two P
families; the Hecke/KL basis and representation-theoretic applications of
finite Weyl groups remain with that supplier. No second finite-Weyl basis
or intersection-cohomology theorem is constructed here.

*Needs:* 1.1–1.2, finite incidence convolution and polynomial truncation;
SpringerResolutionAndCharacteristicCycles §11.3 only for the finite-Weyl
basis comparison (the general Coxeter construction does not depend on it).
Sources: Theorem 5.1.4, Proposition 5.1.5 and Theorem 5.1.7, pp. 133–136.
Native: `Polynomial.reflect`, `intervalConvolution`, `PConditions`,
`exists_unique_P`, `P_constant`.

### 1.4 Inverse KL polynomials on the same finite Bruhat intervals

On the actual native Bruhat order, view §1.3's family P as an element
of the locally finite incidence algebra over ℤ[q], with diagonal one
and zero off comparable pairs. Put `B=P−δ`. For every u≤v, prove
`B^{*m}(u,v)=0` whenever `m>d(u,v)`: each nonzero term follows
m strict steps and length increases at each step. Construct
`J(u,v)=Σ_(m=0)^d(u,v)(−1)^m B^{*m}(u,v)` and prove both
`P*J=δ` and `J*P=δ` by finite telescoping on each interval.
The group W may be infinite; B is locally nilpotent on each interval,
not asserted globally nilpotent. No infinite analytic sum is involved.

Let `ε(u,v)=(−1)^d(u,v)` for comparable pairs, and set
`Q_(u,v)=ε(u,v)J(u,v)`. Give Q diagonal one and zero outside
Bruhat order. Prove uniqueness from the two polynomial identities

`Σ_(u≤x≤v)(−1)^d(u,x)P_(u,x)Q_(x,v)=δ_(u,v)`,

`Σ_(u≤x≤v)Q_(u,x)(−1)^d(x,v)P_(x,v)=δ_(u,v)`.

These use the multiplicative sign `ε(u,x)ε(x,v)=ε(u,v)` and
its coefficientwise automorphism of the same incidence algebra;
fix this sign convention before identifying the inverse KL family.
Derive both endpoint recursions by separating the diagonal term,
and prove their consistency through these inverse laws.

For u<v, prove the strict-chain formula

`Q_(u,v)=Σ_(u=a₀<⋯<a_m=v)(−1)^(d(u,v)+m)∏_(j=1)^m P_(a_(j−1),a_j)`.

The strict-chain length m counts edges. Do not insert repeated vertices
or include diagonal factors from B; finite chains are in the actual
interval of §1.1. This is a different construction from §3.1's nested
R-polynomial truncation and §2.3's increasing-reflection-path formula.

Specialize q=0 in the inverse identities. Since §1.3 gives P(0)=ζ
and §1.2 gives the Eulerian Bruhat Möbius function μ(u,v)=ε(u,v),
prove J(0)=μ and `Q_(u,v)(0)=1` on every comparable pair.
For each strict chain, §1.3's edge bounds give
`2 deg(∏P_edges)≤d(u,v)−m<d(u,v)` when the product is nonzero.
Express this coefficientwise to handle zero products and cancellation:
all coefficients of Q with `2i≥d(u,v)` vanish for u<v.
Covers have Q=1; all comparable pairs in S₃ have Q=1 because
P=ζ there. These checks do not establish general coefficient positivity.

**Acceptance:** construct the same-carrier incidence inverse and both
convolution laws, derive the finite strict-chain formula, and prove the
constant coefficient and strict coefficient-support bound. No finite-W
longest-element duality, affine inversion formula, general positivity,
cells, representation-theoretic statement or arbitrary combinatorial
invariance is included in this target.

*Needs:* §§1.1–1.3; Mathlib's generic locally finite incidence algebra
and Möbius inversion; finite strict chains and integer polynomials.
The inverse family consumes the existing P/Eulerian constructions and
introduces no reverse dependency. Source: Björner–Brenti §5.1 for
P's characterization and §§2.7/5.1 for the existing Eulerian/P inputs;
the finite incidence/strict-chain inversion above is the explicit
algebraic derivation to formalize here. It is self-contained and cites no
inverse-KL theorem. Native targets: `QConditions`, `exists_unique_Q`,
`Q_constant` and `Q_coeff_eq_zero`. The two-sided convolution conditions
fix the signed inverse convention; the coefficient targets retain comparable
pairs and the strict half-degree bound. The finite strict-chain construction
and its comparisons are the proof targets described above.

## Layer 2: positive R enumerators

### 2.1 The tilde-R normalization

Construct `R̃_(u,v)∈ℕ[q]` with diagonal one, zero outside the order, and
right-descent recursion `R̃_(us,vs)` or `R̃_(us,vs)+q R̃_(u,vs)`.
Prove `R_(u,v)(v²)=v^d R̃_(u,v)(v-v⁻¹)` as a Laurent-polynomial identity.
Here v is a fresh indeterminate; it is not an element of W. Establish degree,
parity and the equivalence with the original R family. Check
`R̃_(e,w₀)=q³+q` in S₃. Native: `RtConditions`, `exists_unique_Rt`.

*Needs:* 1.2, Laurent polynomials and coefficient comparison. Sources:
Propositions 5.3.1–5.3.2, pp. 140–141.

### 2.2 Distinguished subexpressions

For a reduced word of length r, a mask selects either its simple reflection
or the identity at each position. A mask is distinguished when every omitted
reflection is not a right descent of the preceding selected product.
For the distinguished masks with product u, where v is the product of
the reduced word, prove `R̃_(u,v)=Σ_mask q^(r-number_of_selected_positions)`.
Selected positions are not the length of the resulting product: cancellation
can occur. Prove the prefix bijections used by the descent recursion.
In S₃ for s₁s₂s₁ and u=e, the distinguished masks are
(omit,omit,omit) and (select,omit,select), contributing q³ and q.
Native: `maskProd`, `Distinguished`, `deodhar`. The Lean list is stored
last letter first: its reverse is the left-to-right reduced word.

*Needs:* 1.1, 2.1, finite Boolean masks and word prefixes. Source:
Proposition 5.3.6 and Theorem 5.3.7, pp. 145–147.

### 2.3 Reflection orders and increasing paths

Construct a reflection order from a total order on positive roots satisfying
the convex betweenness condition; prove existence and the upper/lower
simple-reflection conjugation laws. In type A, roots `(i,j)` identify with
transpositions; lexicographic order provides the explicit examples.
The directed Bruhat graph has edges `x→xt` for reflections t with
`ℓ(x)<ℓ(xt)`, including jumps larger than one, not only Hasse covers.

Prove `R̃_(u,v)=Σ_Δ q^length(Δ)` over increasing-label paths from u to v.
Show independence from the reflection order by comparison with 2.1.
Consume `CoxeterSystem.geometricRepresentation` and its simple-reflection
and bilinear-form laws from Coxeter/Geometric. Consume the standard
positive roots and sign/length criterion of RootSystems §§1.1–1.2.
Construct here the positive-root/reflection bijection
β=ρ(w)αᵢ ↦ w sᵢ w⁻¹, prove its well-definedness and bijectivity, then
construct reflection orders and the labelled directed paths.
For e to w₀ in S₃, an increasing reflection order has paths of lengths
3 and 1, recovering q³+q; Hasse paths alone would omit q.

*Needs:* 1.1, 2.1, RootSystems §§1.1–1.2; the positive-root/reflection
bijection and finite labelled paths constructed here.
Sources: §5.2, pp. 137–139; Theorem 5.3.4, pp. 141–144;
Dyer [D93] Proposition 2.3, Proposition 2.5 and Corollary 3.4
(printed pp. 100–101,108). The decreasing label order of Corollary
3.4 is converted by reversing the reflection order, still a reflection
order by its Remark 2.4(i).

## Layer 3: nonrecursive KL combinatorics

### 3.1 Chains and truncation

For `C=(u=a₀<a₁<⋯<a_k=v)`, define
`R_C=R_(a₀,a₁)·L_<d(a₁,v)/2(R_(a₁,…,a_k))` when k≥2,
and `R_(a₀,a₁)` when k=1. Here `L_<d/2` keeps coefficients with
`2i<d`; it truncates the entire tail polynomial before multiplication.
Prove
`P_(u,v)-q^d P_(u,v)(1/q)=Σ_C (-1)^length(C) R_C`.
Truncate below `d/2` to obtain the nonrecursive P formula. This chain
enumerator is different from the increasing-path enumerator of Layer 2. On `e<s₁s₂`, the one-edge chain contributes
`−(q−1)²` and each of the two two-edge chains contributes `−(q−1)`,
so the signed sum is `1−q²`.

*Needs:* 1.3 and finite chains. Sources: (5.28)–(5.29), Theorem 5.5.2
and Corollary 5.5.3, pp. 152–154.

### 3.2 Lattice paths and descent compositions

Write len(α) for the number of parts; α≼β means α refines β.
The strict symbol ≺ on reflection labels denotes the chosen reflection order.

For a composition α=(α₁,…,α_l) of n>0 put
`T(α)={α_l, α_l+α_(l−1), …, α_l+⋯+α₂}⊆{1,…,n−1}`.
Let L(n) consist of functions Γ:{0,…,n}→Z with Γ(0)=0 and
`|Γ(i+1)−Γ(i)|=1`. Put `N(Γ)={i:1≤i<n,Γ(i)<0}` and let
`d⁺(Γ)=#{i:0≤i<n,Γ(i+1)−Γ(i)=1}`. The endpoint n is excluded
from N. Define H(S,n) by N⊇S and E(S,n) by N=S, and set

`Ψ_α(q)=(−1)^n Σ_(Γ∈H(T(α),n))(−q)^d⁺(Γ)`,
`Υ_α(q)=(−1)^(n−l) Σ_(Γ∈E(T(α),n))(−q)^d⁺(Γ)`.

For α refining β prove
`Ψ_β=Σ_(α≼β)(−1)^len(α)Υ_α` and
`Υ_β=Σ_(α≼β)(−1)^len(α)Ψ_α`. With α'=(α₂,…,α_l), prove
`Ψ_α=(q−1)^α₁ L_<(|α'|)/2(Ψ_α')` for l≥2, and
`Ψ_(n)=(q−1)^n` for l=1.
Fix a reflection order ≺ from §2.3. For each Bruhat path Δ take
the composition C(Δ,≺) whose ordinary partial sums are the positions
where its successive reflection labels descend. Prove
`P_(u,v)-q^d P_(u,v)(1/q)=Σ_Δ q^((d-length(Δ))/2) Υ_(C(Δ,≺))(q)`.
The exponent is a nonnegative integer: every reflection edge changes length
by a positive odd number. Prove the parity and bound before the formula, and independence of
the sum from ≺ by equality with the unique P family. Check
`Υ_(1)=1−q`, `Υ_(2)=q−q²`, `Υ_(1,1)=1−q`.
A cover gives 1−q; the two length-two dihedral paths give
`Υ_(2)+Υ_(1,1)=1−q²`.

*Needs:* 2.3, 3.1, finite lattice paths and compositions. Sources: §5.4,
pp. 149–152; Theorem 5.5.7, pp. 156–157.

### 3.3 Small symmetric-group checks

Check S₃: all comparable P are one and
`R_(123,321)=q³-2q²+2q-1`, `R̃_(123,321)=q³+q`.
Check S₄: `P_(2134,4231)=P_(1324,3412)=1+q`.
General coefficient positivity of KL polynomials and combinatorial invariance
of arbitrary intervals are not claimed as consequences of these formulas.

## Ownership, references and credits

This roadmap owns the general-Coxeter algebra generated by the supplied
left Hecke operators over ℤ[v,v⁻¹], its bar involution, R/P families and the inverse family of §1.4,
their finite-Weyl comparison, distinguished masks, the positive-root/reflection bijection,
reflection orders and path/lattice-path formulas. RootSystems §§1.1–1.2 owns
positive roots and the sign criterion. SpringerResolutionAndCharacteristicCycles
§11.3 owns the finite-Weyl Hecke algebra, KL basis and its applications. Representation-theoretic
KL applications, cells and W-graphs are outside its scope. Mathlib
`IncidenceAlgebra` and `IncidenceAlgebra.mu` supply incidence algebra;
§1.1 supplies the `LocallyFiniteOrder` instance for
`CoxeterSystem.bruhatPartialOrder`. TauCeti's Coxeter declarations
listed in §§1.1–1.2,2.3 are consumed directly.

Björner–Brenti, *Combinatorics of Coxeter Groups* (2005), Chapters 2 and 5,
especially §§5.1–5.5.

- [D93] M. J. Dyer, *Hecke algebras and shellings of Bruhat intervals*,
  Compositio Mathematica 89 (1993), 91–115,
  [NUMDAM original](https://www.numdam.org/article/CM_1993__89_1_91_0.pdf),
  Propositions 2.3,2.5 and Corollary 3.4.
- The original historical references are Kazhdan–Lusztig,
  *Representations of Coxeter groups and Hecke algebras*, Inventiones
  Mathematicae 53 (1979), 165–184; Deodhar, *On some geometric aspects
  of Bruhat orderings. I. A finer decomposition of Bruhat cells*,
  Inventiones Mathematicae 79 (1985), 499–511; and Brenti, *Lattice
  paths and Kazhdan–Lusztig polynomials*, Journal of the American
  Mathematical Society 11 (1998), 229–259. For the statements of
  §§1.2–1.3,2.2,3.2 this roadmap uses the directly checked
  Björner–Brenti locators above; these three original papers are
  bibliographic provenance, rather than additional theorem suppliers.

Authorship: Jin-Cheng Guu, sol 6.1, and the Björner–Brenti textbook and
mathematical sources credited above.
