# Roadmap: SU(2) module categories and full-centre realization

**Summary.** For the standard complex SU(2) fusion category at each
height h ≥ 3, construct and classify its indecomposable finite
semisimple module categories by the A–D–E diagrams of Coxeter number h.
Construct their internal-End algebras, identify their module categories,
and show that their full centres realize exactly the corresponding
Cappelli–Itzykson–Zuber matrices, including D-odd and E7.

TemperleyLieb supplies the presentation and negligible quotient used to
construct the actions. QuantumGroupsAtRootsOfUnity identifies that
quotient with the chosen quantum SU(2) category. TensorMoritaAndCentres
supplies module functors and the two braided induction functors.
FullCentresAndModularInvariants supplies central algebras and their
modular coefficient matrices. SU2ModularInvariantClassification
supplies the numerical classification against which the constructions
are compared.

Layer 0 builds finite graph and matrix-category tools. Layer 1 constructs
and recovers actions using bilinear forms and Jones–Wenzl annihilation.
Layer 2 classifies those actions and constructs their algebras and
traces. Layer 3 identifies full-centre coefficients and proves
realization and the resulting SU(2)-specific bijection.

## Conventions

- Work over ℂ. Set q = exp(πi/h), level l = h−2, and fix the
  semisimplified type-1 SL₂ tilting category C_h with its standard
  untwisted associator and positive quantum pivotal structure. Its
  simples V_a have labels 0 ≤ a ≤ h−2 and V_0 is the unit. The numerical
  supplier uses displayed label a+1. Every V_a is self-dual.
- The fundamental quantum dimension is d = q+q⁻¹ = 2 cos(π/h) > 0.
  A chosen self-duality Φ: V_1 → V_1∨ instead gives the scalar
  ev ∘ (Φ ⊗ Φ⁻¹) ∘ coev = −q−q⁻¹. The generating
  Temperley–Lieb parameter is −d. A monoidal comparison does not by
  itself identify pivotal structures; retain this sign distinction.
- Module categories are ℂ-linear finite semisimple, nonzero and
  indecomposable, with actual strong monoidal action into their category
  of ℂ-linear endofunctors. Equivalence means a ℂ-linear module
  equivalence including its coherent action comparison.
- N_a(i,j) is the multiplicity of m_i in V_a ⊗ m_j. Set
  N_0 = I, N_1 = A and N_(a+2) = A N_(a+1) − N_a over ℤ.
  The cutoff is N_(h−1) = 0. Fundamental adjacency A is symmetric,
  nonnegative and integral; loops are initially allowed.
  Connectedness means indecomposability.
- A_r has r ≥ 2 vertices and height r+1; D_r has r ≥ 4 vertices
  and height 2r−2. Identify D_3 with A_3 rather than counting it
  again. E6, E7, E8 have heights 12, 18, 30. T_r has r ≥ 1
  vertices, a chain and a loop at one end, with height 2r+1.
- Internal-End algebras use a chosen nonzero simple module object.
  They are algebra objects of C_h, not just their simple decompositions.
  Their associated categories are right-module categories. Retain
  module-equivalence or invertible-bimodule Morita witnesses.
- Source endofunctor tensor is F ⊗ G = F ∘ G. Mathlib's functor tensor
  uses F ⋙ G, so use its monoidal opposite for this convention.
  For matrix endofunctors (W ⊗ Z)_ik = ⨁_j W_ij ⊗ Z_jk,
  in that order.
- Every numbered section is a target. `Suggested.lean` gives suggested
  forms, never an exhaustive checklist; this README is definitive.

## Layer 0: graphs and native matrix categories

### 0.1 Diagram data and fused adjacency matrices

Define finite vertex types and adjacency matrices of A_r, D_r, E6,
E7, E8 and T_r, with explicit chain edges and branch vertex. Prove
symmetry, connectedness, counts, heights and the graph-isomorphism API.
Define integral fused matrices by the recurrence above; prove polynomial
evaluation, commutation, transpose compatibility and invariance under
graph isomorphism. Compute nonnegativity for 0 ≤ a ≤ h−2 and
N_(h−1) = 0 on every family, with explicit chain formulas and
branching recurrences.

*Needs:* Mathlib `Fin`, `Fintype`, `Matrix`, polynomials, finite sums,
finite undirected graph paths and natural-number arithmetic.

**Check.** E7 has N_17 = 0, not N_16 = 0. T_1 has A = [1] and
N_2 = 0 at height 3: fusion-ring recurrence alone does not give an action.

### 0.2 Classification of connected integral fusion graphs

For connected symmetric nonnegative integral A with nonnegative
N_0,…,N_(h−2) and cutoff N_(h−1) = 0, prove its spectral radius
is 2 cos(π/h). Diagonalize A, use the Chebyshev roots to bound the
radius by 2, then nonnegative lower fused matrices to select the
largest allowed root. Classify connected integral symmetric matrices
of radius < 2 as A–D–E or tadpoles: exclude multiple edges and cycles
by principal submatrices of radius ≥ 2; bound branch degrees;
enumerate arm lengths; handle a diagonal loop and attached chain
separately. Prove height restrictions and all graph spectra, including
multiplicities. Supply the Perron eigenvector and simplicity needed here
for connected symmetric nonnegative matrices: maximize the Rayleigh
quotient on the unit sphere, replace coordinates by absolute values,
use connectedness for strict positivity, and prove uniqueness by the
coordinate-ratio argument. These symmetric-matrix targets do not assume
a general Perron–Frobenius library at the pinned Mathlib revision. No
root-system or subfactor classification is assumed.

*Needs:* §0.1; Mathlib real symmetric matrices, finite-dimensional
spectral theory, compact unit spheres and elementary trigonometry.

### 0.3 Vertex categories and matrix endofunctors

Use the native category `Discrete I ⥤ FGModuleCat ℂ` for finite I.
Construct the equivalence between its ℂ-linear endofunctors and
matrices W_ij of finite-dimensional vector spaces, with
F_W(V)_i = ⨁_j W_ij ⊗ V_j. Prove composition, unit, associator
and unitor formulas using native biproduct/tensor maps. Give natural
transformations as entrywise linear maps; prove full faithfulness and
essential surjectivity. Identify right duals by (W∨)_ij = (W_ji)∨.
Transport the source-composition monoidal structure explicitly.
Prove the vertex objects exhaust the simples and every finite
semisimple ℂ-linear category is equivalent to such a vertex category.

*Needs:* Mathlib `Discrete`, `FGModuleCat`, ℂ-linear categories,
finite biproducts, finite-dimensional duals, `MonoidalOpposite`;
TensorMoritaAndCentres §0.3.

## Layer 1: actual Temperley–Lieb actions

### 1.1 Bilinear forms, self-duality and gauge

Give Φ: W → W∨ by nondegenerate pairings
E_ij: W_ij ⊗ W_ji → ℂ. Compute the self-duality composite at i as
Σ_j Tr(E_ij (E_jiᵀ)⁻¹). Prove basis independence, compatibility
with entrywise changes of basis and the correspondence between gauge
transformations and natural isomorphisms preserving Φ. State the exact
equation Σ_j Tr(E_ij (E_jiᵀ)⁻¹) = −q−q⁻¹, including diagonal
pairings for loops.

*Needs:* §0.3; Mathlib nondegenerate bilinear forms, linear-map trace,
finite-dimensional duality and matrix inverses.

### 1.2 Universal action and Jones–Wenzl descent

Construct the ℂ-linear strong monoidal functor from the
Temperley–Lieb Karoubi category at parameter −q−q⁻¹ determined by
W and Φ satisfying §1.1. Check cups, caps and presentation relations;
prove the universal property including natural isomorphisms. Prove
descent to the negligible quotient precisely when the image of
f_(h−1) vanishes, using ideal generation and actual splitting
objects. Transport through the SL₂ tilting comparison to obtain a
C_h-action with associator and unit maps. Establish the converse by
restricting an actual action. Record compatibility with the chosen
self-duality and the separately fixed positive pivotal structure.

*Needs:* §1.1; TemperleyLieb §§3.1–3.2, §6.8, §7.5;
QuantumGroupsAtRootsOfUnity §10.2.

### 1.3 Construct the A–D–E actions

For each graph choose its positive Perron vector v and bipartition
sign ε_i; set r_i = ε_i v_i. Prove A r = −d r with every r_i
nonzero. On edge i—j use one-dimensional W_ij and pairing scalar
E_ij = r_j. Then E_ij/E_ji = r_j/r_i, and the vertex equation is
(A r)_i/r_i = −d. Construct W and Φ without square roots of
negative numbers. Prove the splitting object of the image of
f_(h−1) has multiplicity matrix N_(h−1), by its Chebyshev class.
A zero class gives an actual zero object in the semisimple matrix
category. Apply §1.2, including E7, and compute all N_a.
Prove connectedness gives indecomposability.

*Needs:* §§0.1–0.3, §§1.1–1.2.

### 1.4 Recover actions and exclude tadpoles

Recover W and E from each action, and use duality and §0.2 to obtain
an A–D–E or tadpole graph. On a tree prove existence and uniqueness
up to gauge of solutions by removing leaves: edge ratios are forced,
equivalent to a full-support eigenvector for −d, unique up to scale.
Identify gauge equivalence with module equivalence through the
universal property. For T_r at h = 2r+1 prove −d is not an adjacency
eigenvalue, hence no solution exists. Its spectrum is
2 cos((2s−1)π/(2r+1)), 1 ≤ s ≤ r; the negative Perron root would
require the even index 2r.

*Needs:* §§0.1–0.2, §§1.1–1.3.

**Check.** At h = 3 the loop of T_1 gives trace 1, but the required
self-duality scalar is −1, despite N_2 = 0.

## Layer 2: classification, algebras and traces

### 2.1 The A–D–E module-category classification

Prove graph extraction and construction give inverse bijections
between module-equivalence classes of nonzero indecomposable finite
semisimple C_h-module categories and A–D–E diagrams of height h.
Include existence and uniqueness of coherent actions, not just fusion
matrices. Prove relabelling invariance, independence of Perron-vector
normalization and the complete list at each height. Give direct-sum
decompositions for general semisimple module categories and explain
the nonzero hypothesis.

*Needs:* §§1.3–1.4; Mathlib finite biproduct decompositions.

### 2.2 Internal-End algebras and right modules

For simple m construct [m,m] representing Hom(X ⊗ m,m). Give
multiplication and unit by composition, prove associativity, and
construct M ≌ Mod_C_h([m,m]) from evaluation. Relate different
simple choices by an explicit Morita bimodule. At a longest-arm end
compute the underlying object: A_r gives V_0; D_r gives
V_0 ⊕ V_(h−2); E6 gives V_0 ⊕ V_6; E7 gives
V_0 ⊕ V_8 ⊕ V_16; E8 gives V_0 ⊕ V_10 ⊕ V_18 ⊕ V_28.
Derive these from (N_a)_mm. The action supplies multiplication;
its simple decomposition alone does not. Prove simplicity of the
regular bimodule and separability, supplying a bimodule splitting of
multiplication via the internal-Hom adjunction and semisimplicity.

*Needs:* §§0.1, 0.3, 2.1; TensorMoritaAndCentres §§0.1–0.2, §2.2.

### 2.3 Module traces and nondegenerate Frobenius structures

Normalize positive Perron weights v_i and define t(f) = Σ_i v_i Tr(f_i).
Prove cyclicity, nondegeneracy and partial-trace compatibility with
the action. Check generating cups/caps, explicitly comparing Φ with
the positive quantum pivotal structure; extend through tensors, sums,
retracts and the negligible quotient. Transfer the trace to [m,m].
Construct counit and comultiplication; prove Frobenius and symmetry
identities and nondegeneracy of the canonical regular trace used by
FullCentresAndModularInvariants. Identify its normalization and the
nonzero scalar relating it to the module trace. Do not replace
regular-trace nondegeneracy by object simplicity.

*Needs:* §§1.2–1.3, 2.2; QuantumGroupsAtRootsOfUnity §2.3;
FullCentresAndModularInvariants §1.2;
Mathlib finite-dimensional traces and duality.

### 2.4 The associator obstruction and type-II examples

Compute the associator class of the pointed subcategory generated by
V_(h−2): trivial at even level and nontrivial at odd level. Relate
this to existence of V_0 ⊕ V_(h−2) as the D algebra. Prove the
rank-one tadpole obstruction directly at level 1 and identify how
twisting the associator changes it. Preserve the standard fixed model.
Compute whether the D and E7 internal-End multiplications commute
with the braiding; retain their noncommutative algebra structures,
rather than replacing type-II examples by commutative extensions.

*Needs:* §§1.4, 2.2; QuantumGroupsAtRootsOfUnity §§2.2–2.3;
Mathlib group cohomology and braided algebra objects.

## Layer 3: full-centre coefficients and realization

### 3.1 Braided induction and the full-centre comparison

Construct α⁺,α⁻ with positive and inverse braiding module constraints.
Identify Z_ab = dimℂ Hom(α⁺(V_a),α⁻(V_b)) with the multiplicity
of V_a ⊠ V_b∨ in the actual full centre under the fixed equivalence
C_h ⊠ C_h^rev ≌ Z(C_h). Construct comparison maps using the
internal-Hom adjunction and terminal property; prove naturality,
multiplication and unit compatibility. Apply regular-bimodule
simplicity and §2.3 to prove Z_00 = 1 and categorical S,T
commutation. Use the supplier's exact normalization and inverse/scalar
comparison to obtain numerical CIZ conditions at labels a+1.

*Needs:* §§2.2–2.3; TensorMoritaAndCentres §1.3;
FullCentresAndModularInvariants §§2.1–2.2;
TauCetiRoadmap.SU2ModularInvariantClassification §4.1.

### 3.2 Exponents, diagonal coefficients and module rank

Prove Z_(a−1,a−1) is the multiplicity of 2 cos(πa/h) in A,
1 ≤ a ≤ h−1. With normalized SU(2) S and zero-based indices,
define P_a = S_(0,a−1) Σ_b S_(b,a−1) N_b on ℂ^I. Prove
P_a P_c = δ_ac P_a, Σ_a P_a = I, and N_b acts on image(P_a)
by S_(b,a−1)/S_(0,a−1). This gives the precise eigenspace
projectors, not a definition of the desired Z.

Prove the categorical trace identity
dim Hom(α⁺(V_(a−1)),α⁻(V_(a−1))) = Tr(P_a). Expand the
module-natural-transformation equations in the matrix category, use
the internal-Hom adjunction to close the two action strands, and
apply the nondegenerate trace pairing of §2.3 and the full-centre
comparison of §3.1. Supply the resulting finite-sum identity
S_(0,a−1) Σ_b S_(b,a−1) Tr(N_b); neither the exponent theorem
nor a general unproved α-induction claim is an input. Deduce the
eigenspace multiplicity formula and rank(M) = Tr(Z). Compute all
graph exponent multisets, including repeated D exponents.

*Needs:* §§0.2, 0.3, 2.1, 2.3, 3.1; TensorMoritaAndCentres §1.2;
TauCetiRoadmap.SU2ModularInvariantClassification §§0.1–0.2.

### 3.3 Realize every CIZ matrix

Combine physicality, diagonal exponents and numerical classification
to identify each constructed full-centre matrix entry by entry,
including E7 off-diagonal and D-odd permutation terms. Prove every
CIZ matrix has an actual algebra/full-centre witness. Retain its
multiplication, central map and Morita class. Compute chiral centres
of the algebras and establish the type-I/type-II distinction. For
E7 compute its D10 type-I parent at height 18 via α⁺ and α⁻,
with actual centre maps and algebra inclusions, not just a matrix.

*Needs:* §§2.4, 3.1–3.2; FullCentresAndModularInvariants §§0.2, 1.1;
TauCetiRoadmap.SU2ModularInvariantClassification §§3.1–3.4.

**Check.** E7's internal-End algebra at height 18 has support {0,8,16}.
Its CIZ matrix has a negative quadratic value; a Gram-matrix-only
realization would lose this category.

### 3.4 The SU(2) realization bijection

Prove taking full-centre coefficients gives a bijection between
indecomposable semisimple C_h-module categories up to module
equivalence, their internal-End algebras up to Morita equivalence,
and vacuum-normalized physical SU(2) CIZ matrices. Derive injectivity
from distinct graph/exponent classifications and matrices, and
surjectivity from §3.3. Prove independence of chosen simple and
compatibility with transport of the fixed quantum model. This is a
SU(2)-specific theorem: a numerical matrix or its diagonal does not
determine a full-centre algebra in an arbitrary modular category.

*Needs:* §§2.1–2.2, 3.2–3.3; FullCentresAndModularInvariants §1.1.

## Scope and ownership

This roadmap owns actual SU(2) module-category realization and its
algebras, traces and coefficient comparisons. Numerical classification,
general Morita and full-centre theory, subfactor classification and
quantum/TL presentation remain with their named suppliers. The fixed
model matters: fusion rules alone do not choose an associator, nor
does a monoidal equivalence choose a pivotal structure. No CFT, VOA
or affine conformal-embedding development is needed to construct E7.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use native ℂ-linear categories, `FGModuleCat`, finite biproducts,
`MonoidalCategory`, `MonoidalOpposite`, duality, algebra objects,
matrices and spectral theory. Graph classification and the matrix
endofunctor comparison are targets in §§0.2–0.3, not stand-ins.
Mathlib PR [#39922](https://github.com/leanprover-community/mathlib4/pull/39922)
provides prior art for `Matrix.exists_positive_eigenvector_of_irreducible`
and `Matrix.pft_irreducible`; follow its matrix/irreducibility vocabulary
where relevant and adopt the native API when available. The connected
symmetric specialization required here is built in §0.2.

### From TemperleyLieb

§§3.1–3.2 provide presentation and pivotal category; §6.8 provides
negligible-ideal generation; §7.5 provides the fusion quotient.
§1.2 here builds its action universal property and descent.

### From QuantumGroupsAtRootsOfUnity

§§2.2–2.3 supply braiding and ribbon structure; §10.2 supplies
SL₂/TL comparison at −[2]_q. §§1.2 and 2.3 retain the positive
quantum pivotal/self-duality comparison.

### From TensorMoritaAndCentres

§§0.1–0.3 supply relative tensors, module/bimodule functors and
source-composition Eilenberg–Watts; §§1.2–1.3 supply double
centralizer and braided induction; §2.2 supplies Morita witnesses.

### From FullCentresAndModularInvariants

§§0.2, 1.1–1.2, 2.1–2.2 supply centre maps, Morita transport,
regular-trace Frobenius comparison, doubled centres and modular
matrices. §§2.2–2.3 here discharge their hypotheses.

### From SU2ModularInvariantClassification

§§0.1–0.2 give numerical conventions and predicates; §§3.1–3.4
classify candidates; §4.1 compares categorical and numerical S,T.
Realization and its algebra witnesses are supplied here.

## References

- [O] V. Ostrik, *Module categories, weak Hopf algebras and modular
  invariants*, [math/0111139v1](https://arxiv.org/abs/math/0111139v1),
  §5 (α-induction and listed claims), §6, Theorem 6, Lemma 7 and
  subsequent algebra constructions. The general claims of §5 are not
  used as proved theorems; §3.2 builds the finite SU(2) comparison.
- [EO] P. Etingof and V. Ostrik, *Module categories over representations
  of SL_q(2) and graphs*,
  [math/0302130v1](https://arxiv.org/abs/math/0302130v1), §2,
  root-of-unity universal property (`turaev2` in original TeX);
  §3, generalized-tree proposition (`nond`) and final root-of-unity
  theorem. The generic-q theorem is not applied without descent.
- [G] T. Gannon, *The Cappelli–Itzykson–Zuber A–D–E classification*,
  [math/9902064v2](https://arxiv.org/abs/math/9902064v2), developed in
  SU2ModularInvariantClassification.
