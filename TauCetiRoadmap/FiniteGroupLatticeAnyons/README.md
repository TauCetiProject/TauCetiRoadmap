# Roadmap: finite-group lattice anyons

**Summary.** Construct Kitaev's finite-group quantum-double model on finite
cellulations of closed oriented surfaces. Its Hamiltonian is a sum of commuting
orthogonal-projector penalties, and its ground space has an orthonormal basis
indexed by flat G-connections modulo gauge transformations. On the sphere,
construct the separated-site excitation spaces, local charge algebras and
protected fusion spaces, then prove that ribbon transport implements the
braiding and fusion of finite double representations. These are statements
about a specified finite lattice model, not a classification of physical phases.

QuantumErrorCorrection supplies Pauli, stabilizer and CSS code comparisons;
HopfBraidingAndDoubles supplies the abstract finite double and its centre
dictionary; QuantumFoundations supplies finite Hilbert tensor comparisons;
GeometricTopology supplies oriented surface models. The build constructs the
finite lattice and projector theory, ground-state topology and toric-code
comparison, site charges and ribbons, then excitation and braid/fusion maps.
The lattice, gauge, ribbon and locality bridges are construction targets here.

## Conventions

G is a finite group and all Hilbert spaces are finite-dimensional over ℂ.
Use native matrices, inner products, linear maps, tensor products, submodules,
orthogonal projections, group actions, representations and monoidal functors.
The configuration basis of H_Λ=ℓ²(G^E), using native
`EuclideanSpace ℂ (E → G)`, is orthonormal. Operator products act
rightmost first; inner products are conjugate-linear in the first variable.
An edge label z transports along the chosen arrow; Kitaev's counterclockwise
face word uses z⁻¹ when that arrow follows the boundary, and z otherwise.
For an edge from v to w a gauge tuple a∈G^V sends z to a_w z a_v⁻¹.
Thus a based face word at v transforms by a_v h a_v⁻¹.

Dimension powers use integer exponents in ℝ, including 2g−2 at genus zero;
they never use truncated natural subtraction. Negative powers are valid
because |G|≥1.

Closed surfaces are connected and oriented. A finite cellulation includes
vertices, oriented edges, face boundary words with signs and based flags,
a compatible realization as the surface and the local disk/incidence laws.
Allow general finite CW decompositions for the ground-space theorem.
The separated-site/ribbon theorems use a regular subdivision with disjoint
closed endpoint neighborhoods and embedded ribbon strips avoiding the other
marked sites. Construct these choices and their comparison maps. A minimal
one-vertex torus presentation is a ground-state counting model, not a valid
input to a separated-particle theorem.

The Hamiltonian is H=Σ_v(1−A(v))+Σ_p(1−B(p)); its ground energy is 0
and nonzero energies are at least 1. The C₂ Pauli Hamiltonian −ΣX_star−ΣZ_face
differs by an affine rescaling, so do not identify their numerical gaps.
Ribbon deformations act on constrained excitation subspaces, not on all H_Λ.
Counterclockwise interchange is the positive braid generator fixed below.
Local-state and topological-state actions are distinct actions of the same
abstract double; do not identify them on the lattice by name.

## Layer 0: finite geometry and operators

### 0.1 Oriented cellulations and local Hilbert algebras

Construct the finite cellulation carrier and its usable API: edge reversal,
boundary traversal and cyclic basepoint changes, subdivisions, dual flags,
sites (incident vertex–face pairs), local disk neighborhoods and ribbon strips.
Construct H_Λ on native finite configuration functions and tensor-factor
comparisons with ⊗_(e∈E)ℓ²(G). Reindex the existing
`TauCeti.QuantumSpin.inclusion` to edge subsets and use its identity,
composition and disjoint-support commutation laws. Prove the lattice
support comparisons, and that reindexing/reversal are unitary and compatible
with these native inclusions. Construct the gauge action and based
holonomy, and prove their composition, conjugation and change-of-basepoint
laws by the actual ordered boundary word. Prove flatness is gauge invariant.

Construct the realization and cellulation-edge-path comparison with the
surface fundamental groupoid: edge words modulo inverse cancellation and
face relations present it. Prove basepoint/tree changes induce the expected
conjugation on representations. Build this presentation theorem here from
the finite CW attaching maps; a citation to surface classification alone
does not supply it.

*Needs:* GeometricTopology §§1.7, 1.7.1; QuantumFoundations §6.1;
Tau Ceti native `TauCeti.QuantumSpin.inclusion`, `inclusion_inclusion`
and `commute_inclusion_inclusion`;
Mathlib finite types, matrices, group actions, fundamental groupoids,
CW complexes, tensor products and finite-dimensional inner-product spaces.

Source: [K] §4, (9)–(11). The finite incidence/realization interface and
subdivision invariance are part of the construction, not implicit physics.

### 0.2 Gauge, flux and commuting projectors

On one edge define L⁺_g|z⟩=|gz⟩, L⁻_g|z⟩=|zg⁻¹⟩,
T⁺_h|z⟩=δ_(h,z)|z⟩ and T⁻_h|z⟩=δ_(h⁻¹,z)|z⟩.
Prove the four mixed relations (10), adjoints, group multiplication and
orthogonal resolution by the T operators. Use incoming L⁺ and outgoing L⁻
to construct A_g(v). For a face with base v construct B_h(v,p) as the
diagonal projection onto holonomy h, and prove it agrees with the ordered
T-product sum (11). Prove A_g(v)B_h(v,p)=B_(ghg⁻¹)(v,p)A_g(v).
Prove covariance for all other basepoints and the commutation of gauge
actions at distinct vertices, including edges shared by their stars.

Construct A(v)=|G|⁻¹Σ_g A_g(v), B(p)=B_1(v,p), prove independence of
the face basepoint and that all these are commuting orthogonal projections.
Construct H and the joint projector P=Π_v A(v) Π_p B(p). Prove
ker H=range P={ψ:∀v,A(v)ψ=ψ and ∀p,B(p)ψ=ψ}, positivity, nonzero
ground space and the integer joint-spectrum formula. Prove every positive
eigenvalue is at least 1, without asserting that 1 is attained on every
cellulation. Construct the flat-configuration gauge-average of the trivial
connection to establish nonzero range before using the spectral statement.

*Needs:* §0.1; Mathlib finite sums, group inverses, matrix adjoints,
Hermitian spectral theory and orthogonal projections.

Source: [K] (9)–(14). These targets are over ℂ, not a characteristic-dividing
analogue of gauge averaging.

## Layer 1: ground states and topological codes

### 1.1 Flat-connection orbit basis and topology

Prove the gauge action on Flat(Λ,G) has finite orbits O and the vectors
|O|⁻¹ᐟ²Σ_(z∈O)|z⟩ form an orthonormal basis of range P. Prove the
flatness and gauge-invariance equations give exactly these coefficients.
Construct the bijection Flat(Λ,G)/G^V≅Hom(π₁Σ,G)/G, with conjugation
on the right, using 0.1's actual presentation. Prove changes of spanning tree,
basepoint, edge orientation and cellulation preserve the bijection and give
unitary maps on ground spaces. These maps are coherent under composition.

Derive dim ker H=#(Hom(π₁Σ,G)/G), the Burnside orbit sum and the genus-g
presentation Π_i[a_i,b_i]=1. In particular the sphere has dimension 1,
the torus counts simultaneous-conjugation orbits of commuting pairs, and
an abelian G gives |G|^(2g). Construct the finite centralizer/character
counting bridge for these orbit formulas, not just their numerical checks.
Section 2.1 proves the separate comparison with double-module dimensions.

*Needs:* §§0.1–0.2; Mathlib finite orbit counting, finite-dimensional bases,
fundamental groups, character theory and linear isometries.

Check: for S₃ the torus has 18 commuting pairs but eight orbits. Genus two
has 486 flat tuples and 116 orbits. Counting tuples instead of orbits gives
the wrong ground-space dimension.

Source: [K] §4 after (14), with the explicit topology/counting bridge built here.

### 1.2 C₂ toric codes and the CSS comparison

For C₂ identify the configuration basis with binary edge labels and prove
A(v)=(1+X_star(v))/2 and B(p)=(1+Z_boundary(p))/2. Construct the binary
cellular chain complex with ∂₁∂₂=0, its dual and the actual CSS/stabilizer
group. Prove the ground-code equality under the native Hilbert comparison,
the code dimension 4^g, syndrome/commutation formulas and logical-loop
algebra indexed by H₁(Σ;𝔽₂) and H¹(Σ;𝔽₂). Prove its Pauli commutation
phase is the homology–cohomology evaluation pairing and that it gives the
full logical matrix algebra after quotienting stabilizers.

For the k×k square torus with k≥3 prove distance k by both the noncontractible
primal/dual lower bound and explicit length-k loops. Apply the supplied
detection/correction theorem to detect errors of weight below k and correct
weight at most ⌊(k−1)/2⌋. These are finite code statements; no stochastic
threshold, thermal relaxation or perturbative-stability estimate is claimed.

*Needs:* §§0.1–0.2 and 1.1; QuantumErrorCorrection §§1.1–1.2, 2.1–2.3,
3.1–3.3, 4.1–4.2; Mathlib chain complexes, finite-dimensional homology,
duality and binary vector spaces.

Check: a 2×2 torus multigraph, for the orbit-basis comparison only, has 32
flat configurations and four gauge orbits of size eight. Fixing both loop
holonomies leaves eight flat terms. Omitting flatness gives 64 terms and
norm squared 8 instead of 1 with the same |O|⁻¹ᐟ² normalization.

Source: [K] §§1–2, (1)–(4). Formula (3)'s surrounding flatness condition is
retained explicitly in any standalone normalized-basis statement.

## Layer 2: site charges and ribbons

### 2.1 The local double and its native representation model

At a site a=(v,p) define D_(h,g)(a)=B_h(a)A_g(a). Construct the abstract
finite algebra on basis (h,g) with multiplication
D_(h,g)D_(k,u)=δ_(h,gkg⁻¹)D_(h,gu), unit Σ_hD_(h,1),
counit ε(D_(h,g))=δ_(h,1), coproduct
ΔD_(h,g)=Σ_(h₁h₂=h)D_(h₁,g)⊗D_(h₂,g), and adjoint
D_(h,g)*=D_(g⁻¹hg,g⁻¹). Identify it with the supplied native group-algebra
double, including factor maps, antipode and Hopf-* structure. Construct
the site representation and covariance under changing its flag; do not
assert its faithfulness on an arbitrary degenerate cellulation.

Construct finite unitary modules as graded Hilbert spaces ⊕_h V_h with
unitary G-action sending V_h to V_(ghg⁻¹). Compare this model with the native
finite-double representation category, its Hom spaces, tensor, dual and
forgetful functors. Derive simple labels (C,χ), module dimension |C|dim χ,
central primitive projections and representative independence. For u∈C,
q_v u q_v⁻¹=v and w=gvg⁻¹, the action on |v⟩⊗η uses
W_(q_w⁻¹gq_v)η. Prove this element lies in C_G(u).

Build the finite C*-algebra/Wedderburn and dual matrix-coefficient API
needed for local commutants in 3.2. Complete 1.1's surface-dimension
comparison dim ker H=|G|^(2g−2)Σ_d(dim d)^(2−2g), including genus zero,
using orbit counting and finite character orthogonality. No general
modular-functor identification is inferred from the dimension alone.
In particular prove the torus dimension equals the number of simple
double modules using the actual conjugacy-class/centralizer dictionary.

*Needs:* §§0.1–0.2 and 1.1; HopfBraidingAndDoubles §§0.1–0.2, 3.1–3.2;
Mathlib native representations, finite group characters, tensor products
and finite-dimensional *-algebras.

Check: the S₃ simple dimensions are 1,1,2,2,2,2,3,3; their squares sum to
36 and the genus-two formula gives 116. The printed continuation after [K]
(23) uses a misordered centralizer word; q_w⁻¹gq_v is fixed by its type.

Source: [K] §5.1, (17)–(23); the native abstract double stays with its supplier.

### 2.2 Incidence triangles and typed ribbon operators

Construct admissible ribbon words from oriented vertex–edge and face–edge
triangles, with consecutive compatible site flags, embedded strip realization
and endpoint neighborhoods. Prove disjoint pieces have the asserted edge
support, subdividing a strip produces such words and disk deformations
factor into local moves: primal-side slide across an unmarked face,
dual-side slide across an unmarked vertex, inverse-triangle cancellation
and subdivision/recombination. Construct each move's incidence word,
its supported operator comparison using B(p)=1 or A(v)=1, and a finite
move decomposition for an isotopy relative to the punctures.
Write the cyclic order of
strips meeting a site as part of the data; pictures do not supply a sign.

Define short vertex-triangle operators F^(h,g)=δ_(g,1)L^h and short
face-triangle operators F^(h,g)=T^(g⁻¹), with L and T chosen by 0.2's
incidences. For consecutive disjoint pieces define
F^(h,g)(t₁t₂)=Σ_k F^(h,k)(t₁)F^(k⁻¹hk,k⁻¹g)(t₂).
Prove independence of parenthesization, the empty-word counit and the
three-segment formula: with longitudinal labels x₁,x₂,x₃ it is supported
on g=x₁x₂x₃ and multiplies transverse labels by h,
x₁⁻¹hx₁ and (x₁x₂)⁻¹h(x₁x₂). Prove the ordinary products,
adjoint F^(h,g)*=F^(h⁻¹,g), coproduct/concatenation and antipode/reversal
identities on admissible ribbons. Construct both endpoint covariance
relations and the R/R⁻¹ exchange relations with their cyclic-order cases.

Prove commutation with A(v),B(p) away from the endpoints. Prove each local
disk ribbon move acts identically on the constrained subspace with no
marked site in its swept region; use the move decomposition to obtain
isotopy invariance relative to all marked sites. Do not assert equality on
all H_Λ, or |G|² independence for an empty or one-type ribbon.

*Needs:* §§0.1–0.2 and 2.1; Mathlib finite sums, matrix multiplication,
group actions and tensor comparisons.

Source: [K] §§5.2–5.3, (24)–(44). The strip/move and endpoint hypotheses
make the displayed algebraic formulas usable without graphical inference.

## Layer 3: excitation and protected state spaces

### 3.1 Separated sites, spanning and orthonormal bases

For marked sites M with disjoint endpoint disks, construct P_M by omitting
only their vertex/face penalties and define L(M)=range P_M. Prove which
ribbon and local operators preserve it and its orthogonal complement.
On a cellulated sphere prove the empty-site space is the ground line and
the one-site space is also that line. Construct the endpoint vacuum
idempotent C=|G|⁻¹Σ_gD_(1,g), the dual element τ=|G|⁻¹Σ_hF^(h,1)
of the ribbon algebra (as a functional on the local algebra,
τ(D_(h,g))=|G|⁻¹δ_(g,1)), their integral identities, including
F^(h,g)τ=τF^(h,g)=δ_(g,1)τ, and the actual cleanup expansion (49)–(50).
This is a spanning theorem by a family of operators, not a unitary map
that compresses a larger Hilbert space.

The extended algebra has formal ordered words D F D′; construct its
|G|⁶-dimensional normal form from the endpoint relations. Its actual
representation can have a kernel; faithfulness is asserted only for the
individual endpoint D-actions on the two-site space.

For two distinct separated sites prove the F^(h,g)(t)|ξ⟩ span L(a,b),
their Gram matrix is |G|⁻¹δ_(h,k)δ_(g,u), and √|G| times these vectors
is an orthonormal basis. Construct the extended endpoint/ribbon algebra
and its representation (53), prove the irreducibility argument and the
cleanup spanning theorem rather than postulating this basis. For n≥1
separated sites construct an embedded ribbon tree and prove the resulting
|G|^(2(n−1)) vectors form a basis. Compute their Gram matrix and normalize
it; construct unitary change-of-tree maps with composition coherence.

*Needs:* §§0.1–0.2 and 2.1–2.2; Mathlib bases, finite-dimensional
*-representations, invariant submodules and orthogonal projections.

Source: [K] §§5.3–5.4, (45)–(54) and the final ribbon-tree paragraph.

### 3.2 Local commutants and charge-sector fusion spaces

Define the local algebra at a site as the image on L(M) of operators
supported in its chosen disk that preserve P_M and its complement.
Prove its invariance under enlarging/shrinking the disk through the supplied
unmarked disk moves. For two sites prove the two D-actions are mutual
commutants and coincide with these local images. For n sites construct
the commuting local action, its central charge projections and full
decomposition. Use 2.1's native matrix-coefficient theory to build actual
unitary maps, not just equal sector dimensions.

For simple topological modules U_d fix the dual matrix-coefficient
convention f_(ξ,v)(x)=ξ(ρ_d(x)v); local action is on U_d* and topological
action on U_d. Here d labels the topological module; its local charge
projection has label d* under the antipode/dual identification. Prove
this identification rather than using the same label for both actions.
Prove the sector comparison
L(d₁,…,d_n)≅(⊗_i U_di*)⊗Hom_D(1,⊗_i U_di), with its Hilbert
normalization, local action and commutant. Prove the local image on each
nonzero sector is End(⊗_iU_di*)⊗1 and its commutant is
1⊗End(Hom_D(1,⊗_iU_di)). A zero sector has no unital full-matrix factor.
Construct the auxiliary unmarked root and show its vacuum projection
selects precisely the D-invariant tensor component. Prove independence
of root, tree and representative choices.

*Needs:* §§2.1–2.2 and 3.1; Mathlib finite-dimensional duals,
invariant subspaces, linear isometries and commutants.

Source: [K] (15)–(16), §5.4 and §6, (55)–(56). The dual convention
distinguishes the local subtype space from the topological module.

## Layer 4: categorical braid and fusion comparison

### 4.1 The source R-matrix and native centre convention

In 2.1's coordinates construct R_K=Σ_h B_h⊗A_h and its inverse
Σ_h B_h⊗A_(h⁻¹). Prove unitarity, the two coproduct identities and
Δᵒᵖ(x)=R_KΔ(x)R_K⁻¹ directly in the finite group basis; R_K⁻¹R_K=1 is
proved by substituting (39), not by the geometric argument of [K]
footnote 19. On homogeneous v_h∈V_h define c_K(v_h⊗w)=h·w⊗v_h, prove
naturality, both hexagons, duality and unit compatibility, and identify it with flip∘R_K.

Construct the native centre comparison by the actual half-braiding
β_V(Y)(v_h⊗y)=h·y⊗v_h and its inverse, recovering the grading from
the regular G-module. Prove it is a braided monoidal equivalence to
Mathlib's `CategoryTheory.Center` with its actual left-central-object
`HalfBraiding.β` and `Center.braiding`. Compare the factor maps with
HopfBraidingAndDoubles §3.1 and prove the R-matrix equality on regular
modules. Its EGNO inversion adapter uses reverse braiding and
R_E=(R_K)₂₁⁻¹ on the identified algebra; do not apply it to the positive
Kitaev exchange as though the R-matrix were unchanged.

*Needs:* §§2.1 and 3.2; HopfBraidingAndDoubles §§1.1–1.2, 3.1–3.2;
Mathlib `CategoryTheory.HalfBraiding`, `CategoryTheory.Center`,
`CategoryTheory.Center.braiding`, native monoidal functors and regular modules.

Check: for C₃, on simple labels (flux a, character r), the positive exchange
of (1,0) with (0,1) has phase ζ=exp(2πi/3); the inverse-transpose
exchange has phase 1. Monodromy distinguishes ζ from ζ⁻¹. Thus an
involution-only test cannot select the correct convention.

Source: [K] (39)–(42) and (57)–(58). Mathlib source at 9a422c5b has
`HalfBraiding.β : ∀ U, X⊗U≅U⊗X` and braiding `(X.2.β Y.1).hom`.

### 4.2 Ribbon transport, braiding, fusion and vacuum creation

Construct counterclockwise strip/site interchange maps on L(M), using
2.2's exchange identities and 3.1's normalized basis. Prove they are
unitary, independent of admissible deformations and satisfy braid relations.
Interchange permutes the charge list and the local tensor factors; only
equal labeled factors give an endomorphism without extra identifications.
Through 3.2 prove the protected map is the native categorical c_K action,
with actual intertwining squares and associators. On magnetic labels it
is (a,b)↦(aba⁻¹,a), with inverse (a,b)↦(b,b⁻¹ab).

Construct fusion maps by ribbon concatenation and prove the effective
topological action is Δ(D). Decompose U_a⊗U_b into simple summands
using its actual multiplicity Hom spaces. Construct the orthogonal
charge-measurement projectors and the corresponding sector maps, including
their normalization and total-probability identity. Construct vacuum
pair creation via normalized coevaluation U_d⊗U_d*, its adjoint and
annihilation probability; no dimension-decreasing unitary is asserted.
Prove the fusion-tree associativity and braiding/fusion compatibility
diagrams through the supplied monoidal structure. Compare the C₂ charge,
flux and composite sectors with 1.2's logical/string operators.

*Needs:* §§1.2, 2.1–2.2, 3.1–3.2 and 4.1; QuantumFoundations §2.1;
Tau Ceti `TauCeti.BraidGroup` and its Artin presentation
`TauCeti.BraidWordGroup` with `TauCeti.BraidWordGroup.toBraidMulEquiv`;
Mathlib finite Hilbert sums, monoidal associators, duality and orthogonal
projections.

Check: magnetic Hurwitz exchange preserves ordered product and satisfies
Yang–Baxter for all 216 S₃ triples; in every group these are the
convention checks `magneticBraid_preservesProduct` and
`magneticBraid_yangBaxter` of [Suggested.lean](Suggested.lean), for
`magneticBraid`, `braidLeft` and `braidRight`. Fusion of opposite magnetic
labels (v,v⁻¹) has neutral flux but can have nontrivial electric charge, as (59)
shows; it is not automatically the vacuum.

Source: [K] §6, (55)–(59). These targets prove the finite model's operations,
not universal computation from the announcement in §7.

## Scope and ownership

This charter owns the finite lattice/gauge carrier, projector Hamiltonian,
ground-state orbit/topology bridge, topological-code specialization, typed
ribbon geometry and operators, separated-site local/protected spaces and
their categorical braid/fusion comparison. It constructs the locality,
normalization and representative bridges required by those comparisons.

QuantumErrorCorrection retains general Pauli/stabilizer/CSS and correction
theorems; HopfBraidingAndDoubles retains the abstract double/centre and
R-matrix dictionaries. Neither already supplies the lattice realization.
General modular functors, perturbation/thermal stability, stochastic
thresholds, infinite lattices, classification or realization of all physical
phases and universal gate-set simulation are outside this finite-model scope.

[Suggested.lean](Suggested.lean) gives the magnetic-label exchange of 4.2
and its convention checks. These are aids, not the specification, and are
not an exhaustive checklist: the README is definitive. The headline theorems
of 1.1, 3.1, 3.2 and 4.2 are not stated there, because their lattice
carriers, ribbon operators and finite-group double are construction targets
here.

## Exact supplier contracts

### From QuantumErrorCorrection

Sections 1.1–1.2 supply Pauli operators and commutation; 2.1–2.3 supply
detection/correction; 3.1–3.3 and 4.1–4.2 supply stabilizer/CSS interfaces.
Section 1.2 here constructs the cellular/topological specialization and
its exact native comparison. General code theory is not duplicated.

### From HopfBraidingAndDoubles

Sections 0.1–0.2 and 3.1–3.2 supply finite module/dual comparisons and the
abstract double; 1.1–1.2 supply R-matrix braiding and regular-module
recovery. Sections 2.1 and 4.1 here construct the finite-group lattice
representation, unitary graded model, source R_K and its native factor-map
comparison. The EGNO inversion adapter retains its reverse braiding.

### From QuantumFoundations and geometry

QuantumFoundations §6.1 supplies finite Hilbert tensor comparisons and §2.1
finite measurement outcome laws. GeometricTopology §§1.7/1.7.1 supplies
oriented surfaces and polyhedral models. Section 0.1 here constructs finite
cellulations, the fundamental-group presentation, ribbons and their local
move API; none is presumed from a picture or a general surface theorem.
Native Mathlib linear/group/matrix and category APIs are reused throughout.
Tau Ceti's native `QuantumSpin/LocalAlgebra` supplies configuration splitting,
local matrix inclusions and disjoint-region commutation. Section 0.1 only
adds lattice reindexing, orientation/support comparisons and geometry.

## References

- [K] A. Kitaev, *Fault-tolerant quantum computation by anyons*,
  [quant-ph/9707021v1](https://arxiv.org/html/quant-ph/9707021v1), §§1–2
  and 4–6, especially formulas (9)–(59). Displayed types fix the
  centralizer word after (23), and formula (3) retains flatness.
- [K2] A. Kitaev, *Anyons in an exactly solved model and beyond*,
  [cond-mat/0506438v3](https://arxiv.org/html/cond-mat/0506438v3), Appendix E.
  Its physical assumptions and phase discussion are not theorem hypotheses
  silently discharged by this finite model.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik,
  *Tensor Categories*, AMS 2015, §§7.14, 8.5 and 8.27.13.
- [Mathlib centre](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/CategoryTheory/Monoidal/Center.lean),
  `HalfBraiding`, `Center`, `Center.braiding`.
- [Native local spin algebras](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/CStarAlgebra/QuantumSpin/LocalAlgebra.lean),
  configuration splitting, `inclusion`, `inclusion_inclusion` and
  `commute_inclusion_inclusion`, with alphabet G and sites the lattice edges.
