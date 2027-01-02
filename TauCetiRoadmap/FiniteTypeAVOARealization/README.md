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
of type sl_N*, arXiv:2611.41450v2 (CGY below), §§3.1, 3.3 and 4.1–4.3.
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
the reversed twist is θ⁻¹. Write C_A^loc for the local modules over
a specified connected étale algebra A, with the relative tensor product
and descended braiding of TensorGroupActionsAndEquivariantization §0.3.
Every equivalence includes its
underlying functor, tensor constraints and coherence; ribbon refinements
compare the actual twists. Scalar conjugation acts on explicit finite
coefficient models, not on a VOA by applying an arbitrary field
automorphism to its analytic structure.

This roadmap owns the vertex-superalgebra operations of the BRST complex
(§0.3), the quantum principal reduction of sl_N and its minimal series
(§§1.3–1.4), the finite conformal extension and regularity bridge
beyond the Huang–Kirillov–Lepowsky hypotheses (§§0.5–0.6), and the
type-A comparisons, explicit gluing and realization. It consumes
AffineLieAlgebras (formal vertex algebras and the affine vacuum),
VertexOperatorAlgebrasAndTensorCategories (canonical VOAs, modules, Zhu,
fusion and modular layers, and the §10.4 predicate) and
TensorGroupActionsAndEquivariantization (vertex operator superalgebras
of Layer 4, the local-module category of §0.3 and the HKL comparisons of
Layer 4); none of them cites this roadmap. The finite fusion
classification input is TypeAFusionReconstruction; the lattice input is
IntegralLattices. Classical W-algebras or critical centers do not
replace quantum principal W. Keep the construction acyclic: canonical
VOA/BRST → modules and finite extension → type-A comparisons →
gluing/level-rank → arithmetic realization.

## Layer 0: construction-ready conformal extensions

### 0.1 Regular moderate bases and closure

Construct the unit VOA ℂ and its ordinary category Vec. For regular,
simple, self-contragredient, C₂-cofinite VOAs with lower-bounded integer
grading, record the carriers, fields and regularity data used below, and
use §§0.5–0.6 to prove tensor product closure and finite local extension
closure on these same carriers. With each V keep a vertex subalgebra
V₀ with its own nonnegative conformal grading and C₂-cofiniteness,
and require every simple ordinary V-module to restrict to a finite
direct sum of simple ordinary V₀-modules. For the unit, the principal
minimal-series algebras and unshifted positive-definite even-lattice
VOAs, start with V₀=V (§§1.4, 3.1, 4.1 and 5.2). For a tensor product
take the tensor product of the chosen subalgebras. Show its C₂ quotient
is a quotient of the tensor product of the two C₂ quotients using
the mode inclusions from each factor with the other vacuum. For a
weak module over a tensor product, the actions of the two factors
commute. Decompose it into isotypic components for the first regular
factor. The second factor acts on the multiplicity spaces by its
restricted modes, so its regularity decomposes each such space into
ordinary simples. The resulting external tensor products are ordinary
for the sum conformal grading. Use this for both products, so
restriction of an ordinary simple is the tensor product of the two
finite decompositions. For the braided tensor comparison use [CKM2]
§5.2, Theorem 5.5, with the finite semisimple ordinary categories. A finite conformal extension retains the same V₀
by §0.6, including when the extension has negative weights. For each étale algebra used below, construct the invariant
nondegenerate pairing, nonzero categorical dimension, integer weights and finite-support multiplication;
derive injective unit, simplicity, self-contragredience, rationality and
C₂ cofiniteness separately. Preserve the chosen vertex tensor structure
through each extension, including the exhaustive ordinary-module
comparison. These outputs, stronger than the moderate predicate alone,
are the inputs to the induction.

*Needs:* §§0.5, 0.6; VertexOperatorAlgebrasAndTensorCategories
§§6.3a, 10.4; Mathlib finite direct sums and linear algebra.

### 0.2 Canonical diagonal algebra and cancellation

For a ribbon fusion category C, take the diagonal algebra
D_C=⊕_i X_i*⊠X_i with its multiplication, unit, associativity, the
dual-basis description and independence of representatives and dual
bases from PivotalSpherical §6.5 (the internal end in `C ⊠ Cᴹᵒᵖ`), and
its commutativity in `C ⊠ C^rev` from FullCentresAndModularInvariants
§1.2 when C is nondegenerate, and in general from the connected étale
structure of BraidedFusionWittAndCores §0.2; transport it to C^rev⊠C
along the factor swap, which is a braided
equivalence `C ⊠ C^rev ≃ C^rev ⊠ C`. Identify its multiplication
with the canonical algebra of the tensor functor's right adjoint as
in BraidedFusionWittAndCores §0.2, taking the two base algebras to be
the units and the factor equivalence to be the identity. Use the
supplier's connected étale structure. Prove trivial twist, the
nondegenerate invariant pairing, and for nondegenerate C the equivalence (C^rev⊠C)^loc_(D_C)≃Vec and the
natural braided equivalence ((C^rev⊠C)⊠E)^loc_(D_C⊠1)≃E for a second
ribbon fusion category E, with the forgetful/induction formulas and the
FP-dimension comparison of §0.4, including the unit category. This
categorical algebra is not itself a VOA.

*Needs:* §0.4; PivotalSpherical §§6.2, 6.4, 6.5, 10.1, 11.1;
FiniteTensorAndExactModuleCategories §§0.1–0.5, 2.1–2.2;
FullCentresAndModularInvariants §1.2; BraidedFusionWittAndCores §0.2;
BraidedFusionAndModularData §§0.2, 1.2;
TensorGroupActionsAndEquivariantization §0.3; Mathlib rigid duals and
algebra objects.

### 0.3 Vertex superalgebra operations for the BRST complex

Use the vertex operator superalgebra of TensorGroupActionsAndEquivariantization
Layer 4 (parity, half-integer conformal grading, the super Jacobi identity
with sign `(−1)^(|a||b|)`), and its specialization without conformal
vector: a vertex superalgebra with signed locality
`(z−w)^N (Y(a,z)Y(b,w) − (−1)^(|a||b|) Y(b,w)Y(a,z)) = 0`. Construct
tensor products of vertex superalgebras with the Koszul sign on fields,
and, for an odd state Q with `Q_(0)² = 0`, the cohomology of the odd
derivation `Q_(0)` as a vertex superalgebra: `ker Q_(0)` is a
subalgebra, `im Q_(0)` an ideal of it, and when ω is closed with
`ω − ω′ ∈ im Q_(0)` for a conformal vector ω′ of the complex, the
cohomology is a conformal vertex superalgebra with the induced conformal
vector. Construct the rank-one bc (charged fermion) system on odd
fields ψ, ψ* with `ψ(z)ψ*(w) + ψ*(w)ψ(z) = δ(z−w)`. These supply the
charged ghosts of §1.3; A6.1 of AffineLieAlgebras is the even case.

*Needs:* TensorGroupActionsAndEquivariantization Layer 4 (vertex
operator superalgebras); AffineLieAlgebras §A6.1;
VertexOperatorAlgebrasAndTensorCategories §§0.1, 0.2a;
Mathlib exterior and Clifford algebras.

**Check.** The rank-one bc system satisfies signed locality with N = 1,
and fails the unsigned locality of AffineLieAlgebras §A6.1: for N ≥ 1,
`(z−w)^N [ψ(z), ψ*(w)] = −2 (z−w)^N ψ*(w)ψ(z) ≠ 0`.

### 0.4 Induction to modules over a connected étale algebra

Let C be a braided fusion category and A a connected étale algebra in C,
with the local-module category C_A^loc, its relative tensor product,
descended braiding and twist from TensorGroupActionsAndEquivariantization
§0.3. Use the free-module tensor functor `F_A(X) = X ⊗ A` to right
A-modules and the adjunction `Hom_A(F_A(X), M) ≅ Hom_C(X, U(M))`
from BraidedFusionWittAndCores §0.1, where U forgets the A-action.
For nondegenerate C use the supplied
`FPdim(C_A) = FPdim(C)/FPdim(A)` and
`FPdim(C_A^loc) = FPdim(C)/FPdim(A)²` from its §§1.1–1.2
([DMNO] Lemma 3.11 and Corollary 3.32).
Prove that `F_A(X)` is local exactly when X centralizes A
([DMNO] Lemma 3.15), without a nondegeneracy hypothesis. In
§§3.1–3.2 compare the induced objects by the adjunction before
counting simple local modules with those formulas.

*Needs:* TensorGroupActionsAndEquivariantization §0.3;
BraidedFusionWittAndCores §§0.1, 1.1, 1.2;
Mathlib adjunctions and module objects.

### 0.5 Finite conformal extensions beyond the HKL hypotheses

TensorGroupActionsAndEquivariantization Layer 4 states the [HKL]
Theorems 3.2 and 3.4 correspondences under their hypotheses (V simple,
every module completely reducible, nonnegative weights with weight zero
only on V, `dim V_(0) = 1`, A haploid). State what the realization uses
beyond them. Let V be a lower-bounded integer-graded conformal VOA of
VertexOperatorAlgebrasAndTensorCategories §0.2a and C a category of
ordinary V-modules with the fusion product, associator and braiding of
that roadmap's §§6.3a, 9.2a and 9.2b. For a commutative associative
algebra A in C with injective unit and `θ_A = id` (so L(0) acts on A
semisimply with integer eigenvalues), construct the extension VOA on A:
its field comes from the multiplication intertwiner, and its vacuum and
conformal vector are the images of those of V. Prove truncation,
creation, translation, locality, the Virasoro relations, finite weight
spaces and the lower bound, and construct the inverse correspondence
between such extensions and such algebras ([HKL] Remark 3.3 for the
removal of the haploid and semisimplicity hypotheses; [CKM1] Theorem 3.42
for the injective-unit form). Prove the braided equivalence between the
extension modules whose restrictions lie in C and C_A^loc ([CKM1]
Theorem 3.65), on all-mode maps, with the same associator, braiding and
twist, and that induction `C → C_A^loc` is a braided tensor functor on
the local part ([CKM1] Theorem 3.68). A trivial twist does not alone
prove simplicity, rationality, or that every weak extension module lies
in C.

*Needs:* §0.4; TensorGroupActionsAndEquivariantization §0.3 and Layer 4;
VertexOperatorAlgebrasAndTensorCategories §§0.2a, 1.1, 1.2, 1.2b, 1.6,
6.3a, 8.1, 9.2a, 9.2b.

### 0.6 Regular finite extensions

Specialize §0.5 to a regular, simple, self-contragredient, C₂-cofinite V
whose ordinary category C is a ribbon fusion category with its vertex
tensor category structure, and to a connected, separable, commutative A
with injective unit and trivial twist, finite as a V-module, with
nonzero categorical dimension. Let `ε_A : A → 1` be the projection onto
the unit summand, which exists because A is connected and C semisimple,
and prove that the pairing `ε_A ∘ μ` is nondegenerate and invariant.
Prove simplicity of the extension and its self-contragredience through
that pairing. Assume a vertex subalgebra V₀⊆V with its own
nonnegatively graded C₂-cofinite conformal structure and assume that
A is finitely generated over V₀ by restriction of fields. Its conformal
vector need not be the one grading V or A. Apply
VertexOperatorAlgebrasAndTensorCategories §4.1 to the weak V₀-module A:
in the strictly ordered cyclic spanning set of McRae, Lemma 2.8,
a word whose leftmost mode index is at most −2 lies in
`C₂^V₀(A)=span{v_(−2)a : v∈V₀, a∈A}` by translation. The remaining
ordered words have indices from −1 up to the truncation bound of their
rightmost mode on each generator, with finitely many state representatives.
Hence `A/C₂^V₀(A)` is finite dimensional and surjects onto `A/C₂(A)`
because the restricted modes are the actual A-modes. Prove regularity by
restricting an arbitrary weak extension module, constructing its A-action
in the direct-sum completion and decomposing it into ordinary local
simples using separability. Deduce rationality and moderate rationality
(§10.4 of that roadmap), and that every ordinary extension module is
captured by §0.5. When every simple ordinary V-module restricts to a
finite direct sum of simple ordinary V₀-modules, A is finitely generated
over V₀ because its V-module is a finite sum of such simples. Each
simple ordinary extension module restricts to an object of C by the
exhaustive comparison, hence to a finite sum of ordinary V-simples and
then to a finite sum of ordinary V₀-simples. This retains the hypothesis
for a further extension. No CFT-type conclusion is asserted when the extension
has negative conformal weights or a larger weight-zero space.

*Needs:* §§0.4, 0.5; VertexOperatorAlgebrasAndTensorCategories §§10.4,
1.2, 3.0, 4.1, 4.3; Mathlib direct sums and exact module functors.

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
Sources: CGY Theorems 3.1.1–3.1.2; Creutzig–Huang–Yang, *Braided tensor
categories of admissible modules for affine Lie algebras*, Theorem 6.6
(the braided tensor structure on ordinary modules at admissible level);
Creutzig, *Fusion categories for affine vertex algebras at admissible
levels*, Main Theorems 1–3 and Corollaries 7.3–7.4 (ribbon structure,
Hopf links and character S, modularity for `gcd(v,N)=1`, fusion rules);
Arakawa, *Rationality of admissible affine vertex algebras in the
category O*, Main Theorem, restricted to ordinary modules as in
CGY Theorem 3.1.1.

*Needs:* AffineLieAlgebras §A6.2;
VertexOperatorAlgebrasAndTensorCategories §§0.3a, 1.1, 1.2b, 3.0, 8.1, 9.2a, 9.2b;
QuantumGroupModularData §§1.1, 1.2, 3.1.

### 1.2 Same-label modular data and parameter transport

Compute the actual affine conformal weights, θ_λ=exp(2πih_λ),
categorical dimensions and Hopf-link S, with vacuum normalization
distinguished from character S and central-charge-normalized T.
Prove the categorical/character comparison on the same modules.
Under gcd(v,uN)=1 derive nondegeneracy and the finite type-A fusion
rules. Prove the braided parameter-change equivalence
`O_(u,v)(sl_N) ≃ O_(u,p)(sl_N)` for positive v, p with `p ≡ v` modulo
uN when N is odd and modulo 2uN when N is even (CGY Corollary 2.5.3,
TypeAFusionReconstruction §2.2), with all sign/root conventions checked
against the finite classification; prove the reversed-braiding
comparison used by level-rank separately. For even N, a congruence
modulo uN alone does not suffice (see Checks). A common fusion ring or
Galois-conjugate S/T is insufficient without the type-A recognition
hypotheses and their coefficient-model proof.

For positive v,w with gcd(u,v)=gcd(u,w)=1 and v≡w (mod u), construct
the label-preserving braided equivalence between the degree-zero
subcategories of `O_(u,v)(sl_N)` and `O_(u,w)(sl_N)`, using CGY
Proposition 3.2.1 and Corollary 3.2.2.

*Needs:* §1.1; QuantumGroupModularData §§1.2, 1.3, 2.2, 4.1;
TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2.

### 1.3 Quantum principal Drinfeld–Sokolov reduction of sl_N

For sl_N over ℂ, N ≥ 2, fix the principal nilpotent f, a triangular
decomposition, the normalized invariant form and a level k ≠ −N.
Construct the BRST complex `C(M) = M ⊗ F` of a V^k(sl_N)-module M,
where F is the charged-ghost vertex superalgebra of §0.3 on
`n₊ ⊕ n₊*` (here `g_(1/2) = 0`, so no neutral free fermions occur), with
cohomological degree, the field
`Q(z) = Σ_i (x_i(z) + χ(x_i)) ψ_i*(z) − ½ Σ c_ij^k ψ_i*(z)ψ_j*(z)ψ_k(z)`
and differential `Q_(0)` ([Ar1] §7). Prove `Q_(0)² = 0`, and define
`W^k(sl_N) = H⁰(C(V^k(sl_N)))` with the induced conformal vector and its
unique simple quotient `W_k(sl_N)`. Prove that W^k(sl_N) is freely
strongly generated by fields of conformal weights 2, …, N, deriving it
from the isomorphism of its C₂-algebra with the coordinate ring of the
Slodowy slice ([Ar1] Theorem 7.1(ii)), and that its central charge is
`c(k) = (N−1)(1 − N(N+1)(k+N−1)²/(k+N))`; for `k + N = u/v` this is
`(N−1)(1 − N(N+1)(u−v)²/(uv))` ([Ar1] §1, the central charge formula
before the Main Theorem). The module functor is the "−" reduction
`H_−` on category O_k. State and prove:

- for every k and `M ∈ O_k`, `H^i_−(M) = 0` for `i ≠ 0` ([AvE] Theorem
  8.2(1)), and `H⁰_−` is exact, sends Verma modules to Verma modules, and
  sends `L(λ)` to the simple module with the corresponding central
  character when `λ̄` is antidominant and to 0 otherwise ([Ar1]
  Theorem 10.8);
- for admissible k, `H⁰_−(L(λ))` is simple for nondegenerate admissible λ
  and zero for the other admissible λ ([AvE] Theorem 8.2(2));
- for nondegenerate admissible k, `H⁰(L_k(sl_N)) ≅ W_k(sl_N)` for the
  BRST reduction of [Ar1] §7, and `W_k(sl_N)` is C₂-cofinite ([Ar1]
  Theorem 10.2).

Classical Poisson W-algebras and critical vacuum centres do not define
this quantum object.

*Needs:* §0.3; AffineLieAlgebras §§A6.1, A6.2;
VertexOperatorAlgebrasAndTensorCategories §§0.2a, 1.1, 1.2, 1.2b, 4.0;
Mathlib Lie algebras, Clifford algebras and cochain complexes.

### 1.4 Principal minimal-series rationality and labels

For coprime integers u, v ≥ N ≥ 2 and k = −N + u/v, prove that
`W_k(sl_N)` of §1.3 is rational and C₂-cofinite, and that its simple
modules are exactly the minimal-series modules ([Ar1] Main Theorem and
Theorems 10.4, 10.10; [AvE] Theorem 8.2(3)–(4)); prove simplicity,
self-contragredience, CFT type and regularity with the canonical module
definitions. Label the simples by
`I_(u,v) = (P⁺_(u−N) × P⁺_(v−N)) / ℤ_N`, the quotient by simultaneous
affine-Dynkin rotation `(J_u λ, J_v μ)`, through the bijection of [AvE]
§8.3; define the alcoves and rotation explicitly and prove the orbit
equivalence and the exhaustive, irredundant classification. State:

- the S-matrix of the characters for all coprime u, v ≥ N ([AvE]
  Corollary 8.4);
- the fusion rules `N_((λ,λ′),(μ,μ′))^((ν,ν′)) = N_(λμ)^ν · N_(λ′μ′)^(ν′)`
  with representatives whose second label lies in the root lattice,
  when `gcd(v, N) = 1` ([AvE] Theorem 8.5, the condition `(q, |J|) = 1`
  for sl_N); for the other levels the fusion rules are those that the
  Verlinde formula gives from that S-matrix;
- the conformal weight
  `h(λ,λ′) = (|vλ + (v−u)ρ − uλ′|² − |(v−u)ρ|²)/(2uv)` and the
  contragredient label `(λ*, λ′*)`, with `λ* = −w₀λ`.

Construct the characters and compare their S and T transformations
with these same labelled modules. Include N = 2 and u = N or v = N; no
denominator or nonzero rank is cancelled without its hypothesis.

*Needs:* §1.3; VertexOperatorAlgebrasAndTensorCategories §§10.4, 3.0,
4.3, 5.1, 6.3a, 10.1, 10.2, 10.3; Mathlib type-A root data.

**Check.** At N = 2 the labels are `(r−1, s−1)` and the conformal
weight is `h_(r,s) = ((rv − su)² − (u − v)²)/(4uv)`. For
`(N, u, v) = (2, 3, 4)` (`gcd(v, N) = 2`) and for `(6, 8, 9)`, the
product formula is not available and the Verlinde formula is used.

## Layer 2: principal-W tensor factors

### 2.1 Left and right factors of the actual W-algebra

For coprime u,v≥N≥2 use the actual W_(u,v)(sl_N) of §§1.3–1.4,
with simples W(λ,μ) modulo simultaneous rotation.
Construct the full tensor subcategories generated by W(λ,0) and
W(0,μ), and the braided equivalences from O_(u,v)(sl_N) and
O_(v,u)(sl_N), respectively. Prove mutual centralization of the
two image objects when at least one of the two labels lies in the root
lattice (CGY equation (4.2)). Prove W(λ,0)⊗W(0,μ)≃W(λ,μ) with
fusion and all-map comparisons. Compute left and right
character/categorical S and twists with u and v exchanged in the right
factor. Identify overlaps via
the simultaneous simple-current action. For odd N prove the ribbon
refinement in the source; for even N retain the explicit order-two
degree character relating the spherical structures, rather than call
the braided equivalence ribbon without a twist comparison.
Source: CGY Theorem 4.1.1 in §4.1.

*Needs:* §§1.1, 1.2, 1.4;
VertexOperatorAlgebrasAndTensorCategories §§6.3a, 10.1, 10.2, 10.3.

### 2.2 Root-lattice factor and free label orbits

Describe the root-lattice subcategory P⁺_(v−N)∩Q explicitly and
prove its centralizer and nondegeneracy when gcd(v,N)=1: pass by CGY
Corollary 3.2.2 to `O_(v,w)` with `w ≡ u (mod v)` and `gcd(w,N)=1`
(possible since v is invertible modulo N), which is modular by CGY
Corollary 2.5.4, and compute the centralizer of its simple currents.
Prove that the J_v action on P⁺_(v−N) is free under this
coprimality hypothesis and give canonical orbit representatives,
orthogonality of actual simple Hom spaces and the relevant induction
Hom adjunction. Keep the quotient by simultaneous rotation distinct
from equality of arbitrary weight labels. These label and Hom
calculations are used before dimension counting in W-gluing.

*Needs:* §§1.2, 2.1; Mathlib type-A weight and root lattices, cyclic group actions
and finite semisimple linear categories.

## Layer 3: gluing and level-rank duality

### 3.1 Two-W gluing with actual pair-labelled local simples

Take u,v,w≥N≥2, gcd(u,v)=gcd(v,w)=1 and u≡−w (mod v).
Write R and L for the root-lattice subcategories of W^R_(u,v)
and W^L_(v,w). Construct the braided equivalence F:R^rev≃L
matching W_(u,v)(0,μ) with W_(v,w)(μ,0) for μ∈P⁺_(v−N)∩Q.
Use CGY Theorem 4.1.1 to identify these sides with the degree-zero
parts of O_(v,u) and O_(v,w). For the parameter comparison, use
CGY Corollaries 3.2.2 and 3.2.4 and Proposition 3.2.3: one may
first replace w by a positive w′≡w (mod v) with u+w′ divisible
by Nv for odd N or 2Nv for even N, reverse braiding, and restrict
back along the label-preserving degree-zero comparisons.

In W_(u,v)-modules ⊠ W_(v,w)-modules take

A=⊕_(μ∈P⁺_(v−N)∩Q) W_(u,v)(0,μ)* ⊠ W_(v,w)(μ,0).

Transport the diagonal algebra of §0.2 from R⊠R^rev along
id⊠F and the full embeddings. This gives its multiplication, unit,
connected étale structure and invariant pairing on the displayed
object ([CKM2] Main Theorem 1 for the transported commutative algebra).
For its conformal twist, set m=(u+w)/v. The two actual weights add to
m·|μ|²/2 + (m−2)(ρ,μ) by §1.4. The root lattice is even and
(ρ,μ) is integral, so the summand twist is
exp(πi·m·(μ,μ+2ρ))=1. For the following local-module classification
also assume gcd(v,N)=1.
Prove that the induced objects
F_A(W_(u,v)(λ,0)*⊠W_(v,w)(0,ν)) are local, simple and exhaustive.
Each factor centralizes the root-lattice image it meets by §2.1.
Use induction on the product of the two other W-subcategories as
the covariant functor. The dual in the displayed list reindexes
its simple objects and requires no dualization of maps.
Give their actual Hom spaces: after fixing the proved orbit
representatives, Hom is ℂ for equal label pairs (λ,ν)=(λ′,ν′)
and zero for unequal pairs. Prove this with the induction adjunction
and free label orbits before using FP dimensions. Construct the
braided equivalence of local modules with
O_(u,v)(sl_N)⊠O_(w,v)(sl_N) and its coherent object/map formulas.
Apply §0.1 with V₀ the tensor product of the two principal
minimal-series VOAs to obtain a regular moderately rational VOA
realizing that product, and retain the restricted-module data over
V₀ for subsequent extensions. Source: CGY Theorem 4.2.1.
No gcd operation is defined on weight labels.

*Needs:* §§0.1, 0.2, 0.4, 0.5, 0.6, 1.2, 1.4, 2.1, 2.2;
TensorGroupActionsAndEquivariantization §0.3.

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
Source: CGY Theorem 3.3.1; Ostrik–Sun level-rank duality.

*Needs:* §§0.2, 0.4, 1.2; TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2;
ConcreteFusionCategories §§2.1, 2.2; TensorGroupActionsAndEquivariantization
§0.3; Mathlib cyclic groups.

## Layer 4: lattice realization and categorical cancellation

### 4.1 Positive-definite lattice models of pointed factors

For a finite nondegenerate metric abelian group (G,q), construct a
positive-definite even lattice L and an isometry of its discriminant
quadratic form with (G,q). Here q:G→ℚ/ℤ satisfies q(nx)=n²q(x) for n∈ℤ, with
nondegenerate polarization b(x,y)=q(x+y)−q(x)−q(y); the metric
quadratic form is exp(2πiq(x)). Nikulin uses the full-norm form
q_N:G→ℚ/2ℤ, obtained by the isomorphism a+ℤ↦2a+2ℤ, so
q_N=2q and exp(πiq_N(x))=exp(2πiq(x)). His lattice form is
q_L(λ+L)=⟨λ,λ⟩ modulo 2ℤ; the native half-norm discriminant
form is q_L/2 modulo ℤ (Nikulin §1, 2°–3°, pp. 108–109).

Let l(G) be the minimal number of generators and σ=sign(q_N)∈ℤ/8ℤ
be Nikulin's signature invariant (§1, Theorem 1.3.3, p. 110).
Choose a positive integer r>l(G) with r≡σ (mod 8). Apply
Corollary 1.10.2 (p. 117) to (t₊,t₋)=(r,0): both indices are
nonnegative, their difference has the prescribed signature class,
and their sum strictly exceeds l(G). The resulting even lattice is
positive definite and has discriminant form q_N, hence native form q.
Theorem 1.10.1 on the same page has extra local determinant conditions
at equality of rank and primary generator length; strict rank avoids
those cases. Increasing r by 8 preserves the hypotheses; no fixed-rank
existence is asserted. Apply the same construction to −q, with
signature class −σ, for the reversed metric form.

Use the actual lattice VOA V_L and modules V_(L+λ), their fields, ordinary weights, fusion, braiding
and twists to construct the ribbon equivalence with the pointed
category. Prove regularity, self-contragredience and C₂ cofiniteness
of the same V_L. Include the trivial group/rank-zero unit model and
the reversed metric form needed in §3.2, without imposing a fixed
rank that might violate the existence theorem.

*Needs:* Tau Ceti `TauCeti.IntegralLattice.DiscriminantGroup` and
`TauCeti.IntegralLattice.discriminantQuadraticModule`;
IntegralLattices §§1G, 1H, 5B;
VertexOperatorAlgebrasAndTensorCategories §§0.3c, 6.3a, 10.2, 10.3;
ConcreteFusionCategories §§2.1, 2.2; Mathlib finite abelian groups.

### 4.2 Realization-preserving diagonal cancellation

Given regular moderately rational realizations of C^rev and C⊠E
for finite nondegenerate C with ribbon equivalences on the indicated
C factors and the restricted-module data of §0.1, form the actual
tensor-product VOA with the tensor product of the chosen subalgebras and
transport D_C⊠1 from §0.2 through the specified braided equivalence.
Verify trivial *conformal* twist, integer weights and invariant pairing
in the module category. For the specific type-A inputs of §6.2, prove
the twist matching from the actual W, affine and cyclic formulas before
applying this theorem. A pointed correction uses §5.1 with its explicit
order-two character and actual lattice module; it does not grant a
general spherical change of a nonpointed category. Construct the
extension by §0.1 and its exhaustive ordinary-module equivalence
with E. The extension retains the product subalgebra and the finite
ordinary decompositions of its modules upon restriction. The
conclusion includes the regularity data reused by the induction. A braided equivalence without the twist calculation
does not suffice to transport a VOA extension algebra.

*Needs:* §§0.1, 0.2, 0.5, 0.6, 4.1, 5.1.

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
vector. Use the original lattice VOA as V₀ with its unshifted
grading: each shifted ordinary simple restricts to the corresponding
unshifted ordinary simple with the same mode action. Build the
weak-module identification directly and prove ordinary
closure from the lattice weight formula, rather than apply a conformal-VOA
isomorphism theorem. Realize every order-two character
change of spherical structure on a pointed category by such an h,
using the nondegenerate discriminant pairing. This concrete theorem
does not assert ribbon reconstruction for all even-rank type-A
categories. Sources: CGY, the discussion after Theorem 4.3.2;
Laber–Mason, *ℂ-graded vertex algebras and conformal flow*,
arXiv:1308.0557v1, Proposition 4.1 (shifted Virasoro modes and central
charge) and Theorems 4.10 and 4.12 (§§4.1–4.2).

*Needs:* §4.1; VertexOperatorAlgebrasAndTensorCategories §§0.2a, 10.4, 0.3c,
1.1, 1.2b, 6.3a, 10.2; Tau Ceti
`TauCeti.IntegralLattice.discriminantQuadraticModule`.

### 5.2 Base and unit specializations

For n≥2, prime p>n and a≥n with gcd(a,p)=1 and
a≡−n (mod p), apply the two-W gluing with parameters (a,p,n)
and prove O_(n,p)(sl_n)≃Vec. Obtain the actual regular
moderately rational realization of O_(a,p)(sl_n), with the
conformal-twist data needed in the next extension and the product
W subalgebra retained by §3.1. For n=1 use the explicit unit
category/VOA with V₀=ℂ. Handle numerator=rank and every
intermediate rank-one case without vacuous weight-label operations.

*Needs:* §§0.1, 1.1, 3.1, 5.1.

## Layer 6: the signed rank sequence and full finite realization

### 6.1 Finite prime progression and signed rank sequence

For u>N≥2 and gcd(v,uN)=1 choose a prime p>u+N with
p≡v modulo uN when N is odd and modulo 2uN when N is even (Dirichlet
applies: for even N, gcd(v,uN)=1 makes v odd, so gcd(v,2uN)=1).
Set t to the positive representative of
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
finite step. For reversed level-rank, tensor the previous subalgebra
with the unshifted lattice VOA of the chosen pointed factor (including
when §5.1 changes its conformal grading) and retain this subalgebra
through the extension. For cancellation tensor that subalgebra
with the product of the two principal W subalgebras from gluing,
then retain it through §4.2. At each extension the ordinary
simples restrict to finite sums over this subalgebra by §0.6.
Prove the rank-one branches directly as in §§3.2 and 5.2, using the
unit subalgebra on a replacement unit VOA and the unshifted
lattice subalgebra for any pointed factor. The final object realizes C_t=O_(u,p)(sl_N); the parameter
transport of §1.2, with the modulus 2uN for even N, gives O_(u,v)(sl_N).
The theorem outputs an actual
moderately rational VOA and a braided equivalence of its entire
ordinary-module category for every N≥2, u≥N, gcd(v,uN)=1.
Source: CGY Theorem 4.3.2, with the sign, the range of i and the
even-N modulus as stated here.

*Needs:* §§0.1, 0.6, 1.2, 3.1, 3.2, 4.1, 4.2, 5.1, 5.2, 6.1.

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

- N=2,u=5,v=17,p=17 gives t=3 and (n₁,n₂,n₃,n₄)=(12,10,2,3),
  so the last numerator is 5. For v=7 the even-N modulus 2uN=20 needs
  p≡7 (mod 20); p=47 gives t=9 and last ranks (2,3). N=3,u=7,p=19
  gives t=5 and last ranks (3,4); N=4,u=9,p=29 gives t=6 and last
  ranks (4,5). These are controls of the construction, not VOA proofs.
- Negative control for the even-N modulus: N=2, u=5. Both O_(5,7)(sl_2)
  and O_(5,17)(sl_2) have four simples L(jω₁), j=0,…,3, and a unique
  nontrivial invertible object J=L(3ω₁), with conformal weight
  h = 3v/4. So θ_J is i for v=7 and −i for v=17, while dim J agrees,
  and the self-braiding c_(J,J) = θ_J · dim J differs. The categories are
  not braided equivalent although 17 ≡ 7 (mod uN = 10).
- The unsigned endpoint choice t=u⁻¹N would give final numerator
  12 in the first control, rather than 5; matching it by a fusion-ring
  shortcut would change the number of simples from 4 to 11.
- In §3.1 equal label pairs give the scalar identity Hom; unequal
  canonical pairs give zero. Include simple-current orbit boundaries.
- The N=3, u=7, p=19 control has ranks (12,14,17,9,3,4). In the
  gluing step with parameters (12,19,7), the highest root contributes
  conformal weights −2/19 and −17/19. Their sum is −1 and gives
  trivial twist, while the subalgebra used for C₂-cofiniteness
  retains its nonnegative grading.
- The level-rank input uses the reversed category and the conjugate
  pointed quadratic form in the reversed step. Check multiplication,
  locality and conformal twist, not only dimensions or S/T.
- The rank-one, numerator=rank and trivial discriminant cases give
  the actual unit VOA/category without calling rank≥2 BRST theorems;
  u = N (level 0) and u = N + 1 (level 1) use the level-zero (Vec) and
  level-one (cyclic quadratic form) statements of
  TypeAFusionReconstruction §2.2.
- The rank-one lattice √(2m)ℤ with h=√(2m)/2 gives a concrete
  conformal-flow control: unchanged translation, shifted L(0),
  integer state weights, and a changed order-two twist character.
  General even-N ribbon realization is not inferred from this example.

## References

- [CGY] Creutzig–Gannon–Yang, *Classification and VOA reconstruction of
  braided fusion categories of type sl_N*, arXiv:2611.41450v2: §1
  (moderately rational VOAs), Corollaries 2.5.3–2.5.4, Theorems
  3.1.1–3.1.2, Propositions 3.2.1 and 3.2.3, Corollaries 3.2.2 and
  3.2.4, Theorem 3.3.1,
  Theorems 4.1.1, 4.2.1 and 4.3.2, and the discussion after Theorem 4.3.2.
  Its §4.3 cites Corollary 2.5.3 for the period Nu for all N; for even N
  the period is 2Nu (Corollary 2.5.3(ii)). Its §4.3 also defines t and the
  signs of n_i differently from §6.1 here, which would end at numerator
  p−u.
- [Ar1] Arakawa, *Rationality of W-algebras: principal nilpotent cases*,
  Annals of Mathematics 182 (2015), 565–694, arXiv:1211.7124v3: the
  central charge formula of §1, Main Theorem, §7 and Theorem 7.1,
  Theorems 10.2, 10.4, 10.8 and 10.10. Arakawa, *Rationality of admissible
  affine vertex algebras in the category O*, Duke Mathematical Journal 165
  (2016), 67–93, arXiv:1207.4857v4, Main Theorem.
- [AvE] Arakawa–van Ekeren, *Modularity of relatively rational vertex
  algebras and fusion rules of principal affine W-algebras*,
  Communications in Mathematical Physics 370 (2019), 205–247,
  arXiv:1612.09100: Theorem 8.2, §8.3, Corollary 8.4 and Theorem 8.5.
- Creutzig–Huang–Yang, *Braided tensor categories of admissible modules
  for affine Lie algebras*, Communications in Mathematical Physics 362
  (2018), 827–854, arXiv:1709.01865: Theorem 6.6.
- Creutzig, *Fusion categories for affine vertex algebras at admissible
  levels*, Selecta Mathematica (N.S.) 25 (2019), Art. 27,
  arXiv:1807.00415: Main Theorems 1–3, Corollaries 7.3–7.4.
- [CKM1] Creutzig–Kanade–McRae, *Tensor categories for vertex operator
  superalgebra extensions*, Memoirs AMS 295 (2024), no. 1472,
  arXiv:1705.05017: Theorems 3.42, 3.65 and 3.68.
- [CKM2] Creutzig–Kanade–McRae, *Gluing vertex algebras*, Advances in
  Mathematics 396 (2022), 108174, arXiv:1906.00119v2, Main Theorem 1 and Theorem 5.5.
- [HKL] Huang–Kirillov–Lepowsky, *Braided tensor categories and
  extensions of vertex operator algebras*, CMP 337 (2015),
  arXiv:1406.3420: Theorems 3.2 and 3.4 and Remark 3.3.
- [DMNO] Davydov–Müger–Nikshych–Ostrik, *The Witt group of non-degenerate
  braided fusion categories*, Journal für die reine und angewandte
  Mathematik 677 (2013), 135–177, arXiv:1009.2117: Lemmas 3.11
  and 3.15 and Corollary 3.32.
- McRae, *On rationality for C₂-cofinite vertex operator algebras*,
  arXiv:2108.01898v3, Lemma 2.8.
- Ostrik–Sun, *Level-rank duality via tensor categories*, Communications
  in Mathematical Physics 326 (2014), 49–61, arXiv:1208.5131, Remark 5.3.
- Nikulin, *Integral symmetric bilinear forms and some of their
  applications*, Mathematics of the USSR-Izvestiya 14(1) (1980),
  103–167, DOI 10.1070/IM1980v014n01ABEH001060: §1, 2°–3°,
  pp. 108–109 (full-norm convention), Theorem 1.3.3, p. 110
  (signature modulo 8), Theorem 1.10.1 and Corollary 1.10.2,
  p. 117 (existence and its strict-rank sufficient conditions).
- Laber–Mason, *ℂ-graded vertex algebras and conformal flow*,
  Journal of Mathematical Physics 55 (2014), 011705, arXiv:1308.0557v1:
  Proposition 4.1 and Theorems 4.10 and 4.12.
