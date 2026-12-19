# Roadmap: modular data of quantum groups at roots of unity

**Summary.** Compute the ribbon-trace S-matrix and twist of the semisimple
quantum-group categories supplied by QuantumGroupsAtRootsOfUnity. Identify
the exact Weyl-sum formula, modularity and transparent simple objects at
all permitted roots of unity. Treat intermediate weight lattices and
ordinary modularization with explicit additional hypotheses. Supply a
finite type-A1 sine-matrix comparison and the field/phase dictionary.

QuantumGroupsAtRootsOfUnity explicitly leaves these modular-data topics
outside its scope. Its representation categories, tilting quotient,
non-negligible simples, ribbon structure and fusion multiplicities are
suppliers here. BraidedFusionAndModularData owns the generic trace,
nondegeneracy, Verlinde and Gauss-sum identities. This roadmap owns their
quantum-group specialization and finite root-system computations, rather
than another quantum-group or generic modular-category construction.

**Authorship and sources.** Jin-Cheng Guu (@jcguu95) selected and authorized
this scope, continuing the original Sol 6.1-assisted roadmap project.
This continuation is AI-assisted drafting and source review, based on the
public textbooks and papers in References.

## Conventions and input boundary

Work over ℂ with finite semisimple root data; first treat a simple root
system with full weight lattice P, then products and Q ⊆ X ⊆ P. A
reductive datum with a nonzero torus part can have infinitely many simples;
no fusion or modularity conclusion is made for that untruncated category.
Use the supplier's simple objects Vλ for the interior principal alcove,
its tensor unit λ = 0, duality λ ↦ −w₀λ and nonzero quantum dimensions.
The allowed alcove must be nonempty and the supplier's specialization
hypotheses must hold. A boundary Weyl module is negligible, not a new
simple with a dimension that may be divided by.

Normalize the invariant form so short roots have squared length 2; D is
long/short squared-length ratio. L is the least positive integer clearing
all pairings on P. L is not automatically the index [P:Q]. Let s be a
primitive lL-th root, q = sᴸ, l = ord(q), and ℓ = ord(q²); ℓ = l for odd l
and ℓ = l/2 for even l. The supplier uses ℓ, while Sawin uses l′ = ℓ.
The choice sᴸ = q alone does not imply primitive order lL. Applying
Sawin's full-weight-lattice table requires this source-compatible phase;
other extensions require an independently proved comparison.

Write powers with rational exponents as integer powers of s, using L.
Sawin's coproduct places the E Cartan factor in the other tensor leg from
QuantumEnvelopingAlgebras. The comparison must transport the coproduct,
R-matrix, braiding and ribbon operator together. Pin the phase and
orientation before identifying a trace with a displayed Weyl sum.

Use unnormalized Sλμ = tr(cμλ cλμ), so S₀λ = dλ. The twist is
`θλ = s^{L(λ,λ+2ρ)}`; 2ρ lies in Q even when ρ does not lie in X. Use
T = diag(θλ⁻¹), matching BraidedFusionAndModularData. A holomorphic
character T, a categorical twist and a scalar-normalized linear T are
different matrices until their comparison has been proved.

## Layer 1: quantum trace and the finite Weyl formula

### 1.1 Trace comparison and nonzero denominators

Compare the quantum trace of the supplied double braiding with the
specialized character evaluation Sλμ = dλ χλ(Ψ(qtrμ)). Prove the
comparison with the actual R and pivotal operators, including the
opposite-coproduct transport. Establish nonvanishing of the Weyl
normalizing denominator and of each alcove dimension under the stated
specialization hypotheses before forming a quotient.
*Needs:* QuantumGroupsAtRootsOfUnity §0.4 for quantum Weyl dimensions
and Layers 1–3 and 8–9 for the module/alcove/simple-family contracts,
especially §2.3 ribbon twist and §3.4 double-braiding scalars;
BraidedFusionAndModularData §1.1; PivotalSpherical Layer 10.
*Source:* Sawin §1 equation (2), §2 Proposition 2 and §6 Proposition 7.

### 1.2 Weyl alternating sum and twist

In the source-compatible phase and orientation, put
`Bλμ = Σw∈W ε(w) s^{2L(λ+ρ,w(μ+ρ))}`. Prove
Sλμ = Bλμ/B₀₀, dλ = Bλ₀/B₀₀ and
`θλ = s^{L(λ,λ+2ρ)}`. Derive the unit row, symmetry and duality
formulas from the same finite sums. Compare the supplier's Weyl product
for dλ with this ratio; neither normalization nor an overall phase may
be chosen independently for different rows. Explain the sign/conjugation
change if an R or orientation convention is reversed.
*Needs:* §1.1; QuantumGroupsAtRootsOfUnity §§0.4, 2.3 and 3.4
for the Weyl dimension, twist and specialized character scalar.
*Source:* Weyl character formula and Sawin §1 equation (2), §2 character
calculation, §6 Proposition 7. The ratio is the owned algebraic
specialization of those formulas, not a separate generic trace theorem.

### 1.3 Modular identities after nondegeneracy

When Layer 2 proves nondegeneracy, transport the generic identities
S² = Dim(C) E and the Verlinde formula to the Weyl matrix and supplied
fusion coefficients. Prove that the actual simple-label bijection and
unit/dual labels are used in this transport. At a degenerate root the
matrix formula still computes traces; the inverse and Verlinde
nondegenerate conclusions are not asserted for that full category.
*Needs:* §1.2, Layer 2, BraidedFusionAndModularData §§2.1–2.2.

## Layer 2: full-weight-lattice modularity at all allowed root orders

### 2.1 Two affine translation lattices

For full P prove the source affine translation lattice is
M = ℓQ∨ if D divides ℓ, and M = ℓQ otherwise. The larger trace-symmetry
group uses (l/2)Q∨. Determine the weight-preserving translations
((l/2)Q∨ ∩ P)/M and their induced interior-alcove isometries.
The highest-root and highest-short-root alcoves belong to the two
branches respectively. In particular 2D divides l implies the equality
of the two relevant symmetry groups; do not replace this condition by
an ambiguous assertion that the level is integral.
*Needs:* QuantumGroupsAtRootsOfUnity §§0.2–0.3 for the affine
translation groups and exact alcove dictionary.
*Source:* Sawin §2 Lemmas 1–2 and §6 Proposition 6.

### 2.2 Extra symmetries and transparent simples

Derive the full-P symmetry list from §2.1's weight-preserving translation
lattice, with Sawin Table 1's fundamental-weight numbering. The type-B
rows below correct the printed Table 1 and are owned lattice-computation
targets here, not an attribution to a corrected source edition.
For odd l it consists of Aₙ: λ(n+1)/2 when n is odd;
Bₙ: λn for every n; Cₙ: λ1; Dₙ: λ1 when n is odd and
λ1, λ(n−1), λn when n is even; E₇: λ7. For even l the only entries
are Bₙ: λn when D does not divide ℓ and n is even, and
Cₙ: λ1 when D does not divide ℓ. Types absent from the table have
no extra generators after the lattice calculation. Identify low-rank
coincident root systems through
the chosen datum rather than counting them twice.

For Bₙ use Q=ℤⁿ, P=ℤⁿ∪(ℤ+½)ⁿ and Q∨=½Dₙ, where
Dₙ consists of integer vectors with even coordinate sum. For odd l,
`(l/2)Q∨∩P=lP`, strictly larger than M=lQ for every n. For even
l=2ℓ with ℓ odd, the nonintegral coset of `ℓQ∨∩P` exists exactly when
n is even: an all-odd vector belongs to Dₙ exactly in that case. The
signed reverse-coordinate Weyl element maps the unit alcove label to
`(l−2n)λn` for odd l or `(ℓ−2n)λn` for the even-l exceptional branch.
Prove alcove preservation and trace comparison with these exact
translations under the original nonempty-alcove hypotheses.

Prove these symmetries account for proportional trace-S rows; their
images of the unit are invertible transparent simple objects and form
the finite group of alcove symmetries modulo the affine Weyl group.
Compute their twists and signed dimensions from Layer 1. Prove
modularity when there are no extra generators, including the 2D|l branch.
*Needs:* §§1.1–1.2, §2.1, supplied fusion/alcove action and generic
nondegeneracy criterion BraidedFusionAndModularData §1.2.
*Source:* Sawin §6 Table 1, Propositions 6–7 and Theorem 6.

The negative-dimension cases in that theorem must be retained: odd l
with Aₙ n ≡ 1 mod 4, Bₙ n ≡ 1 or 2 mod 4, Cₙ, Dₙ n ≡ 2 mod 4 or E₇;
and even l with Bₙ, ℓ odd, n ≡ 2 mod 4, or Cₙ with ℓ odd.
The type-B sign corrections are derived from §1.2's Weyl product: at
`(l−2n)λn` for odd l the short roots contribute (−1)ⁿ and the long
sums contribute `(−1)^(n(n−1)/2)`, so d is `(−1)^(n(n+1)/2)`.
At `(ℓ−2n)λn` for even l with ℓ odd and n even, only the long sums
contribute that sign. Prove these cancellations with the same nonzero
Weyl denominators. They differ from Sawin's printed Theorem 6.
Sawin's ordinary/spin quotient statement has exceptions here. A spin
quotient is not declared to be an ordinary modular category; the
ordinary quotient in Layer 3 has independent Tannakian hypotheses.

**Checks:** B₃ at l=9 has eight alcove weights; the row of 3λ₃ is the
unit row and d=1, so the full matrix is singular. B₂ at l=10 (ℓ=5)
has labels 0,λ₂ and S=`[[1,−1],[−1,1]]`, d_(λ₂)=−1. Compare the
same datum as C₂, where λ₂(B₂)=λ₁(C₂). These exact Weyl-sum controls
do not replace the general lattice and sign proofs.

### 2.3 Semisimple products

Compare the category and trace data for orthogonal products of root
systems with the supplied braided Deligne product. Construct the product
pivotal structure here and prove multiplicativity of pivotal traces,
including d_(X⊠Y)=d_X d_Y. Prove product
formulas for simples, d, θ, S and transparent centre, and deduce
modularity exactly from that of each factor. Transport compatible
primitive phases factorwise. Full-P simple-factor Table 1 alone does
not settle a non-product intermediate lattice.
*Needs:* §§1.2, 2.2; BraidedFusionAndModularData §0.2's braided
Deligne product and PivotalSpherical §6.4's Deligne product of fusion
categories and its simple classes. The
unbraided finite Deligne product is supplied by FiniteTensorAndExactModuleCategories.

## Layer 3: intermediate lattices and ordinary modularization

### 3.1 The actual X-labelled fusion subcategory

For Q ⊆ X ⊆ P consume QuantumGroupsAtRootsOfUnity §1.7's change
of root datum and §§9.2–9.4's category for the datum with lattice X.
That supplier constructs the weight-X full subcategory, monoidal/dual
comparison, tilting and ribbon structures. Use its phase
`s_X=s_P^(L_P/L_X)`; its order is not assumed equal to the full-P phase
order. Prove the restricted quantum-trace comparison in these conventions.
Its S matrix is the restricted
trace matrix, not the inverse or modular normalization of the full one.
Compute its centre independently: restricting the labels can create
new transparent objects. Do not apply full-P Table 1 as a classification
of this smaller category's centre.
*Needs:* Layer 1; QuantumGroupsAtRootsOfUnity §§1.7 and 9.2–9.4;
BraidedFusionAndModularData Layer 0. The X-labelled category and its
closure remain with the quantum-root supplier.

### 3.2 Transparency without a trace-cancellation shortcut

For each λ in this subcategory prove transparency iff, for every
allowed μ and every ν with Nλμ^ν > 0, θν = θλ θμ. Use balancing
on each actual simple summand of Vλ⊗Vμ. This criterion uses operator
identity rather than cancellation in a scalar trace. Derive exact
finite lattice/phase tests and the resulting transparent subgroup or
subcategory, retaining every root-order and intermediate-lattice case.
A condition Sλμ = dλdμ alone is not used as an unconditional substitute
for double-braiding identity in a nonunitary trace calculation.
*Needs:* §3.1, supplied semisimple decompositions and ribbon balancing.

### 3.3 Ordinary quotient and fixed-point resolution

Under an identified full transparent centre equivalent to Rep(G),
with the required Tannakian symmetric structure, θ_b=1 and
d_b equal to the positive integer dimension of the corresponding
G-representation for every transparent simple b,
construct ordinary modularization through the regular commutative
algebra and the de-equivariantization supplier. Prove that the
resulting braided category has trivial transparent centre, and hence
is modular. Verify dimensions, tensorators, pivotal/ribbon descent
and the quotient trace comparison. These are hypotheses to prove
for the actual centre. In the pointed specialization these dimensions
are 1; that condition is not imposed on a nonpointed Rep(G).

For the pointed centre computed in Layer 2, use ConcreteFusionCategories
§§2.1–2.2 with its quadratic form q and full centre subgroup B, requiring
`B⊆rad(b_q)` and `q|_B=1`. No arbitrary symmetric-category Tannakian
recognition is attributed to that supplier. For a nonpointed centre the
identified symmetric equivalence with Rep(G) remains an explicit
hypothesis to prove for the actual category.

For this quantum category C_orig, apply [DGNO] Proposition 4.56(i),
(iii)–(iv) to E=C_orig′=Rep(G). Centrality makes the crossed grading
trivial, so the quotient C_quot equals its neutral component; (iii)
gives C_quot′=Vec. Compare this actual regular-algebra quotient,
its braided descent and spherical structure with the supplied
de-equivariantization. The general full-centre de-equivariantization
statement belongs with TensorGroupActionsAndEquivariantization Layer 3;
it is recorded here only for this quantum specialization, not claimed
as a new generic quantum theorem.
Bruguières' paper is the original modularization reference.

Identify quotient simples through the actual module/stabilizer
and cocycle data, including fixed points. An orbit sum of S rows
without fixed-point resolution is not a complete quotient S matrix.
Compute the resulting S, twist and fusion data from the quotient.
For centres failing these ordinary hypotheses record the obstruction;
no ordinary modularization is inferred from a spin construction.
*Needs:* §3.2; TensorGroupActionsAndEquivariantization §§2.1 and 3.2
for de-equivariantization and braided descent; ConcreteFusionCategories §§2.1–2.2 for pointed
centre recognition and the isotropic braided quotient;
BraidedFusionAndModularData §1.2. The concrete quotient trace and
fixed-point calculations are owned here.

## Layer 4: exact fields, normalization and type A1

### 4.1 Cyclotomic trace field and scalar normalization

Set K=ℚ(s) for the fixed primitive phase s.
Prove raw S, d and θ lie in ℚ(s) through the integer-exponent formulas
and nonzero B₀₀. No integrality of a ratio follows from this field
inclusion alone. Put Δ² = Σλ dλ², choose the positive real Δ in the
modular case via the generic global-dimension positivity theorem,
and set sMat = S/Δ. The normalized entries lie in ℚ(s,Δ);
claiming they already lie in ℚ(s) requires an additional proof.

This Weyl-field calculation applies to the original quantum category and
its X-labelled full subcategories. For an ordinary modularization C_quot,
construct a finite extension K_quot/K defining the regular algebra, its
multiplication and the resolved simple-module idempotents. Prove split
quotient and ribbon descent over K_quot and its scalar-extension comparison
with the actual ℂ category C_quot. Construct this field from the finite
algebra/module and stabilizer-cocycle data of §3.3; existence and the
chosen splitting field are owned targets, not inferred from orbit sums.
The quotient S and twist lie in this proved K_quot; normalized quotient S
may additionally require its own dimension square root. They are not
asserted to lie in K merely because the pre-quotient Weyl matrix does.

With τ± = Σλ θλ^±1 dλ², prove the specialized identities
τ+τ− = Δ² and (S T)³ = τ− S². If κ³ = τ+/Δ,
then tMat = κT satisfies (sMat tMat)³ = sMat² and sMat⁴ = I.
The scalar root choice is explicit. Proving a finite-order scalar,
a cyclotomic normalized field and an effective congruence conductor
requires its own arithmetic input; an arbitrary cube root does not
supply them. ModularRepresentationCertificates §§1.3 and 4.2
check supplied scalar-lift and finite-quotient witnesses;
ModularDataClassificationCertificates §2.1 takes finite level and
signed-permutation Galois laws as hypotheses. Neither supplier proves
these hypotheses for the actual quantum data. Prove here that the
chosen phase τ+/Δ and κ have finite order, and establish the actual
lift's congruence-kernel containment with a proved level and its
finite-quotient representation, using Dong–Lin–Ng Theorem II(i), printed
p. 2124 in the published version. Discharge that the actual nondegenerate
quantum category is modular over ℂ; equip it with Mathlib’s
`CategoryTheory.reverseBraiding` (the `revBraided` of
BraidedFusionAndModularData §0.2). Prove that the inverse twist is a ribbon
structure for it with the same pivotal structure, spherical trace and dimensions.
The source's §1.3, printed p. 2128, defines s̃_ij with a dual on i and
t̃=diag(θ). Prove for the reversed category that s̃=S, t̃=T and p⁺=τ−
in this roadmap's conventions. Thus (sMat,κT) is a modular representation
of that reversed category, with the scalar lift matched explicitly;
κ³=τ+/Δ=Δ/τ− gives the required normalization. Apply Theorem II to this
representation, not to an unmatched projective lift of the original category.
The theorem then gives n=ord(κT), N∣n∣12N with N=ord(T); its part (ii)
gives the cyclotomic field. Finite order of κ and τ+/Δ follows by comparing
κT with T. Finite level and cyclotomic rationality are conclusions of
this theorem, not additional hypotheses. These quantum-specialization targets are not
consequences of the two-generator relations alone. Compare Galois transport with the primitive-root
and matrix-basis conventions; ordinary entrywise conjugation does
not automatically preserve the selected positive normalization.
Take C_K to be QuantumGroupsAtRootsOfUnity §§9.2–9.4's category
C(G,q,s) at k=K, under the same characteristic-zero and Sawin
bound hypotheses. Its alcove labels and split simple endomorphisms are supplied there;
braiding and twist come from §§2.2–2.3 and descend through §9.1. Apply
§9.5 over ℂ to C_orig, with its algebraically closed characteristic-zero
and Sawin-bound hypotheses. Transport fusion multiplicities to C_K only
through the ribbon scalar-extension equivalence and split-simple Hom
comparison proved below. The residue-field hypothesis of §9.1 gives splitness. Do not construct a second
K-linear ribbon category. Own here the specified ribbon equivalence
C_K ⊗_K ℂ ≃ C_orig at the chosen embedding: compare the actual
specialized tilting modules and finite Hom spaces under scalar extension. Prove the negligible trace ideal
commutes with this scalar extension by the finite trace-pairing kernel
comparison; do not infer it from the numerical matrix formulas alone.
Identify the scalar-extended braiding, twist, traces and fusion channels
with the actual supplied category C_orig. This comparison consumes Layer 1
and the root specialization suppliers; it does not require the later
integral matrix model or a characteristic-p category.

For a cyclotomic automorphism σ(s) = sᵃ, gcd(a,lL) = 1, first transport
this K-model along the specified field embedding, then compare its
complex scalar extension with the category at the transported primitive
phase. Prove the semilinear comparison of the actual quantum-group
operators and induced simple-label action before using a signed-permutation
description of normalized S. For the nondegenerate full quantum data prove the
actual signed-permutation identity σ(sMat)·sMat⁻¹: multiply λ+ρ
by a, return it to the alcove using the affine Weyl action, and
retain its Weyl sign and all normalization phases. Establish the
permutation and any exceptional root-order hypotheses, rather than
taking them from an admissibility predicate. An X-labelled restriction
or resolved quotient needs its own label-closure and trace comparison;
this full-alcove identity is not automatically inherited.
A cyclotomic automorphism is not a specified
automorphism of all ℂ, nor by itself an equivalence of arbitrary ℂ-linear
categories. The raw Weyl-matrix Galois identity follows separately by
applying σ to its finite formula. The positive real square root in the
target need not equal σ(Δ). Fusion integers are compared through actual
multiplicities, not through a rounded Verlinde sum. The generic
signed-permutation certificate arithmetic retains its existing modular-data
owner; ModularDataClassificationCertificates §2.1 consumes these laws
as hypotheses. The quantum root/phase realization and scalar-extension
comparison are owned here, while C_K retains its quantum-root owner. Source for
the modular-representation Galois laws: Dong–Lin–Ng, Theorem II(ii)–(iv);
its actual modular-category and modular-representation hypotheses are
discharged for the reversed category and the same (sMat,κT) lift above.
Transport the signed-permutation and Galois laws through this source
normalization comparison; its simple labels and twist-order N are unchanged.
Finite level and cyclotomic rationality are conclusions of parts (i)–(ii);
source normalization and the chosen matrix realization
still require comparison and do not follow from a Weyl sum.

For C_quot use the proved K_quot-model and a specified field embedding
K_quot → ℂ extending the cyclotomic embedding. The extension need not
preserve K_quot as a subfield of ℂ. Prove transport of the regular algebra,
local modules and resolved simple labels before comparing the quotient
matrices; fixed-point resolution remains part of the comparison.

*Needs:* §§1.2, 2.2 and 3.3; QuantumGroupsAtRootsOfUnity §§2.2–2.3 and 9.1–9.5;
BraidedFusionAndModularData §§0.2 and 3.1–3.2; ModularRepresentationCertificates
§§1.3 and 4.2; ModularDataClassificationCertificates §2.1. These last
two suppliers consume the arithmetic witnesses proved or explicitly
assumed above; they do not supply the missing quantum hypotheses.

### 4.2 Matrix integral models and exceptional primes

Construct the raw S, dimension and twist matrices over
R = ℤ[s,s⁻¹,B₀₀⁻¹], with exact specialization to ℂ. Prove
specialization agrees with Layer 1 and that every required identity
with denominator cleared holds over the indicated ring. For primes
where B₀₀, the total dimension or a chosen normalization becomes
noninvertible, state which specialization and nondegeneracy arguments
fail. Normalized data require adjoining Δ and its inverse, with the
selected relation and embedding. Do not infer integral S entries over
ℤ[s] merely from cyclotomic field membership.

These are integral models of the finite matrix data. A characteristic-p
modular-category construction or an integral ribbon-category model
requires separate categorical base-change and semisimplicity theorems;
the matrix specialization is not their substitute.

For C_quot, construct a localization of the integer ring of the proved K_quot
that contains the regular-algebra structure constants, resolved
idempotents and quotient matrix entries. Clear their finitely many
algebraic denominators and state the excluded primes explicitly.
Prove specialization of these finite data agrees with §3.3. A ring
model for the original Weyl matrix is not already a ring model for C_quot.
*Needs:* §1.2, §4.1; the exact cyclotomic field and its integer ring
`NumberField.RingOfIntegers`, and `Localization.Away` for the finitely
many denominator inversions;
QuantumEnvelopingAlgebras §3.2 integral specialization for the semilinear
operator comparison, with its exact base-change hypotheses.

### 4.3 Type A1 formulas and native targets

For k ∈ ℕ set ℓ = k+2, q = exp(πi/ℓ), l = 2ℓ and L = 2.
The source-compatible s is exp(πi/(2ℓ)). Labels are a = 0,…,k.
Prove the actual category comparison gives

- dₐ = sin((a+1)π/ℓ)/sin(π/ℓ);
- Sₐᵦ = sin((a+1)(b+1)π/ℓ)/sin(π/ℓ);
- sMatₐᵦ = sqrt(2/ℓ) sin((a+1)(b+1)π/ℓ);
- θₐ = exp(πi a(a+2)/(2ℓ)), and Tₐₐ = θₐ⁻¹;
- Nₐᵦᶜ = 1 iff |a−b| ≤ c ≤ min(a+b,2k−a−b) and
  a+b+c is even, and 0 otherwise.

Prove the sine orthogonality, nonzero unit row, finite Verlinde sum
and `Tₐₐ^{4ℓ} = 1`, including k = 0. Match these labels and fusion
multiplicities to the existing rank-one root-of-unity category.
`Suggested.lean` states `normalizedS_square`, `verlinde` and
`inverseTwist_order` on finite Mathlib matrices. Its proofs are omitted;
finite-matrix elaboration does not prove the general category comparison.
*Needs:* Layers 1–2; QuantumGroupsAtRootsOfUnity §10.1 rank-one
specialization and tensor rule; the finite sine specialization of §1.2.

## Ownership, layer dependencies and acceptance

Root-system/quantum-algebra constructions, type-1 modules, tilting,
negligible quotient, alcove simples and fusion rules retain their
existing owners. Generic tensor-group actions, fusion centralizers,
modular identities and lift/congruence theorems retain theirs. This
roadmap owns quantum trace/formula transport, root/lattice modularity,
concrete transparent-centre and quotient calculations, the quotient
splitting fields and quantum/quotient scalar-extension comparisons, and
the A1 finite formulas. External VOA constructions are not required.

Layer dependencies: quantum-root and generic spherical/modular suppliers;
Layer 1; Layer 2 and §3.1; §3.2; §3.3; Layer 4. Within §4.1, the
supplied split K-model and owned scalar-extension comparison precede categorical Galois
transport; §4.2 depends on the finite formulas, not conversely. Lift/congruence arithmetic
consumes quantum modular data after nondegeneracy and does not feed
back into its own modularity proof. All source hypotheses, phase
choices, quotient exceptions and intermediate-lattice obligations
must remain explicit in statements.

The three finite native statements and each owned category/root-system
target require proofs. The finite A1 sine identities do not imply the
general quantum-category, centre or modularization comparisons.

## References

- Stephen F. Sawin, *Quantum groups at roots of unity and modularity*,
  J. Knot Theory Ramifications 15 (2006), 1245–1277;
  arXiv:math/0308281v2. Primary locators: §1 equation (2),
  §2 Lemmas 1–2 and Proposition 2; §6 Table 1, Propositions 6–7,
  Theorems 5–6. The type-B symmetry/sign rows of §2.2 are independent
  lattice/Weyl-product corrections to the printed arXiv table and theorem;
  no agreement with a corrected journal edition is asserted.
- Chari and Pressley, *A Guide to Quantum Groups* (1994),
  Weyl characters and root-of-unity representation conventions,
  through the existing quantum-group suppliers.
- Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories* (2015),
  §§8.13–8.16 and 8.20, through PivotalSpherical and
  BraidedFusionAndModularData; the generic identities remain
  those suppliers' targets.

- Drinfeld, Gelaki, Nikshych and Ostrik, *On braided fusion categories I*,
  arXiv:0906.0620, Proposition 4.56(i), (iii)–(iv): the central
  de-equivariantization and its exact centre comparison.
- Alain Bruguières, *Catégories prémodulaires, modularisations et invariants
  des variétés de dimension 3*, Math. Ann. 316 (2000), 215–236,
  https://doi.org/10.1007/s002080050011. The numbered quotient argument
  used here is the [DGNO] proposition above.
- Dong, Lin and Ng, *Congruence property in conformal field theory*,
  Algebra & Number Theory 9 (2015), Theorem II(i)–(iv), printed p. 2124,
  and §1.3, printed p. 2128, in the published version,
  https://doi.org/10.2140/ant.2015.9.2121; consumed with its
  modular-category and modular-representation hypotheses, after the
  reversed-braiding/inverse-twist normalization comparison above.
