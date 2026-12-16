# Finite type-A VOA realization

## Summary

Construct moderately rational complex VOAs realizing the finite braided
type-A categories O_(u,v)(sl_N), with N≥2, u≥N, v≥1 and gcd(v,uN)=1.
The conclusion is a braided equivalence with the actual ordinary-module
category, without a unitarity or CFT-type assumption. Develop the
admissible affine and principal-W module interfaces, finite conformal
extensions, level-rank duality, pointed lattice factors and arithmetic
induction as reusable mathematics. This is the finite/truncated
realization scope. General infinite SL_N reconstruction and general
even-N ribbon realization are not conclusions of this roadmap.

The primary construction source is Creutzig–Gannon–Yang,
*Classification and VOA reconstruction of braided fusion categories
of type sl_N*, arXiv:2611.41450v2, §§3.1 and 4.2–4.3.
The targets below specify actual fields, module actions, algebra
multiplications and equivalence functors; a matching fusion ring,
S/T matrices or an abstract category is not a VOA realization.

## Conventions and ownership

Use the canonical conformal VOA and all-mode weak/ordinary modules in
VertexOperatorAlgebrasAndTensorCategories. Moderate rationality is its
§10.4 predicate; regularity and vertex tensor category structure are
separate properties proved for each construction. Integer conformal
grading is lower bounded with finite pieces, and need not be nonnegative.
Ordinary module weights may be nonintegral. Keep admissible level
grading distinct from actual L(0)-eigenspaces.

For N≥2, u≥N, v≥1 and gcd(u,v)=1, set k=−N+u/v and let O_(u,v)(sl_N) be the full category of
ordinary modules of the actual simple affine VOA L_k(sl_N), with the
specified tensor structure. Its labels are P⁺_(u−N), dominant integral
sl_N weights whose sum of Dynkin coefficients is at most u−N.
The vacuum label is 0. The integer degree is
deg(λ)=Σ_(i=1)^(N−1) iλ_i, reduced modulo N when a cyclic group is used.
Set O_(u,v)(sl_1)=Vec by an explicit unit-category convention; no
principal sl_1 BRST theorem is invoked.

Reverse braiding means c^rev_(X,Y)=c_(Y,X)⁻¹ and, for ribbon categories,
the reversed twist is θ⁻¹. Write C_A^loc for actual local modules over
a specified connected étale algebra A. Every equivalence includes its
underlying functor, tensor constraints and coherence; ribbon refinements
compare the actual twists. Scalar conjugation acts on explicit finite
coefficient models, not on a VOA by applying an arbitrary field
automorphism to its analytic structure.

AffineLieAlgebras §§A6.5–A6.6 owns quantum BRST and principal minimal
series. VertexOperatorAlgebrasAndTensorCategories §§10.4–10.6 owns the
finite extension and regularity bridge. This roadmap owns their
type-A comparisons, explicit gluing and realization. The finite fusion
classification input is TypeAFusionReconstruction; the lattice input
is IntegralLattices. Classical W-algebras or critical centers do not
replace quantum principal W. Keep the construction acyclic: canonical
VOA/BRST → modules and finite extension → type-A comparisons →
gluing/level-rank → arithmetic realization.

## Layer 0: construction-ready conformal extensions

### 0.1 Regular moderate bases and closure

Construct the unit VOA ℂ and its ordinary category Vec, and record the
actual lower-bounded graded carriers, fields and regularity data for
the principal minimal-series and positive-definite even-lattice bases.
Use the canonical regularity and extension suppliers to prove tensor
product closure and finite local extension closure on these same
carriers. For each étale algebra used below, construct the invariant
nondegenerate pairing, nonzero categorical dimension, integer weights and finite-support multiplication;
derive injective unit, simplicity, self-contragredience, rationality and
C₂ cofiniteness separately. Preserve the chosen vertex tensor structure
through each extension, including the exhaustive ordinary-module
comparison. These outputs, stronger than the moderate predicate alone,
are the inputs to the induction.

*Needs:* VertexOperatorAlgebrasAndTensorCategories §§10.4, 0.3c, 10.5, 10.6;
AffineLieAlgebras §A6.6; Mathlib finite direct sums and linear algebra.

### 0.2 Canonical diagonal algebra and cancellation

For a finite ribbon category C, construct the connected étale diagonal
algebra D_C=⊕_i X_i*⊠X_i in C^rev⊠C, with multiplication from the
actual evaluation, coevaluation, fusion decomposition and dual bases.
Prove independence of dual bases, associativity, unit, commutativity,
separability, trivial twist and the nondegenerate invariant pairing.
For nondegenerate C, prove (C^rev⊠C)^loc_(D_C)≃Vec, and the natural
braided equivalence ((C^rev⊠C)⊠D)^loc_(D_C⊠1)≃D. State and prove
the forgetful/induction formulas and FP-dimension comparison, including
the unit category. This categorical algebra is not itself a VOA.

*Needs:* PivotalSpherical §§6.2, 6.4, 10.1, 11.1;
FiniteTensorAndExactModuleCategories §§0.1–0.5, 2.1–2.2;
FullCentresAndModularInvariants §1.2; BraidedFusionAndModularData §§0.2, 1.2;
Mathlib rigid duals and algebra objects.

## Layer 1: admissible affine modules and quantum normalization

### 1.1 Actual ordinary affine category

For u≥N≥2 and gcd(u,v)=1 with v>0, construct L_(−N+u/v)(sl_N)
as the simple quotient of the canonical affine vacuum and its actual
ordinary modules L_(u,v)(λ), λ∈P⁺_(u−N). Prove simplicity,
exhaustiveness, irredundancy, contragredients and finite-dimensional
Hom spaces. Construct their ordinary tensor products and analytic
intertwiner comparison, then the ribbon equivalence with the correctly
normalized semisimplified type-A quantum category at q=exp(πiv/u)
with s=exp(πiv/(Nu)) and sᴺ=q,
including the specified root choice and possible extra transparent
objects. The admissible affine VOA is not asserted rational on every
weak module merely because its ordinary category is semisimple.
Source: 2611.41450v2 Theorem 3.1.2; Arakawa's admissible affine
category-O rationality and the ordinary tensor correspondence.

*Needs:* AffineLieAlgebras §A6.2;
VertexOperatorAlgebrasAndTensorCategories §§0.3a, 1.1, 1.2b, 3.0, 8.1, 9.2a, 9.2b;
QuantumGroupModularData §§1.1, 1.2, 3.1.

### 1.2 Same-label modular data and parameter transport

Compute the actual affine conformal weights, θ_λ=exp(2πih_λ),
categorical dimensions and Hopf-link S, with vacuum normalization
distinguished from character S and central-charge-normalized T.
Prove the categorical/character comparison on the same modules.
Under gcd(v,uN)=1 derive nondegeneracy and the finite type-A fusion
rules. Prove the braided parameter-change equivalence when positive
v and p are congruent modulo uN, with all sign/root conventions
checked against the finite classification; prove the reversed-braiding
comparison used by level-rank separately. A common fusion ring or
Galois-conjugate S/T is insufficient without the type-A recognition
hypotheses and their coefficient-model proof.

*Needs:* §1.1; QuantumGroupModularData §§1.2, 1.3, 2.2, 4.1;
TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2.

## Layer 2: principal-W tensor factors

### 2.1 Left and right factors of the actual W-algebra

For coprime u,v≥N≥2 use the actual W_(u,v)(sl_N) of the BRST
supplier, with simples W(λ,μ) modulo simultaneous rotation.
Construct the full tensor subcategories generated by W(λ,0) and
W(0,μ), and the braided equivalences from O_(u,v)(sl_N) and
O_(v,u)(sl_N), respectively. Prove locality/centralization of the
two images and W(λ,0)⊗W(0,μ)≃W(λ,μ), with fusion and all-map
comparisons. Compute left and right character/categorical S and twists
with u and v exchanged in the right factor. Identify overlaps via
the simultaneous simple-current action. For odd N prove the ribbon
refinement in the source; for even N retain the explicit order-two
degree character relating the spherical structures, rather than call
the braided equivalence ribbon without a twist comparison.
Source: 2611.41450v2, principal-W factor discussion in §4.2.

*Needs:* AffineLieAlgebras §A6.6; §§1.1, 1.2;
VertexOperatorAlgebrasAndTensorCategories §§6.3a, 10.1, 10.2, 10.3.

### 2.2 Root-lattice factor and free label orbits

Describe the root-lattice subcategory P⁺_(v−N)∩Q explicitly and
prove its centralizer and nondegeneracy when gcd(v,N)=1.
Prove that the J_v action on P⁺_(v−N) is free under this
coprimality hypothesis and give canonical orbit representatives,
orthogonality of actual simple Hom spaces and the relevant induction
Hom adjunction. Keep the quotient by simultaneous rotation distinct
from equality of arbitrary weight labels. These label and Hom
calculations are used before dimension counting in W-gluing.

*Needs:* §2.1; Mathlib type-A weight and root lattices, cyclic group actions
and finite semisimple linear categories.

## Layer 3: gluing and level-rank duality

### 3.1 Two-W gluing with actual pair-labelled local simples

Assume u,v,w≥N≥2, gcd(u,v)=gcd(v,w)=gcd(v,N)=1 and
u≡−w (mod v). In W_(u,v)-modules ⊠ W_(v,w)-modules construct

A=⊕_(μ∈P⁺_(v−N)∩Q) W_(u,v)(0,μ)* ⊠ W_(v,w)(μ,0).

Supply its multiplication, unit, connected étale structure, trivial
twist and pairing from the braid-reversed factor correspondence.
Prove that the induced objects
F_A(W_(u,v)(λ,0)*⊠W_(v,w)(0,ν)) are local, simple and exhaustive.
Give their actual Hom spaces: after fixing the proved orbit
representatives, Hom is ℂ for equal label pairs (λ,ν)=(λ′,ν′)
and zero for unequal pairs. Prove this with the induction adjunction
and free label orbits before using FP dimensions. Construct the
braided equivalence of local modules with
O_(u,v)(sl_N)⊠O_(w,v)(sl_N) and its coherent object/map formulas.
Apply §0.1 to obtain a regular moderately rational VOA realizing
that product. Source: 2611.41450v2, theorem `gluetwowalgebra`.
No gcd operation is defined on weight labels.

*Needs:* §§0.1, 1.2, 2.1, 2.2;
VertexOperatorAlgebrasAndTensorCategories §§10.5, 10.6;
Mathlib algebra induction and local-module adjunctions.

### 3.2 Pointed level-rank algebra and reversed direction

Let M,N≥2, u=M+N and gcd(v,uMN)=1. Define the metric cyclic
group ℤ/(MN) with q_v(a)=exp(πiv a(MN−a)/(MN)), prove it is
well-defined and nondegenerate, and construct the corresponding
pointed ribbon category P_(MN,v). In
O_(u,v)(sl_M)^rev⊠P_(MN,v) construct

B^v=⊕_(i=0)^(M−1) L_(u,v)(Nω_i)⊠e_(Ni),

where ω₀=0. Prove its connected étale algebra structure and trivial
twist, with explicit cyclic multiplication and pairing. Construct the
ribbon equivalence of local B^v-modules with O_(u,v)(sl_N),
including the alcove/Young-transpose and degree map, induction,
orbit identifications and exhaustion. Identify the underlying
induced image of λ using L_(u,v)(λᵗ)⊠e_deg(λ)*; specify the
Young-transpose normalization before treating it as an alcove label.
Prove the v=1 conformal-embedding comparison and transport the
actual finite algebra/coherence data to general v. Prove the reversed
version, using P^rev and reversed twists, needed to realize the next
rank from the preceding one. When M=1 or N=1 replace the affine
rank-one side by Vec and prove the pointed level-one specialization
directly; do not apply a principal-W theorem stated for rank≥2.
Source: 2611.41450v2 theorem `lrduality`, Ostrik–Sun level-rank duality.

*Needs:* §§0.2, 1.2; TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2;
ConcreteFusionCategories §§2.1, 2.2; Mathlib cyclic groups and separable algebra objects.

## Layer 4: lattice realization and categorical cancellation

### 4.1 Positive-definite lattice models of pointed factors

For a finite nondegenerate metric abelian group (G,q), construct a
positive-definite even lattice L and an isometry of its discriminant
quadratic form with (G,q), allowing rank enlargement in the prescribed
signature class. Derive existence from the strict-rank form of
Nikulin's lattice theorem; match its ℚ/ℤ half-norm convention with
the exponential quadratic form. Use the actual lattice VOA V_L and
modules V_(L+λ), their fields, ordinary weights, fusion, braiding
and twists to construct the ribbon equivalence with the pointed
category. Prove regularity, self-contragredience and C₂ cofiniteness
of the same V_L. Include the trivial group/rank-zero unit model and
the reversed metric form needed in §3.2, without imposing a fixed
rank that might violate the existence theorem.

*Needs:* Tau Ceti IntegralLattice.DiscriminantGroup and discriminantQuadraticModule;
IntegralLattices §§1G, 1H, 5B;
VertexOperatorAlgebrasAndTensorCategories §§0.3c, 6.3a, 10.2, 10.3;
ConcreteFusionCategories §§2.1, 2.2; Mathlib finite abelian groups.

### 4.2 Realization-preserving diagonal cancellation

Given regular moderately rational realizations of C^rev and C⊠D
for finite nondegenerate C with ribbon equivalences on the indicated
C factors, form the actual tensor-product VOA and
transport D_C⊠1 from §0.2 through the specified braided equivalence.
Verify trivial *conformal* twist, integer weights and invariant pairing
in the module category. For the specific type-A inputs of §6.2, prove
the twist matching from the actual W, affine and cyclic formulas before
applying this theorem. A pointed correction uses §5.1 with its explicit
order-two character and actual lattice module; it does not grant a
general spherical change of a nonpointed category. Construct the
extension by §0.1 and its exhaustive ordinary-module equivalence
with D. The conclusion includes the actual regularity data reused by
the induction. A braided equivalence without the twist calculation
does not suffice to transport a VOA extension algebra.

*Needs:* §§0.1, 0.2, 4.1, 5.1;
VertexOperatorAlgebrasAndTensorCategories §§10.5, 10.6.

## Layer 5: conformal flow and the induction base

### 5.1 Pointed spherical changes on actual lattice VOAs

For a positive-definite even lattice L and h∈L* with 2h∈L,
set ω_h=ω+h_(−2)1 on the same vertex algebra. Prove the actual
Virasoro formula L_h(n)=L(n)−(n+1)h(n), unchanged translation,
central charge rank(L)−12⟨h,h⟩ and L_h(0)=L(0)−h(0).
Complete the square on every momentum coset to prove finite weight
spaces and a uniform lower bound; prove integer weights on V_L
using h∈L*. Compare the actual ordinary modules, products and
braiding, and compute θ_h(λ)=θ(λ)exp(−2πi⟨h,λ⟩).
Prove simplicity, self-contragredience using 2h∈L, regularity and
C₂ cofiniteness of the shifted VOA. The identity on the underlying
vertex algebra preserves fields and translation but changes the conformal
vector. Build the weak-module identification directly and prove ordinary
closure from the lattice weight formula, rather than apply a conformal-VOA
isomorphism theorem. Realize every order-two character
change of spherical structure on a pointed category by such an h,
using the nondegenerate discriminant pairing. This concrete theorem
does not assert ribbon reconstruction for all even-rank type-A
categories. Source: 2611.41450v2 final discussion; Laber–Mason,
*ℂ-graded vertex algebras and conformal flow*, §§4–5, arXiv:1308.0557v1.

*Needs:* §4.1; VertexOperatorAlgebrasAndTensorCategories §§0.2a, 10.4, 0.3c,
1.1, 1.2b, 6.3a, 10.2; Tau Ceti IntegralLattice.discriminantQuadraticModule.

### 5.2 Base and unit specializations

For n≥2, prime p>n and a≥n with gcd(a,p)=1 and
a≡−n (mod p), apply the two-W gluing with parameters (a,p,n)
and prove O_(n,p)(sl_n)≃Vec. Obtain the actual regular
moderately rational realization of O_(a,p)(sl_n), with the
conformal-twist data needed in the next extension. For n=1 use
the explicit unit category/VOA. Handle numerator=rank and every
intermediate rank-one case without vacuous weight-label operations.

*Needs:* §§0.1, 1.1, 3.1, 5.1.

## Layer 6: repaired arithmetic and full finite realization

### 6.1 Finite prime progression and signed rank sequence

For u>N≥2 and gcd(v,uN)=1 choose a prime p>u+N with
p≡v (mod uN). Set t to the positive representative of
−u⁻¹N modulo p; prove 1≤t≤p−2. For 1≤i≤t+1 choose
1≤n_i≤p−1 with n_i≡(−1)^(t+i+1)iu (mod p).
Prove n_t=N, n_(t+1)=u−N, n_t+n_(t+1)=u;
n_i+n_(i+1)≡(−1)^(t+i)u; adjacent pair-sums sum to 0 modulo p;
and 2n₁+n₂≡0 modulo p. Prove all positivity and coprimality
conditions for §3.1 and §3.2, including products of adjacent ranks.
For u=N prove the unit endpoint separately. The range includes
n_(t+1), and the final numerator is exactly u, not only a residue
with an unchecked sign.

*Needs:* Mathlib primes in arithmetic progressions, ZMod inverses and
finite arithmetic.

### 6.2 Realization induction with actual algebra transport

Write a_i=n_i+n_(i+1) and C_i=O_(a_i,p)(sl_(n_i)).
Use §5.2 to realize C₁. At each step use the reversed level-rank
algebra with the appropriate lattice pointed factor to realize
O_(a_i,p)(sl_(n_(i+1)))^rev. Realize
O_(a_i,p)(sl_(n_(i+1)))⊠O_(a_(i+1),p)(sl_(n_(i+1)))
by two-W gluing, then diagonal cancellation to obtain C_(i+1).
Track the actual VOA carrier, fields, regularity, conformal twists,
algebra multiplication and exhaustive ordinary equivalence at each
finite step. Prove the rank-one branches directly as in §§3.2 and
5.2. The final object realizes C_t=O_(u,p)(sl_N); parameter
transport gives O_(u,v)(sl_N). The theorem outputs an actual
moderately rational VOA and a braided equivalence of its entire
ordinary-module category for every N≥2, u≥N, gcd(v,uN)=1.
Source: 2611.41450v2 Theorem 4.3.2, with the explicitly specified
signed sequence above.

*Needs:* §§0.1, 1.2, 3.1, 3.2, 4.1, 4.2, 5.2, 6.1.

### 6.3 Finite type-A recognition consumer

For a finite braided fusion category satisfying the actual
TypeAFusionReconstruction recognition hypotheses and parameters,
compose its braided equivalence to the relevant O_(u,v)(sl_N)
with §6.2's exhaustive ordinary-module equivalence. Retain the
distinguished generating object, determinant normalization and
root/sign parameters. State the exact finite recognition hypotheses
in the conclusion's quantifiers; no claim about an arbitrary braided
category with the same Grothendieck ring follows without them.

*Needs:* §§1.2, 6.2; TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2.

## Checks

- N=2,u=5,v=7,p=17 gives t=3 and (n₁,n₂,n₃,n₄)=(12,10,2,3),
  so the last numerator is 5. N=3,u=7,p=19 gives t=5 and last
  ranks (3,4); N=4,u=9,p=29 gives t=6 and last ranks (4,5).
  These are controls of the construction, not VOA proofs.
- The unsigned endpoint choice t=u⁻¹N would give final numerator
  12 in the first control, rather than 5; matching it by a fusion-ring
  shortcut would change the number of simples from 4 to 11.
- In §3.1 equal label pairs give the scalar identity Hom; unequal
  canonical pairs give zero. Labels are weights, not integers to
  which gcd can be applied. Include simple-current orbit boundaries.
- The level-rank input uses the reversed category and the conjugate
  pointed quadratic form in the reversed step. Check multiplication,
  locality and conformal twist, not only dimensions or S/T.
- The rank-one, numerator=rank and trivial discriminant cases give
  the actual unit VOA/category without calling rank≥2 BRST theorems.
- The rank-one lattice √(2m)ℤ with h=√(2m)/2 gives a concrete
  conformal-flow control: unchanged translation, shifted L(0),
  integer state weights, and a changed order-two twist character.
  General even-N ribbon realization is not inferred from this example.

## References

- Creutzig–Gannon–Yang, arXiv:2611.41450v2, Theorem 3.1.2,
  principal-W factorization, `lrduality`, `gluetwowalgebra`, Theorem
  4.3.2 and the final pointed conformal-flow construction.
- Arakawa, *Rationality of W-algebras: principal nilpotent cases*,
  Annals of Mathematics 182 (2015), 565–694, arXiv:1211.7124,
  Main Theorem; and *Rationality of admissible affine vertex
  algebras in category O*, Duke Mathematical Journal 165 (2016).
- Arakawa–van Ekeren, *Modularity of relatively rational vertex
  algebras and fusion rules of regular affine W-algebras*,
  Communications in Mathematical Physics 370 (2019), 205–247.
- Creutzig–Kanade–McRae, *Tensor categories for vertex operator
  superalgebra extensions*, Memoirs AMS 295 (2024), no. 1472,
  arXiv:1705.05017; *Gluing vertex algebras*, Advances in
  Mathematics 396 (2022), 108174, arXiv:1906.00119v2.
- Huang–Kirillov–Lepowsky, *Braided tensor categories and extensions
  of vertex operator algebras*, CMP 337 (2015), Theorems 3.2/3.4.
- Ostrik–Sun, *Level-rank duality via tensor categories*, Remark 5.3;
  Nikulin, *Integral symmetric bilinear forms and some of their
  applications*, Theorem 1.10.1 and Corollary 1.10.2.
- Laber–Mason, *ℂ-graded vertex algebras and conformal flow*,
  Journal of Mathematical Physics 55 (2014), 011705.
