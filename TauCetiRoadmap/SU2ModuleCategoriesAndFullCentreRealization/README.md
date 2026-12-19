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

Layer 0 consumes the simple-graph and Perron–Frobenius suppliers and builds
the integral-matrix reduction, tadpoles and matrix-category tools. Layer 1 constructs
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

*Needs:* SU2ModularInvariantClassification §§0.1–0.2 for the label and
height conventions; Mathlib `Fin`, `Fintype`, `Matrix`, polynomials,
finite sums, finite undirected graph paths and natural-number
arithmetic.

**Check.** E7 has N_17 = 0, not N_16 = 0. T_1 has A = [1] and
N_2 = 0 at height 3: fusion-ring recurrence alone does not give an action.

Source: [O] §6.2 records the A–D–E–T based-module graph list.
[EO] Theorem 3.12(i) classifies actual module categories at even order
2h and excludes T; its odd-order part (ii) has a different quantum
model. The integer recurrence and family formulas are targets here,
on SU2ModularInvariantClassification §§0.1–0.2 conventions.

### 0.2 Classification of connected integral fusion graphs

For connected symmetric nonnegative integral A with nonnegative
N_0,…,N_(h−2) and cutoff N_(h−1) = 0, prove its spectral radius
is 2 cos(π/h). Use the native irreducible-matrix Perron–Frobenius
results `Matrix.IsIrreducible.exists_mulVec_eq_smul` and
`Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`, and the graph
specialization of GraphSpectra §3.2. Diagonalize A, use the Chebyshev
roots to bound the radius by 2, then the lower fused matrices to select
the largest allowed root.

Prove here the reduction from integral symmetric matrices to simple
graphs or a graph with a loop: exclude multiple edges and cycles by
principal submatrices of radius at least 2, and treat a diagonal loop
and its attached chain separately. For the simple-graph case consume
Smith's theorem and the Coxeter-number index of LineSystemsAndSwitching
§§2.2, 2.4. Consume the A–D–E spectra with multiplicities from
SU2ModularInvariantClassification §3.4. The tadpole spectra, their
height restrictions and the matrix-to-graph reduction remain targets
here. The conclusion is that A is, up to relabelling of its index
type, the adjacency matrix of the chain A_(h−1); of D_r with
h = 2r−2 and r ≥ 4; of E6, E7 or E8 with h = 12, 18 or 30; or of the
tadpole T_r with h = 2r+1. State it using `fused`, `chainAdjacency` and
`tadpoleAdjacency` as `fusionGraph_classification` in Suggested.lean.

*Needs:* §0.1; GraphSpectra §3.2; LineSystemsAndSwitching §§2.2, 2.4;
SU2ModularInvariantClassification §3.4; Mathlib real symmetric matrices,
finite-dimensional spectral theory and elementary trigonometry.

Source: [O] §6.2 records the A–D–E–T based-module list; [EO]
Theorem 3.12(i) and its proof separate that list from actual actions
at even order 2h. The integral-matrix reduction and tadpole calculation
are targets here, with the cited simple-graph and A–D–E spectral inputs.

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

Source: [EO] Theorem 2.5 and equation (3) for the matrix-category action
description; TensorMoritaAndCentres §0.3 supplies the endofunctor
comparison. The four Suggested.lean definitions are matched to their
sections: VertexCategory (0.3), fused, chainAdjacency and
tadpoleAdjacency (0.1); fusionGraph_classification states the §0.2 target.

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

Source: [EO] §2.1, equation (1), and Theorem 2.5, equation (3),
for the pairing computation. Theorem 2.5 assumes generic q or q = ±1;
for our primitive order-2h q, use Theorem 2.3 and §1.2 with the
Jones–Wenzl vanishing condition to obtain an action.

### 1.2 Universal action and Jones–Wenzl descent

Consume the R-linear self-duality universal property of TemperleyLieb
§3.1a, its extension through Mat_ and Karoubi in §8.1, and tensor-ideal
factorization in §7.2. Apply these to W and Φ satisfying §1.1 at
parameter −q−q⁻¹. Prove here that the resulting functor descends to the
negligible quotient precisely when the image of f_(h−1) vanishes,
using ideal generation and actual splitting objects. Transport through
the SL₂ tilting comparison to obtain a C_h-action with associator and
unit maps. Establish the converse by restricting an actual action.
Retain the chosen self-duality and the separately fixed positive
pivotal structure.

*Needs:* §1.1; TemperleyLieb §§3.1a, 6.8, 7.2, 7.5, 8.1;
QuantumGroupsAtRootsOfUnity §10.2.

Source: [EO] Theorem 2.3, with N∗ = h and the vanishing of f_(h−1).
The presentation and extension infrastructure is consumed; the precise
descent criterion and transport to the fixed C_h model are here.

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

Source: [EO] step 2 in the proof of Theorem 3.5, together with Theorem 2.3
for the cutoff factorization.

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

Source: [EO] Lemma 3.7 and Proposition 3.10; Theorem 3.12 excludes tadpoles
at even order 2h.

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

Source: [EO] Theorem 3.12(i), with q of order 2h; [O] Theorem 6. The fixed
positive-pivotal comparison remains part of this target.

### 2.2 Internal-End algebras and right modules

Consume the representable internal Hom [m,m], its composition
multiplication and unit from FiniteTensorAndExactModuleCategories §3.1,
and its reconstruction theorem from §3.2. For a nonzero simple object
m of an indecomposable semisimple module category, verify right
exactness of [m,−] and that every object is a quotient of X ⊗ m for
some X, then apply the supplied equivalence M ≌ RightMod_C_h([m,m]).
Relate different simple choices by an explicit Morita bimodule.

At a longest-arm end compute the underlying object: A_r gives V_0;
D_r gives V_0 ⊕ V_(h−2); E6 gives V_0 ⊕ V_6; E7 gives
V_0 ⊕ V_8 ⊕ V_16; E8 gives V_0 ⊕ V_10 ⊕ V_18 ⊕ V_28.
Derive these multiplicities directly from `fused A a m m` = (N_a)_mm.
The action supplies multiplication; its simple decomposition alone
does not. Prove regular-bimodule simplicity and separability, giving
a bimodule splitting of multiplication.

*Needs:* §§0.1, 0.3, 2.1; FiniteTensorAndExactModuleCategories §§3.1–3.2;
TensorMoritaAndCentres §§0.1–0.2, 2.2.

Source: [O] Theorem 6 and the internal-End table in its proof.
The general reconstruction is consumed; the displayed objects and
simplicity/separability in the chosen SU(2) model are targets here.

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
FullCentresAndModularInvariants §0.2;
Mathlib finite-dimensional traces and duality.

Own target: the displayed Perron-weight module trace and its compatibility
with the fixed positive pivotal structure. FullCentresAndModularInvariants
§0.2 supplies the general regular-trace/Frobenius comparison; no
module-trace theorem is attributed to [O] §5.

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

Source: [O] Lemma 7 for the pointed associator obstruction. The comparison
of the constructed D and E7 multiplications with the braiding is a target
here, retaining their actual algebra structures.

## Layer 3: full-centre coefficients and realization

### 3.1 Braided induction and the full-centre comparison

Consume α⁺ and α⁻ from TensorMoritaAndCentres §1.3 and the general
modular-category comparison from FullCentresAndModularInvariants §2.3.
For the right-module category of the algebra in §2.2, transport the
comparison with its explicit left/right-module, braiding-sign and
dual-index dictionary. Identify
Z_ab = dimℂ Hom(α⁺(V_a),α⁻(V_b))
with M_A(a,b), the multiplicity of V_a ⊠ V_b∨ in the full centre.
Use the supplier's comparison maps and naturality; do not reconstruct
the general comparison for SU(2) alone. In FRS1's raw convention,
dim Hom(α⁻(U_k),α⁺(U_l)) = Z_FRS(l∨,k). Converting this to
the displayed α⁺/α⁻ order and right-module action requires the
supplier's explicit adapter; self-dual SU(2) labels do not prove it. Retain full-centre multiplication
and unit through the central-algebra transport.

Apply regular-bimodule simplicity and §2.3 to prove Z_00 = 1 and use
the supplier's categorical S/T commutation. Transport its normalization
and inverse-twist convention to the numerical CIZ labels a+1.

*Needs:* §§2.2–2.3; TensorMoritaAndCentres §1.3;
FullCentresAndModularInvariants §§2.1–2.3;
SU2ModularInvariantClassification §4.1.

Source: [FRS1] §5.4, Proposition 5.7 and equations (5.64)–(5.65),
with Theorem 5.1; [FFRS] Appendix A, (A.1)–(A.3), for the
object-level left-centre comparison; [KR] Proposition 2.7 for the
full-centre setting. The sign, side and dual-index adapters are part
of the general supplier's theorem, not implicit identifications.

### 3.2 Exponents, diagonal coefficients and module rank

Consume the general simple-module rank and spectral-multiplicity theorem
of FullCentresAndModularInvariants §2.4, applied to the simple
trace-nondegenerate algebra of §§2.2–2.3. Thus the multiplicity of the
fusion-ring character labelled by a equals M_A(a,a), and the number
of simple module objects equals Tr(M_A). These are general modular
category statements; the following closed formulas are SU(2)-specific.

With normalized SU(2) S and zero-based indices, define
P_a = S_(0,a−1) Σ_b S_(b,a−1) N_b on ℂ^I, for 1 ≤ a ≤ h−1.
Prove P_a P_c = δ_ac P_a, Σ_a P_a = I, and that N_b acts on
image(P_a) by S_(b,a−1)/S_(0,a−1). Use sine orthogonality to identify
these with the general supplier's character projectors. Deduce
Z_(a−1,a−1) = Tr(P_a), the multiplicity of 2 cos(πa/h) in A, and
rank(M) = Tr(Z), where rank(M) denotes the number of simple module
objects rather than the rank of the numerical matrix Z. Consume the
A–D–E exponent multisets, including repeated D exponents, from
SU2ModularInvariantClassification §3.4; the tadpole calculation is §0.2.

*Needs:* §§0.2, 0.3, 2.1, 2.3, 3.1;
FullCentresAndModularInvariants §2.4;
SU2ModularInvariantClassification §§0.1–0.2, 3.4;
QuantumGroupModularData §4.3 for normalized sine orthogonality.

Source: [FRS1] §5.7, Theorem 5.18, and §5.8, Theorem 5.20(iv),
Remark 5.21(ii)–(iii), Proposition 5.22. Their coefficient convention
has Tr(C Z_FRS); the general supplier proves its conversion to Tr(M_A).
[KR] §4.2, in the paragraph after (4.6), identifies the diagonal
dimensions with Hom(Z(A),U_i ⊠ U_i∨); it quotes that count from
[FRS1] Lemma 5.6, which is where it is proved. [O] §5.3 Claim 4 is
historical context; it is not consumed as a proved categorical theorem.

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
SU2ModularInvariantClassification §§3.1–3.4.

**Check.** E7's internal-End algebra at height 18 has support {0,8,16}.
Its CIZ matrix has a negative quadratic value; a Gram-matrix-only
realization would lose this category.

Own deduction from §§2.4, 3.1–3.2 and the complete numerical classification
in SU2ModularInvariantClassification §§3.1–3.4. [G] supplies that numerical
classification. No assertion about a full centre or the D-odd/E7 realization
is attributed to [O] §5; those witnesses and the chiral-centre comparisons
are targets here.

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

Own corollary of §§2.1–2.2, 3.2–3.3. The injectivity uses the complete SU(2)
graph/exponent and numerical classifications; it is not a general
reconstruction of an algebra from its numerical matrix.

## Scope and ownership

FullCentresAndModularInvariants §§2.3–2.4 must supply the general
coefficient and spectral comparisons, including coherent side, sign and
dual-index adapters. These inputs are prerequisites for §§3.1–3.2;
the SU(2) specialization does not replace their general proofs.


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
matrices and spectral theory. Tau Ceti supplies
`Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one` and
`SimpleGraph.Connected.perronFrobenius`; consume these in §0.2.
The integral-matrix reduction and tadpole calculation remain here;
§0.3 uses the endofunctor comparison of TensorMoritaAndCentres §0.3.

### From TemperleyLieb

§§3.1–3.2 provide presentation and pivotal category, §3.1a the R-linear
universal property, §8.1 the Mat_/Karoubi extension, and §7.2 tensor-ideal
factorization. §6.8 provides ideal generation and §7.5 the fusion quotient.
Section 1.2 here proves the exact Jones–Wenzl vanishing criterion and
transports the supplied functor to the chosen C_h model.

### From QuantumGroupsAtRootsOfUnity

§§2.2–2.3 supply braiding and ribbon structure; §10.2 supplies
SL₂/TL comparison at −[2]_q. §§1.2 and 2.3 retain the positive
quantum pivotal/self-duality comparison.

### From TensorMoritaAndCentres

§§0.1–0.3 supply relative tensors, module/bimodule functors and
source-composition Eilenberg–Watts; §1.3 supplies braided induction;
§2.2 supplies Morita witnesses.

### From FullCentresAndModularInvariants

§§0.2, 1.1–1.2, 2.1–2.2 supply centre maps, Morita transport,
regular-trace Frobenius comparison, doubled centres and modular
matrices. Section 2.3 supplies the general alpha-induction/full-centre
comparison with its side/sign/index adapters; §2.4 the general
simple-module count and spectral multiplicities. Sections 2.2–2.3 here
discharge the simple trace-nondegenerate algebra hypotheses.

### From QuantumGroupModularData

§4.3 supplies the normalized sine orthogonality used by the spectral
multiplicity count of §3.2.

### From SU2ModularInvariantClassification

§§0.1–0.2 give numerical conventions and predicates; §§3.1–3.4
classify candidates; §4.1 compares categorical and numerical S,T.
Realization and its algebra witnesses are supplied here.

### From GraphSpectra and LineSystemsAndSwitching

GraphSpectra §3.2 supplies the graph Perron theorem.
LineSystemsAndSwitching §§2.2, 2.4 supply Smith's theorem and the
Coxeter-number index for simply-laced Dynkin graphs. Section 0.2 here
reduces the integral matrix problem and treats loops and tadpoles.

### From FiniteTensorAndExactModuleCategories

Sections 3.1–3.2 supply the internal-End algebra and reconstruction
with their two hypotheses. Section 2.2 here verifies those hypotheses
and computes the SU(2) internal-End support and algebra properties.

## References

- [O] V. Ostrik, *Module categories, weak Hopf algebras and modular
  invariants*, Transformation Groups **8** (2003), 177–206,
  doi:10.1007/s00031-003-0515-6; [arXiv v1](https://arxiv.org/abs/math/0111139v1).
  Theorem 6 and its internal-End table; Lemma 7. Section 5 gives
  claims without categorical proofs; use [FRS1] for the general
  coefficient and spectral results.
- [EO] P. Etingof and V. Ostrik, *Module categories over representations
  of SL_q(2) and graphs*, Mathematical Research Letters **11** (2004),
  103–114, doi:10.4310/MRL.2004.v11.n1.a10;
  [arXiv v1](https://arxiv.org/abs/math/0302130v1).
  Numbering is that of arXiv v1: §2.1, equation (1); Theorems 2.3 and
  2.5; Theorem 3.5 and its step-2 construction; Lemma 3.7;
  Proposition 3.10; Theorem 3.12(i) at q of order 2h.
- [FRS1] J. Fuchs, I. Runkel and C. Schweigert, *TFT construction of
  RCFT correlators I: Partition functions*, Nuclear Physics B **646**
  (2002), 353–497, doi:10.1016/S0550-3213(02)00744-7;
  [arXiv](https://arxiv.org/abs/hep-th/0204148).
  Theorem 5.1; §5.4, Proposition 5.7 and equations (5.64)–(5.65);
  §5.7, Theorem 5.18; §5.8, Theorem 5.20(iv), Remark 5.21(ii)–(iii)
  and Proposition 5.22. Its torus matrix has undualized indices:
  its trace formula is Tr(C Z_FRS), not Tr(Z_FRS).
- [FFRS] I. Runkel, J. Fjelstad, J. Fuchs and C. Schweigert,
  *Topological and conformal field theory as Frobenius algebras*,
  Contemporary Mathematics **431** (2007), 225–247;
  [arXiv](https://arxiv.org/abs/math/0512076).
  Section 3.5 defines the bimodule-Hom multiplicity object of (3.9);
  Appendix A, (A.1)–(A.3), identifies it as an object with a left centre.
  Keep the algebra structure and full-centre universal property separate.
- [KR] L. Kong and I. Runkel, *Morita classes of algebras in modular
  tensor categories*, Advances in Mathematics **219** (2008), 1548–1576,
  doi:10.1016/j.aim.2008.07.004;
  [arXiv](https://arxiv.org/abs/0708.1897).
  Proposition 2.7, and the local-coupling construction of §4.2, in the
  paragraph after (4.6), for the diagonal full-centre coefficient, which
  it quotes from [FRS1] Lemma 5.6 rather than proving.
- [G] T. Gannon, *The Cappelli–Itzykson–Zuber A–D–E classification*,
  [arXiv v2](https://arxiv.org/abs/math/9902064v2), developed in
  SU2ModularInvariantClassification §§3.1–3.4.
