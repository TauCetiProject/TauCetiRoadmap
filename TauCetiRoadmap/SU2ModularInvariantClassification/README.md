# SU(2) modular invariants: the CIZ A–D–E classification

Classify every nonnegative integer matrix commuting with the SU(2)
sine modular data and normalized at the vacuum, at every height n ≥ 3.
Develop the finite-matrix and arithmetic tools behind Gannon's proof of
the Cappelli–Itzykson–Zuber theorem, and compare the result with actual
categorical SU(2) modular data and full-centre coefficient matrices.

This roadmap owns the numerical commutant classification, not the
classification of subfactors below index four in Subfactors §9.3.
FullCentresAndModularInvariants §2.2 owns the general categorical
construction of modular-invariant matrices. Its algebra structure and
realization witness are additional data: a numerical matrix is not
itself a full centre or a Morita class. The numerical D-odd and E7
families are included here; they are not removed by replacing this
problem with a block-diagonal or positive-semidefinite classification.

## Conventions

- The height is n = level + 2, with n ≥ 3. Labels are a = 1,…,n−1,
  vacuum 1 and simple current J(a) = n−a. Lean uses `Fin (n - 1)` with
  the displayed label `a.val + 1`, not zero as a displayed vacuum label.
- S_ab = √(2/n) sin(πab/n), and
  T_ab = exp(πi a²/(2n)) δ_ab, exactly as in [G], §1. There is no
  central-charge scalar in this T. Matrices M have entries in ℕ and
  are cast entrywise into ℂ for matrix multiplication with S,T.
- A **physical invariant** means precisely MS = SM, MT = TM and
  M_11 = 1. No CFT realization, symmetry, positive-semidefiniteness,
  irreducibility or chosen algebra is part of this definition.
- Character expressions only describe coefficients: a term
  |Σ_(a∈B) χ_a|² gives an all-ones B×B block. Character functions,
  affine Lie-algebra representations and analytic partition functions
  are not prerequisites for the numerical theorem.
- The permutation D matrix for 4 ∣ n fixes odd labels and sends even
  labels a to J(a). Its coefficient is δ_(b,J^(a+1)(a)). The printed
  J^a(a) in [G] v2, §1 does not fix the vacuum; the convention here
  agrees with M_11 = 1 and the proof's π(1) = 1, π(2) = J(2).
- Every section is a requested library target. `Suggested.lean`
  contains suggested forms, never an exhaustive checklist; this README
  is definitive. Its `sorry` theorems are specifications, not proofs.

## Layer 0: exact finite data

### 0.1 Labels, simple current and modular matrices

Define the one-based label equivalence, vacuum, involution J, normalized
real sine matrix S and diagonal complex matrix T. Prove entry formulas,
compatibility of reindexing with matrix multiplication, J² = id,
label(Ja) = n−label(a), and the fixed-point criterion
Ja = a ⇔ n is even and label(a) = n/2. Develop the entrywise ℕ→ℂ
matrix cast: zero, one, transpose, addition and multiplication.
Prove T is invertible and identify its diagonal inverse by conjugation.

*Needs:* Mathlib `Fin`, `Matrix`, finite sums, `Real.sin`, `Real.sqrt`,
`Complex.exp`, natural-number arithmetic and scalar casts.

### 0.2 Physical invariants and commutant API

Define physical invariants with the actual three conditions above.
Prove identity is physical, transpose preserves the predicate, and
reindexing preserves it together with S,T and the marked vacuum.
Separate the additive/multiplicative nonnegative integral commutant
from its vacuum-normalized subset: sums need not be normalized, and
products are physical only when their vacuum coefficient is 1.
Prove commutation with a nonzero scalar multiple of an invertible
matrix, or its inverse, is equivalent to commutation with the original
matrix. Supply the entrywise diagonal-commutation criterion for T.

*Needs:* §0.1; Mathlib matrix multiplication, transpose and invertibility.

### 0.3 The explicit A, D and exceptional matrices

Define A_(n−1) = I. For even n define D_(n/2+1) by:

- n ≡ 0 mod 4: M_ab = 1 iff b = a for odd a, or b = n−a for even a;
- n ≡ 2 mod 4: M_ab = δ_ab + δ_(b,n−a) for odd a, and 0 for even a.

The second formula includes coefficient 2 at the fixed-point diagonal
(n/2,n/2). Define E6 at n = 12 by all-ones blocks
{1,7}, {4,8}, {5,11}; E8 at n = 30 by blocks
{1,11,19,29}, {7,13,17,23}. Define E7 at n = 18 by blocks
{1,17}, {5,13}, {7,11}, the singleton {9}, and the four coefficients
M_3,9 = M_9,3 = M_15,9 = M_9,15 = 1.

Develop a reusable block-matrix constructor and its support/transpose
API. Define the finite candidate list: A at every n, D at even n, and
the relevant E at 12,18,30. Preserve duplicates in the list: at n = 4,
D3 = A3. Prove entry formulas, vacuum coefficient, support, symmetry,
and all pairwise coincidences between candidates. Physicality is §1.4.

*Needs:* §§0.1–0.2; Mathlib finite lists, finite matrices and indicators.

## Layer 1: reusable restrictions

### 1.1 Sine orthogonality, positivity and the finite-entry bound

Prove S is symmetric and S² = I by finite geometric sums of roots of
unity, and S_1b ≥ S_11 > 0. For physical M obtain M = SMS and

1 = Σ_ab S_1a M_ab S_1b ≥ S_11² Σ_ab M_ab.

Deduce an explicit natural-number upper bound for every entry and for
their total sum, and finiteness of the set of physical invariants at
each fixed n. State the weighted bound before taking floors. Prove
all rows and columns have strictly positive S-vacuum weights exactly
when they are nonzero, using nonnegative entries and S_1b > 0.
This is a bound for every height, not a bounded-height enumeration.

*Needs:* §§0.1–0.2; Mathlib finite geometric sums, roots of unity,
trigonometric addition, positivity, floors and bounded finite sets.

### 1.2 T support, vacuum positivity and simple-current corners

Prove the T-selection rule M_ab ≠ 0 ⇒ a² ≡ b² mod 4n, including the
exact complex-exponential equality criterion. Prove
S_Ja,b = (−1)^(b+1) S_ab. From SM = MS derive the vacuum-row sum
Σ_b M_1b S_ba = Σ_b S_1b M_ba ≥ 0, with equality iff column a is zero;
give the transposed row version. This is [G] (2.4).

Prove M_(J^i1,J^j1) ∈ {0,1} for i,j ∈ {0,1}. If such a corner is 1,
prove the support parity condition (a+1)i ≡ (b+1)j mod 2 and
M_(J^i a,J^j b) = M_ab. Show the two nontrivial vacuum couplings
M_1,J1 = M_J1,1 = 1 force all four corners to be 1, and force n ≡ 2
mod 4 by the T-selection rule. Do not infer these couplings from
support in {1,J1} alone: identity is a counterexample.

*Needs:* §§0.1–0.2, 1.1; Mathlib congruences, complex exponential
periodicity, finite sums and nonnegative weighted equality.

### 1.3 Cyclotomic signed permutations and Galois selection

For every ℓ coprime to 2n, put r = ℓa mod 2n. Prove r is neither 0
nor n. Define [ℓa] = r and ε_ℓ(a) = +1 when r < n, and
[ℓa] = 2n−r, ε_ℓ(a) = −1 when r > n. Prove this is a signed
permutation, with inverse induced by a multiplicative inverse of ℓ.

Work in ℚ(ζ_(4n)) with the unnormalized sine matrix
U_ab = (ζ_(4n)^(2ab) − ζ_(4n)^(−2ab))/(2i).
Construct the cyclotomic automorphism ζ↦ζ^ℓ; coprimality to 2n implies
coprimality to 4n. Its action on U is a global nonzero sign times the
signed permutation of its rows. Apply it to UM = MU, cancel that
global sign and the invertible U, and obtain

M_ab = ε_ℓ(a) ε_ℓ(b) M_[ℓa],[ℓb].

Deduce M_ab ≠ 0 ⇒ ε_ℓ(a) = ε_ℓ(b). Develop the periodicity, composition
and reindexing API. The square root in normalized S is not assumed
fixed by the cyclotomic automorphism; using U avoids that assumption.

*Needs:* §§0.1–0.2, 1.1; Mathlib cyclotomic fields, roots of unity,
Galois automorphisms, `Nat.Coprime`, modular inverses and finite matrices.

### 1.4 Verification of every candidate

Prove every matrix in §0.3 is physical. For D use the simple-current
sine identity and T congruences, treating the coefficient-2 fixed point
explicitly. For each E give exact finite root-of-unity identities for
SM = MS and MT = TM, with all entries covered by symmetry and its
displayed blocks. Finite cyclotomic reductions at 12,18,30 may be
certificates checked by Lean; floating-point comparisons are not proofs.
Prove E7 is not positive semidefinite: x_3 = 1, x_9 = −1, all other
coordinates zero, gives xᵀE7x = −1. At n = 8 verify the D permutation
fixes 1 and interchanges 2,6; the uncorrected J^a(a) gives M_11 = 0.

*Needs:* §§0.3, 1.1–1.3; Mathlib exact root-of-unity arithmetic,
finite matrix products and real quadratic forms.

## Layer 2: structural and arithmetic classification tools

### 2.1 The permutation lemma

Prove [G] Lemma 1: if a physical M has first column δ_(a,1), then
it has first row δ_(b,1), and M is a permutation matrix whose
permutation π fixes 1 and obeys S_πa,πb = S_ab and T_πa,πa = T_aa.

Give a complete bounded-power proof. Vacuum positivity forces the
first row. N = MᵀM and every N^L remain nonnegative integral
commutants with vacuum coefficient 1, hence have the uniform bound
of §1.1. A diagonal N_aa ≥ 2 would give (N^L)_aa ≥ 2^L,
contradicting that bound. Thus every column has at most one entry 1.
Vacuum positivity excludes zero columns; apply the transposed argument
to obtain exactly one 1 in every row. Supply the elementary
nonnegative matrix-power inequalities and the exponential unboundedness
used here. No Perron–Frobenius irreducibility is assumed for M.

*Needs:* §§0.2, 1.1–1.2; Mathlib natural matrix powers, finite
permutations and unbounded powers of 2.

### 2.2 The two-current block lemma and fixed point

Assume the first row and column vanish outside {1,J1} and
M_1,J1 = M_J1,1 = 1. Prove [G] Lemma 2 with these explicit
nontrivial-coupling hypotheses: even rows/columns vanish; odd ones
do not. If a,b ≠ n/2 and M_ab ≠ 0, row a has entries 1 exactly at
b,Jb, and column b has entries 1 exactly at a,Ja.

Build the weighted Schur estimate needed for the proof. On odd labels
d_a = S_1a > 0 and Md = Mᵀd = 2d. Weighted Cauchy–Schwarz gives
‖Mx‖₂ ≤ 2‖x‖₂. The J symmetries of §1.2 duplicate every nonfixed
positive coefficient into a 2×2 all-equal block. The norm bound forces
its entry to be 1, and equality forces the rest of those rows and
columns to vanish. Prove the norm and equality/saturation lemmas
for general finite nonnegative real matrices with these weighted
row/column hypotheses. Keep the fixed label n/2 out of this block
claim and develop its separate row/column support and weight equations.

*Needs:* §§1.1–1.2; Mathlib finite-dimensional real inner-product
spaces, Cauchy–Schwarz and nonnegative equality conditions.

### 2.3 Arithmetic classification of possible vacuum labels

Define vacuum admissibility by 1 ≤ a < n, a² ≡ 1 mod 4n, and
ε_ℓ(a) = ε_ℓ(1) for every ℓ coprime to 2n. Prove precisely:

a is admissible ⇔ a = 1, or (n ≡ 2 mod 4 and a = n−1),
or (n = 12 and a = 7), or (n = 30 and a ∈ {11,19}).

This is a uniform theorem for all n ≥ 3. Follow [G] §3, (3.1)–(3.4):
replace the sine-sign condition by the strict cosine inequality;
for a ≠ 1,n−1 set d = gcd(a−1,2n), d′ = gcd(a+1,2n), prove
gcd(d,d′) = 2, dd′ = 4n and d,d′ ≥ 6. Construct the unit residues
used there by CRT, count φ(d/2) admissible terms in the arithmetic
progression, and prove the interval/totient bound (3.3). Carry out
its complete case split to get (d,d′,n) = (6,8,12), (6,20,30),
(10,12,30), and recover the displayed labels, including the separate
a = n−1 case and exclusion of nontrivial labels at odd heights.
Develop the CRT/unit-lifting, totient estimates and
cosine monotonicity used in this argument as named arithmetic lemmas.
Finite checks at chosen heights are controls, not a replacement for
this unbounded arithmetic proof.

*Needs:* §§1.2–1.3; Mathlib gcd, congruences, Chinese remainder
theorem, Euler totient and cosine monotonicity on [0,π].

## Layer 3: the complete theorem

### 3.1 Generic heights and the height-18 fixed-point exception

Use §2.3 to treat physical M with vacuum support contained in {1,J1}.
If a nontrivial vacuum coupling is absent, apply §2.1 to M or Mᵀ.
T and the vacuum S row imply π(2) ∈ {2,J2}, with the latter allowed
only for 4 ∣ n. Compose with the D permutation to fix 2 and use
S_2a/S_1a = 2 cos(πa/n), whose values are distinct, to force identity.

If both couplings occur, apply §2.2. When row 3 meets the fixed-point
column with 3 ≠ n/2, its weight equation is
2 sin(3π/n) = M_3,n/2, and the corresponding column equation and
nonnegative integral bounds force M_3,n/2 = 1 and n = 18.
Use the J and Galois symmetries to recover exactly E7. Otherwise
the 3,J3 block and its sine-character ratio force the D extension:
sin(3πa/n)/sin(πa/n) = 1 + 2 cos(2πa/n) is strictly decreasing
on 0 < a < n/2, and sin(3πa/n) = sin(πa/n) is impossible for
the other nonfixed odd labels 0 < a < n. Treat n = 6, where 3
is fixed, directly. Give the complete residual
row/column calculation rather than assuming a fusion-graph
classification. This section applies at 12 and 30 too when their
exceptional vacuum labels are absent.

*Needs:* §§1.2–1.4, 2.1–2.3; Mathlib elementary trigonometric
identities, strict cosine monotonicity and finite matrices.

### 3.2 The height-12 exception

If n = 12 and the vacuum couples to 7, prove that coefficient is 1
by the vacuum positivity identity at label 2. Transpose gives the
same column coupling. Signed Galois covariance for ℓ = 5,7,11
determines the {1,7} and {5,11} blocks and the vanishing rows. Solve
the remaining 4,8 entries using SM = MS to obtain E6. Include the
case where the exceptional coupling was initially in the column:
use the transposed argument and symmetry of the resulting candidate.

*Needs:* §§1.1–1.4, 2.3; Mathlib finite sums and exact trigonometry.

### 3.3 The height-30 exception

If n = 30 and the vacuum couples to 11 or 19, first distinguish
the value of M_1,29. If M_1,29 = 1, the simple-current corner
identity makes the two exceptional coefficients equal, and
vacuum positivity at label 3 forces them to be 1; Galois units
7,11,13,17,19,23,29 recover the two E8 blocks and vacuum positivity
forces all other rows to vanish. If M_1,29 = 0, the inequalities at
labels 2,3,4 contradict the nonzero exceptional coupling. Handle
the initially column-only hypothesis by transposition. Supply exact
root-of-unity certificates for these inequalities and equalities.

*Needs:* §§1.1–1.4, 2.3; Mathlib finite sums, positivity and exact
root-of-unity/trigonometric comparisons.

### 3.4 Exhaustive classification, cardinality and diagonal multiplicities

Prove M is physical iff it belongs to the explicit finite list of
§0.3. Deduce all physical invariants are symmetric. Count distinct
matrices: one when n is odd or n = 4; two for all other even n,
except three at n = 12,18,30. The A3/D3 coincidence is not counted
twice. Export decidable candidate membership and exact coefficient
evaluation, and uniqueness within the candidate list modulo this
explicit coincidence.

Compute the diagonal multiset, with a repeated label for each unit
of M_aa: A has all labels, permutation D has its odd labels and the
even fixed label, extension D has odd labels with n/2 repeated,
and E6,E7,E8 have their displayed diagonal blocks. Construct the
finite A/D/E Cartan matrices (diagonal 2, off-diagonal −1 precisely
on the standard Dynkin edges) and compute their characteristic
polynomials by leaf elimination/Chebyshev recurrences. Prove their
eigenvalue multisets are 4 sin²(πm/(2n)), with m the corresponding
diagonal multiset: A has 1,…,n−1; D_l has 1,3,…,2l−3 together with
l−1; E6 has 1,4,5,7,8,11; E7 has 1,5,7,9,11,13,17; E8 has
1,7,11,13,17,19,23,29. These are the exponent multisets of the
named root systems, with Coxeter number n. Keep multiplicities,
in particular the repeated D-even exponent.

*Needs:* §§0.3, 1.4, 3.1–3.3; Mathlib finite sets, lists,
characteristic polynomials, Chebyshev polynomials and real sine.

## Layer 4: categorical comparison

### 4.1 SU(2) modular data and necessary full-centre coefficients

Take the semisimplified SL₂ tilting category over ℂ with
q = exp(πi/n), s = exp(πi/(2n)), the untwisted pivotal structure,
and simples T(a−1), a = 1,…,n−1. Instantiate the fusion, spherical
and ribbon hypotheses for every n ≥ 3, including even n. From the
rank-one rules and twist compute

d_a = sin(πa/n)/sin(π/n),
θ_a = exp(πi(a²−1)/(2n)),
S_cat(a,b) = sin(πab/n)/sin(π/n),
Dim(C) = n/(2 sin²(π/n)).

Build the Hopf-link trace calculation: use the balancing identity
S_cat(a,b) = Σ_c N_ab^c θ_c d_c/(θ_a θ_b), substitute the truncated
rank-one fusion range and telescope the geometric sum. The positive
square-root normalization gives S_cat/√Dim(C) = S. S is invertible
by §1.1, so the category is modular by the trace-S criterion. With
TauCeti's inverse-twist convention T_cat = diag(θ_a⁻¹), prove
T = exp(πi/(2n)) T_cat⁻¹. Use §0.2, not an equality of the two
unscaled T matrices, to transport their commutants.

For each algebra in the scope of FullCentresAndModularInvariants
§2.2 reindex its actual dual-index coefficient matrix by these
self-dual simples. Prove it is physical and hence one of §3.4's
matrices. Preserve the full-centre algebra and its Morita witness
in this comparison. This necessary-condition theorem does not
assert that every numerical candidate has a categorical realization,
or that two algebras with the same matrix are Morita equivalent.

*Needs:* §§0.2, 1.1, 3.4; QuantumGroupsAtRootsOfUnity §§2.2–2.3,
9.1–9.2, 10.1; BraidedFusionAndModularData §§1.1–1.2, 2.1, 3.1–3.2;
FullCentresAndModularInvariants §2.2; Mathlib finite geometric sums.

## Existing ground and boundaries

Mathlib supplies native finite matrices, finite-dimensional inner
products, trigonometry, complex exponentials, roots of unity and
cyclotomic arithmetic, congruences, CRT and totient. Layers 0–3 add
the actual numerical modular data, its usable commutant theory and
the complete uniform classification, rather than assuming a custom
SU(2) formalization or an affine-character library. Any missing
specialized cyclotomic, arithmetic or exponent-table lemma is an
explicit target above. Layer 4 consumes the quantum-group and
braided/fusion suppliers and supplies its own exact comparison.

FullCentresAndModularInvariants §2.2 is the target proposed in
[roadmap PR #6689](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6689),
head `35749890cbbe387c7fe7467b470917b491bda5f5`; it is a declared
unmerged supplier, not an implementation assumed present in main.
No existing roadmap section id is changed by this roadmap.

## Sources

- **[G]** Terry Gannon, *The Cappelli–Itzykson–Zuber A–D–E
  Classification*, [arXiv:math/9902064v2](https://arxiv.org/abs/math/9902064v2).
  Original TeX §1 gives the precise matrix problem and candidates;
  §2 gives (2.1)–(2.6), Lemmas 1–2 and their finite-matrix proofs;
  §3 gives the complete arithmetic reduction (3.1)–(3.4), the generic
  case and exceptional heights 12,18,30. §4 explicitly distinguishes
  this numerical A–D–E problem from other A–D–E classifications.
- A. Cappelli, C. Itzykson and J.-B. Zuber, *The A-D-E classification
  of minimal and A₁⁽¹⁾ conformal invariant theories*, Communications
  in Mathematical Physics **113** (1987), 1–26,
  [doi:10.1007/BF01221394](https://doi.org/10.1007/BF01221394).
  The theorem is the CIZ classification; [G] is the proof route here.
- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
  AMS 2015: §§8.13–8.16 for S-data, balancing and modular identities,
  and Chapter 7 for module categories. These are consumed through
  the stated TauCeti roadmap suppliers, with the explicit SU(2)
  scalar/index comparison in §4.1.
