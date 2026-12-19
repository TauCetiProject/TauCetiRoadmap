# Roadmap: SU(2) modular invariants and the CIZ A–D–E classification

**Summary.** Classify every nonnegative integer matrix commuting with the SU(2)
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

QuantumGroupModularData supplies the normalized sine matrix and categorical
SU(2) modular data. QuantumGroupsAtRootsOfUnity supplies its tilting
category, BraidedFusionAndModularData supplies the modular identities,
and FullCentresAndModularInvariants supplies actual full-centre
coefficient matrices. Layer 0 defines the numerical problem and candidates;
Layer 1 proves restrictions; Layer 2 supplies the structural and arithmetic
lemmas; Layer 3 proves the classification; Layer 4 transports categorical
coefficient matrices into that classification.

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

Use `Labels`, `label`, `vacuum`, `current`, `S`, `T` and
`complexCoefficients` as the suggested native forms. Define the one-based
label equivalence, vacuum, involution J, normalized
real sine matrix S and diagonal complex matrix T. Prove entry formulas,
compatibility of reindexing with matrix multiplication, J² = id,
label(Ja) = n−label(a), and the fixed-point criterion
Ja = a ⇔ n is even and label(a) = n/2. Develop the entrywise ℕ→ℂ
matrix cast: zero, one, transpose, addition and multiplication.
Prove T is invertible and identify its diagonal inverse by conjugation.

*Needs:* Mathlib `Fin`, `Matrix`, finite sums, `Real.sin`, `Real.sqrt`,
`Complex.exp`, natural-number arithmetic and scalar casts.

### 0.2 Physical invariants and commutant API

Define `PhysicalInvariant` with the actual three conditions above.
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

Use `blocks`, `D`, `E6`, `E7`, `E8` and `candidates` as the suggested
finite-matrix forms. Define A_(n−1) = I. For even n define D_(n/2+1) by:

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

### Examples

At n = 4, D3 = A3. At n = 8, D fixes the vacuum and swaps labels 2,6.

### Dependencies

§0.1 uses native Mathlib; §0.2 uses §0.1; §0.3 uses §§0.1–0.2.

## Layer 1: reusable restrictions

### 1.1 Sine orthogonality, positivity and the finite-entry bound

Reindex QuantumGroupModularData §4.3 at k = n−2 by the one-based
label shift of §0.1 to obtain symmetry and S² = I. Prove
S_1b ≥ S_11 > 0. These are [G] (2.2) and the display after (2.4).
For physical M obtain M = SMS and

1 = Σ_ab S_1a M_ab S_1b ≥ S_11² Σ_ab M_ab.

Deduce an explicit natural-number upper bound for every entry and for
their total sum, and finiteness of the set of physical invariants at
each fixed n. State the weighted bound before taking floors. Prove
all rows and columns have strictly positive S-vacuum weights exactly
when they are nonzero, using nonnegative entries and S_1b > 0.
This is a bound for every height, not a bounded-height enumeration.

*Needs:* §§0.1–0.2; QuantumGroupModularData §4.3; Mathlib
trigonometric addition, positivity, floors and bounded finite sets.

### 1.2 T support, vacuum positivity and simple-current corners

Prove `support_congruence`, the T-selection rule
M_ab ≠ 0 ⇒ a² ≡ b² mod 4n, including the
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

Following [G] (2.5)–(2.6), for every ℓ coprime to 2n, put r = ℓa mod 2n. Prove r is neither 0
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
displayed blocks. State and prove the exact cyclotomic identities at
heights 12,18,30.
Prove E7 is not positive semidefinite: x_3 = 1, x_9 = −1, all other
coordinates zero, gives xᵀE7x = −1. At n = 8 verify the D permutation
fixes 1 and interchanges 2,6; the uncorrected J^a(a) gives M_11 = 0.

*Needs:* §§0.3, 1.1–1.3; Mathlib exact root-of-unity arithmetic,
finite matrix products and real quadratic forms.

### Examples

At n = 3, the finite-entry bound and vacuum normalization leave only A2.
E7 has xᵀE7x = −1 for x_3 = 1, x_9 = −1 and all other entries zero.

### Dependencies

§1.1 uses §§0.1–0.2 and QuantumGroupModularData §4.3;
§§1.2–1.3 use §§0.1–0.2 and §1.1; §1.4 uses §§0.3, 1.1–1.3.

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

Define `VacuumAdmissible` by 1 ≤ a < n, a² ≡ 1 mod 4n, and
ε_ℓ(a) = ε_ℓ(1) for every ℓ coprime to 2n. Prove precisely:

a is admissible ⇔ a = 1, or (n ≡ 2 mod 4 and a = n−1),
or (n = 12 and a = 7), or (n = 30 and a ∈ {11,19}).

The suggested statement is `vacuum_admissible_iff`, a uniform theorem
for all n ≥ 3. Follow [G] §3, (3.1)–(3.4):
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

### Examples

Identity has no nontrivial vacuum coupling and is excluded by the
explicit coupling hypotheses of §2.2. At n = 12, the admissible vacuum
labels are 1 and 7.

### Dependencies

§2.1 uses §§0.2, 1.1–1.2; §2.2 uses §§1.1–1.2;
§2.3 uses §§1.2–1.3.

## Layer 3: the complete theorem

### 3.1 Generic heights and the height-18 fixed-point exception

Follow [G] §3, cases 1 and 2, and §3.2. Use §2.3 to treat physical M
with vacuum support contained in {1,J1}.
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

Following [G] §3.1, if n = 12 and the vacuum couples to 7, prove that coefficient is 1
by the vacuum positivity identity at label 2. Transpose gives the
same column coupling. Signed Galois covariance for ℓ = 5,7,11
determines the {1,7} and {5,11} blocks and the vanishing rows. Solve
the remaining 4,8 entries using SM = MS to obtain E6. Include the
case where the exceptional coupling was initially in the column:
use the transposed argument and symmetry of the resulting candidate.

*Needs:* §§1.1–1.4, 2.3; Mathlib finite sums and exact trigonometry.

### 3.3 The height-30 exception

Following [G] §3.3, if n = 30 and the vacuum couples to 11 or 19, first distinguish
the value of M_1,29. If M_1,29 = 1, the simple-current corner
identity makes the two exceptional coefficients equal, and
vacuum positivity at label 3 forces them to be 1; Galois units
7,11,13,17,19,23,29 recover the two E8 blocks and vacuum positivity
forces all other rows to vanish. If M_1,29 = 0, the inequalities at
labels 2,3,4 contradict the nonzero exceptional coupling. Handle
the initially column-only hypothesis by transposition. Supply exact
root-of-unity identities proving these inequalities and equalities.

*Needs:* §§1.1–1.4, 2.3; Mathlib finite sums, positivity and exact
root-of-unity/trigonometric comparisons.

### 3.4 Exhaustive classification, cardinality and diagonal multiplicities

Prove `physical_iff_candidate`: M is physical iff it belongs to the
explicit finite list of §0.3, as in [G] §1, Theorem. Deduce all physical invariants are symmetric. Count distinct
matrices: one when n is odd or n = 4; two for all other even n,
except three at n = 12,18,30. The A3/D3 coincidence is not counted
twice. Export decidable candidate membership and exact coefficient
evaluation, and uniqueness within the candidate list modulo this
explicit coincidence.

Compute the diagonal multiset, with a repeated label for each unit
of M_aa: A has all labels, permutation D has its odd labels and the
even fixed label, extension D has odd labels with n/2 repeated,
and E6,E7,E8 have their displayed diagonal blocks. For Mathlib’s
`CartanMatrix.A (n−1)`, `CartanMatrix.D (n/2+1)`, `CartanMatrix.E₆`,
`CartanMatrix.E₇` and `CartanMatrix.E₈`, compute the characteristic
polynomials by leaf elimination/Chebyshev recurrences. Prove their
eigenvalue multisets are 4 sin²(πm/(2n)), with m the corresponding
diagonal multiset: A has 1,…,n−1; D_l has 1,3,…,2l−3 together with
l−1; E6 has 1,4,5,7,8,11; E7 has 1,5,7,9,11,13,17; E8 has
1,7,11,13,17,19,23,29. These are the exponent multisets of the
named root systems, with Coxeter number n. Keep multiplicities,
in particular the repeated D-even exponent. The multiplicity statement
is this roadmap’s sharpening of [G] §1, which identifies only the labels
with nonzero diagonal coefficient.

*Needs:* §§0.3, 1.4, 3.1–3.3; Mathlib finite sets, lists,
`CartanMatrix.A`, `CartanMatrix.D`, `CartanMatrix.E₆`, `CartanMatrix.E₇`,
`CartanMatrix.E₈`, characteristic polynomials, Chebyshev polynomials
and real sine.

### Examples

There are three distinct physical matrices at each of n = 12,18,30,
and one at n = 4. At n = 6, D4 has diagonal label 3 with multiplicity 2.

### Dependencies

§3.1 uses §§1.2–1.4, 2.1–2.3; §§3.2–3.3 use §§1.1–1.4, 2.3;
§3.4 uses §§0.3, 1.4, 3.1–3.3.

## Layer 4: categorical comparison

### 4.1 SU(2) modular data and necessary full-centre coefficients

Take the semisimplified SL₂ tilting category over ℂ with
q = exp(πi/n), s = exp(πi/(2n)), the untwisted pivotal structure,
and simples T(a−1), a = 1,…,n−1. Consume QuantumGroupModularData §4.3 for the fusion, spherical, ribbon
and modular comparison, using its Layers 1–2 for trace and modularity
and §4.1 for the positive square-root normalization. Under the label
shift a ↦ a−1, its quantum dimensions, twists and unnormalized S become

d_a = sin(πa/n)/sin(π/n),
θ_a = exp(πi(a²−1)/(2n)),
S_cat(a,b) = sin(πab/n)/sin(π/n),
Dim(C) = n/(2 sin²(π/n)).

Transport these supplied formulas, including the balancing identity of
[EGNO] Proposition 8.13.8, to the labels of §0.1 and prove
S_cat/√Dim(C) = S. With TauCeti's inverse-twist convention
T_cat = diag(θ_a⁻¹), prove T = exp(πi/(2n)) T_cat⁻¹. Use §0.2
to transport their commutants.

For each algebra in the scope of FullCentresAndModularInvariants
§2.2 reindex its actual dual-index coefficient matrix by these
self-dual simples. Prove it is physical and hence one of §3.4's
matrices. Preserve the full-centre algebra and its Morita witness
in this comparison. This necessary-condition theorem does not
assert that every numerical candidate has a categorical realization,
or that two algebras with the same matrix are Morita equivalent.

*Needs:* §§0.1–0.2, 1.1, 3.4; QuantumGroupModularData Layers 1–2,
§§4.1, 4.3; QuantumGroupsAtRootsOfUnity §§2.2–2.3, 9.1–9.2, 10.1;
BraidedFusionAndModularData §§1.1–1.2, 2.1, 3.1–3.2;
FullCentresAndModularInvariants §2.2; Mathlib matrix reindexing.

### Examples

The vacuum has θ_1 = 1, while the numerical T_11 is exp(πi/(2n));
the scalar relation is essential even at the vacuum.

### Dependencies

§4.1 uses §§0.1–0.2, 1.1, 3.4 and the four supplier contracts above.

## Checks

- At n = 8, the uncorrected J^a(a) permutation has M_11 = 0;
  `D 8` instead fixes the vacuum.
- The coefficient 2 at the D4 fixed label distinguishes the extension
  matrix from an all-ones orbit block.
- The negative E7 quadratic form distinguishes numerical physicality
  from positive semidefiniteness.
- At the vacuum, the numerical and inverse-twist T entries differ by
  exp(πi/(2n)), as required by §4.1.

## Scope and ownership

Mathlib supplies native finite matrices, finite-dimensional inner
products, trigonometry, complex exponentials, roots of unity and
cyclotomic arithmetic, congruences, CRT and totient. Layers 0–3 add
the actual numerical modular data, its usable commutant theory and
the complete uniform classification, rather than assuming a custom
SU(2) formalization or an affine-character library. Any missing
specialized cyclotomic, arithmetic or exponent-table lemma is an
explicit target above. Layer 4 consumes the quantum-group and
braided/fusion suppliers and supplies its own exact comparison.

QuantumGroupModularData §4.3 owns sine orthogonality and the categorical
A1 modular-data formulas. Layer 1 transports that orthogonality before
proving its own positivity and finite-entry bound. Layer 4 owns the
label shift, T scalar/inverse comparison and necessary full-centre
consequence. FullCentresAndModularInvariants §2.2 owns the general
full-centre modular-invariance theorem.

## Exact supplier contracts

### From QuantumGroupModularData

§4.3 supplies the normalized sine matrix, its symmetry and orthogonality,
and the categorical A1 dimensions, twists, S and fusion formulas.
Layers 1–2 supply quantum trace transport and modularity, including even
heights; §4.1 supplies positive scalar normalization. §§1.1 and 4.1
consume these under k = n−2 and the one-based label shift.

### From QuantumGroupsAtRootsOfUnity

§§2.2–2.3 supply ribbon and pivotal tilting-category inputs; §§9.1–9.2
supply the negligible quotient and alcove simples; §10.1 supplies the
rank-one tensor rule. §4.1 uses these category identifications through
the QuantumGroupModularData comparison.

### From BraidedFusionAndModularData

§§1.1–1.2 supply categorical S and its nondegeneracy criterion; §2.1
supplies normalized modular data with inverse-twist T; §§3.1–3.2 supply
modular-invariant coefficient identities used by the full-centre supplier.

### From FullCentresAndModularInvariants

§2.2 supplies modular invariance of the actual dual-index coefficient
matrix of a full centre, with its algebra and Morita witnesses and all
its field and categorical hypotheses retained. §4.1 specializes it to
the fixed standard complex SU(2) category.

## References

- **[G]** Terry Gannon, *The Cappelli–Itzykson–Zuber A–D–E
  Classification*, [arXiv:math/9902064v2](https://arxiv.org/abs/math/9902064v2).
  Original TeX §1 gives the precise matrix problem and candidates;
  §2 states (2.1)–(2.6) and Lemmas 1–2, with a sketch for Lemma 1;
  the proofs of Lemma 2 and (2.5) are supplied in §§2.2 and 1.3 above;
  §3 gives the complete arithmetic reduction (3.1)–(3.4), the generic
  case and exceptional heights 12,18,30. §4 explicitly distinguishes
  this numerical A–D–E problem from other A–D–E classifications.
- A. Cappelli, C. Itzykson and J.-B. Zuber, *The A-D-E classification
  of minimal and A₁⁽¹⁾ conformal invariant theories*, Communications
  in Mathematical Physics **113** (1987), 1–26,
  [doi:10.1007/BF01221394](https://doi.org/10.1007/BF01221394).
  The theorem is the CIZ classification; [G] is the proof route here.
- **[EGNO]** P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
  AMS 2015: §§8.13–8.16 for S-data, balancing and modular identities,
  and Chapter 7 for module categories. These are consumed through
  the stated TauCeti roadmap suppliers, with the explicit SU(2)
  scalar/index comparison in §4.1.
