# Roadmap: graded centres and graph-HQFT comparison

**Summary.** Equip the native centre relative to the neutral inclusion
of a G-graded tensor category with its grading, pivotal structure,
crossing, crossed braiding and graded free objects. For a spherical G-fusion category
over an algebraically closed field with nonzero neutral dimension, prove
that this relative centre is G-modular. Construct the graded graph
state-sum and surgery HQFTs and a natural monoidal isomorphism between
them, including surface spaces and graph cobordisms. G is an arbitrary
discrete group: finiteness is per component, not global.

TensorGroupActionsAndEquivariantization supplies the finite-group crossed
convention. OcneanuRigidity supplies the centre of a monoidal functor
and its inherited duals for monoidal functors.
TensorMoritaAndCentres and PivotalSpherical supply ordinary centres,
duality and trace interfaces. The native universal construction supplies
the filling-state functor used by the surgery graph HQFT. DiagrammaticCoherence supplies
ordinary ribbon evaluation, GeometricTopology supplies collars, fillings
and triangulations, and TuraevViroStateSum supplies the ungraded skeleton
and cylinder constructions. CrossedModuleHomotopyStateSums supplies the
χ-graded closed state sum and cylinder-image HQFT over a field; this
roadmap owns their specialization and comparison with the pointed
K(G,1) presentation, together with the arbitrary-G/ring and colored-graph
extensions. The layers build the graded structures, crossing and coends,
modularity and examples, then graded graph
evaluation, HQFTs and the torus-vector comparison. Graded carriers and
arbitrary-G extensions are targets here, not presumed supplier results.

## Conventions

Use native categories, monoidal categories, rigid pairings, linear
functors, finite biproducts, idempotent splittings and monoidal natural
isomorphisms. Displayed tensor-word composites suppress only native
associators, unitors and dual-tensor comparisons; construct their typed
versions and prove coherence. No strictness assumption replaces those
comparisons.

For the relative-centre enhancements and nonsingular crossing work over
a nonzero commutative ring k. A graded category has full homogeneous
subcategories C_g, Hom(C_g,C_h)=0 for g≠h, C_g⊗C_h⊂C_gh, unit in C_e,
and duality C_g→C_(g⁻¹). Objects of its additive completion have finite
homogeneous decompositions; zero objects may have multiple homogeneous
presentations. Prove independence of these presentations rather than
assigning a unique degree to the zero object.

A G-fusion category here is pivotal, split semisimple with split simple
unit and finite-dimensional/free finite-rank Hom spaces, with a nonempty
finite set of simple classes in each C_g. Each object is a finite sum of
simples. The total set of simple classes can be infinite. Ring-valued
state sums use the free Hom/partition and invertible simple-dimension
hypotheses of [I]; their cylinder images are finitely generated projective
k-modules. The modularity and full comparison milestones use an
algebraically closed field and D=dim(C_e)≠0. Do not add char(k)=0,
finiteness of G, or invertibility of |G| to these statements.

Keep Turaev's right crossing φ_g(C_h)⊂C_(g⁻¹hg),
φ_gφ_h≅φ_hg and right crossed braiding
τ_(A,B):A⊗B→B⊗φ_|B|(A). It differs from the finite-group supplier's
left crossing T_g(C_h)⊂C_(ghg⁻¹). Section 1.1 constructs the adapter and
records the induced reversal of braiding. A native ordinary braiding on
the neutral relative centre is its positive half-braiding; it is not
silently replaced by its inverse.

Use v_V:V*⊗V→1 for left evaluation, b_V:1→V⊗V* for left coevaluation,
and b̃_V:1→V*⊗V, ṽ_V:V⊗V*→1 for right coevaluation/evaluation.
Under the pivotal identification, (b_V,v_V) is Mathlib's right exact
pairing and (b̃_V,ṽ_V) its left exact pairing; these labels are opposite
to the source's. Transport to the chosen native duals using the
pairing comparisons of OcneanuRigidity §1.9.
Write d_V=v_V b̃_V. In a pure pivotal category End(1) acts centrally on
every tensor word through unitors. Scalar inverse factors below use this
action; in the split-simple-unit case End(1)=k. No dagger is assumed.

## Layer 0: graded and relative carriers

### 0.1 Homogeneous components and native comparisons

Construct the graded carrier, homogeneous inclusion functors, finite
homogeneous decomposition API and their monoidal/dual comparisons.
Build each C_g's additive and split-simple-family theory on native
categories, with chosen finite representatives only when the component
is finite. Construct the neutral monoidal category C_e and its trace and
dimension D. Prove changes of representatives preserve multiplicities,
partitions and D. Do not sum the dimensions over all g∈G.

For arbitrary G-fusion categories prove nonzero simple dimensions and
their invertibility under the stated ring hypotheses, purity and split
idempotents over a field. Identify the finite-G characteristic-zero
fusion case with the supplier carrier, retaining its action data; the
arbitrary-G version is built here. Define a nonsingular pivotal graded
category by purity, split idempotents and, for each g, a homogeneous V
with d_V invertible. Prove G-fusion over a field satisfies these premises.

*Needs:* TensorGroupActionsAndEquivariantization §3.1;
PivotalSpherical §§2.1, 3.1–3.4, 6.1–6.2;
Mathlib native `Category`, `MonoidalCategory`, `Linear`, rigid categories,
finite biproducts and `Karoubi`.

Sources: [GC] §§3.1, 4.1 and 5.2–5.3; [I] §§3–4;
[III] §§2.3–2.6. The supplier's finite fusion hypotheses are not applied
to a category with infinitely many simple classes.

### 0.2 Relative half-braidings, morphisms and basic theory

For a monoidal inclusion F:D→C, use the native relative centre of F.
Its objects (A,σ) carry σ_Y:A⊗F(Y)≅F(Y)⊗A, natural in Y∈D with the
tensor and unit laws. Its morphism square is
(id_(F(Y))⊗f)σ_Y=ρ_Y(f⊗id_(F(Y))). Use the native tensor, which moves
the second factor and then the first past F(Y), the unit, the faithful
monoidal forgetful functor reflecting isomorphisms, and the
preadditive, linear and finite-biproduct instances under the ambient
hypotheses. Use the native monoidal identity-functor comparison for
D=C.

Lift split idempotents from C to the relative centre. Use the inherited
left and right duals from the objectwise monoidal-functor construction
of OcneanuRigidity §1.9, specialized to this inclusion: D is rigid,
and the underlying object has the dual being lifted in C. When C is
rigid and D is stable under both dualities this gives rigidity of the
relative centre. For pivotal C and a pivotal subcategory D,
lift the pivotal structure and identify both traces with those in C
via the forgetful map on unit endomorphisms. If C is pure, prove that
map is an isomorphism and purity lifts. For abelian C, lift kernels and
cokernels using exact tensoring on both sides by F(Y), available when
F(Y) has left and right duals in C. For the full one-object subcategory
on the unit, purity makes the canonical unit half-braiding natural for
every unit endomorphism. Use it to construct the monoidal equivalence
with C.

Set Z_G(C)=Z(C;C_e) using the neutral inclusion. Define Z_g(C) by
underlying objects in C_g and prove the homogeneous decomposition and
tensor-degree laws. Identify the neutral component with the ordinary
centre of C_e using fullness of the neutral inclusion and the native
identity-functor comparison on C_e. Verify the braided and pivotal
structures in this identification.

*Needs:* §0.1; OcneanuRigidity §§1.1–1.2, 1.9; Mathlib native
`Center`, functors, natural isomorphisms, `Karoubi` and finite
biproducts; TensorMoritaAndCentres §3.1; PivotalSpherical §§2.1, 3.1–3.4.

Sources: [GC] §§4.1–4.3, equations (17)–(18) and Theorem 4.1.
Use [GC] §4.2 for the half-braiding convention and inherited structures.
Theorem 4.1 assumes nonsingular pivotal G-grading for the crossing of
§1.1. The enhancements and graded structure here are built on the
supplied carrier.

## Layer 1: crossing and graded free objects

### 1.1 Explicit pivotal crossing and right crossed braiding

For nonsingular C, (A,σ)∈Z_G(C) and V∈C_g with invertible d_V, put
W_V(A)=V*⊗A⊗V and define its endomorphism π_V(A) by the composite

W_V(A) → V*⊗A⊗V⊗V*⊗V
→ V*⊗V⊗V*⊗A⊗V → W_V(A),

using id_(V*⊗A⊗V)⊗b̃_V, then id_V*⊗σ_(V⊗V*)⊗id_V,
then v_V⊗id_(V*⊗A⊗V), and multiplying by d_V⁻¹.
The half-braiding argument V⊗V* is neutral. Prove π²=π and naturality
before choosing a splitting q_Ap_A=π, p_Aq_A=id_E. No self-adjointness
or ambient braiding is used.

Construct φ_V(A,σ)=(E_A,γ_A). For Y∈C_e define γ_A,Y:E_A⊗Y→Y⊗E_A
by q_A⊗id_Y⊗b̃_V, then id_V*⊗σ_(V⊗Y⊗V*)⊗id_V,
then v_V⊗id_(Y⊗V*⊗A⊗V), then id_Y⊗p_A, with scalar d_V⁻¹.
On f use p_B(id_V*⊗f⊗id_V)q_A. Its tensorator is obtained from
q_A⊗q_B, contraction of the middle V⊗V* by ṽ_V, and p_(A⊗B);
its unit map is p_1 b̃_V. Prove all half-braiding, tensorator, pivotal
and inverse laws, with the inserted native comparisons.

For X∈C_g define Γ^V_(A,X):A⊗X→X⊗E_A by inserting b̃_V on the
right, applying σ_(X⊗V*)⊗id_V, then id_X⊗p_A. Its inverse is
d_V⁻¹ times the composite id_X⊗q_A, then σ_(X⊗V*)⁻¹⊗id_V,
then id_(A⊗X)⊗v_V. Prove both inverse equations and naturality.
For U,V∈C_g construct δ^(U,V):φ_V→φ_U by inserting b̃_U to
the left of E_A, applying id_U*⊗(Γ^V_(A,U))⁻¹, then p^U_A.
Prove δ^(U,U)=id and δ^(U,V)δ^(V,W)=δ^(U,W). This is the
direction of [GC]'s displayed map and its compositions; the prose of
Lemma 4.6(a) reverses it.

For U∈C_g,V∈C_h use the dual-tensor comparison and the two splittings
to identify φ_Uφ_V with φ_(V⊗U), then δ^(W,V⊗U) for W∈C_hg.
Prove these comparisons' monoidal naturality, associativity and unit
diagrams. Choose one V_g per g and transport along δ; prove independence
through a coherent monoidal natural isomorphism. This constructs
φ_gφ_h≅φ_hg, φ_e≅id and φ_g(C_h)⊂C_(g⁻¹hg), including the inverse
equivalence φ_(g⁻¹). It avoids a proper-class limit of chosen splittings.
Transport Γ through the cone comparisons to τ; prove both right crossed
hexagons, crossing equivariance and compatibility with relative σ.

Construct the supplier left action by T_g=φ_(g⁻¹). A left crossed
braiding on the original tensor category is the inverse of
τ_(T_gY,X), followed by the action/unit comparison, for X∈C_g.
At G={e} this is the inverse of the original neutral braiding. Also give
the reversal adapter: on C^rev with degree |X|⁻¹, T_g=φ_(g⁻¹),
the left crossed braiding is τ_(Y,X). Prove the coherence of both
adapters; do not claim preservation of the positive neutral braiding
without its explicit reversal.

*Needs:* §§0.1–0.2; Mathlib rigid pairings, monoidal functors,
natural isomorphisms and idempotent splittings;
TensorGroupActionsAndEquivariantization §§0.1, 3.1.

Sources: [GC] Theorem 4.1 and §§4.3–4.6, including the tensorator
and unit diagrams preceding Lemma 4.3, printed p. 14; [III] Appendix A.
The displayed composites express the construction algebraically; diagrams
alone are not inputs. Verify every intermediate tensor word and scalar.

Controls: in Hilbert spaces with V=ℂ², on the diagonal V*⊗V block
2π=[[1,1],[1,1]], q(1)=e₁*⊗e₁+e₂*⊗e₂ and p=trace/2.
Γ and γ are the flip and its transported flip; deleting d_V⁻¹ from
the inverse Γ multiplies the identity by 2. For the ungraded case G={e}, take C=C_e=Vec_(C₂), V the
sum of its two internally C₂-homogeneous lines and A the unit carrying
the sign half-braiding. Then
the block becomes 2π=[[1,−1],[−1,1]] and Γ on an internally C₂-odd X has
coefficient −1. These controls distinguish the relative half-braiding
from an ambient flip.

### 1.2 Graded coends, Hopf monad and free functors

When each C_g is finite split semisimple construct
Z_g(X)=∫^(Y∈C_g)Y*⊗X⊗Y, using the finite sum over simple
representatives and its actual dinatural maps for all objects of C_g.
Build the parameter/Fubini comparisons, comonoidal structure, and
Z_gZ_h→Z_hg by the summand comparison
Y*⊗V*⊗X⊗V⊗Y≅(V⊗Y)*⊗X⊗(V⊗Y).
Prove naturality, comonoidality, associativity and the unit map id→Z_e.
The tensor-product comparison uses a coend injection for V⊗Y, not a
chosen claim that this tensor is simple. Give the antipodes and prove
Z_e is a Hopf monad on native monads/Eilenberg–Moore carriers.

Construct the monoidal equivalence C^(Z_e)≃Z_G(C). A module action
r:Z_e(M)→M gives σ_Y=(id_Y⊗r)∂_(M,Y), where
∂_(X,Y)=(id_Y⊗ρ_(X,Y))(b_Y⊗id_(X⊗Y)). Construct the inverse
action from σ by evaluation and dinaturality. Prove the forgetful
comparison and adjunction of the e-free functor to forgetting.
Build F_g(X)=(Z_g(X),Z_(e,g)) and its comonoidal maps.
Prove φ_gF_h≅F_hg with its coherence and the source's explicit
crossed-braiding formula on free objects.

Keep the degrees: Z_g(C_h)⊂C_(g⁻¹hg), hence F_g has that same
degree transport. The sentence following the displayed definition of F_g(X)
in [GC] §10.1, before the paragraph naming the g-free functor, claims
F_g(C_h)⊂Z_h(C); correct it using the underlying coend. Do not
extend one functor over an infinite sum of all g.

*Needs:* §§0.1–0.2 and 1.1; Mathlib ends/coends, finite biproducts,
monads, Eilenberg–Moore categories and adjunctions;
PivotalSpherical §§3.1–3.4, 11.1–11.2.

Sources: [GC] §§7–8, Lemmas 8.1/8.4 and §§10.1–10.4;
[III] §2.8 and Appendix A. The ordinary induction interfaces are reused;
graded coend, monad and crossing comparisons are built here.

## Layer 2: semisimplicity, modularity and controls

### 2.1 Relative semisimplicity and G-modularity

Over an algebraically closed field, for split semisimple pivotal C with
split simple unit and
a finite split semisimple rigid pivotal subcategory D with dim(D)≠0,
prove Z(C;D) is split semisimple. Use the explicit averaging/splitting
map and finite free objects, with the dim(D) factor, to split relative
monomorphisms; then prove morphisms between indecomposable objects are zero or invertible
and their endomorphism algebra is k. Construct finite decompositions and
Hom finiteness; do not invoke global finiteness of C. D need not be full.

For spherical G-fusion C with D=dim(C_e)≠0, prove each Z_g(C) has
finitely many simple classes through the finite coend/free generators.
Build the source pivotal twist from evaluation, right crossed braiding
and coevaluation, prove its crossed naturality and dual law, and prove
Z_G(C) is G-ribbon. Identify Z_e(C) with Z(C_e), prove its S-matrix
invertible, and deduce G-modularity. Supply the characteristic-independent
neutral-centre modularity proof under D≠0 using the modularity result
in [Mü] Theorem 1.2 after the neutral-centre identification; relative
averaging supplies semisimplicity and does not itself prove invertibility
of the S-matrix. The supplier's char-zero-only endpoint is not a
substitute for this hypothesis.

Compute dim Z_e(C)=D² and its two Gauss sums Δ₊=Δ₋=D. Choose rank
D, not another unspecified square root, for the centre HQFT. Prove this
anomaly-free identity before using the honest-functor gluing theorem.
Here G-modularity means modular neutral component; it does not give an
ordinary braiding or an S-matrix for all of Z_G(C).

*Needs:* §§0.1–0.2 and 1.1–1.2;
PivotalSpherical §§3.1–3.4, 11.1–11.5;
BraidedFusionAndModularData §§1.2, 2.1, 2.3, 3.1;
Mathlib abelian categories, finite-dimensional modules and matrix inverses.

Sources: [GC] Theorem 5.1, Lemmas 5.2–5.4 and §§6, 9;
[III] §2.8. For neutral-centre modularity, [GC] §5.5 explicitly
invokes [Mü] Theorem 1.2 (printed pp. 160–161), whose hypotheses
are an algebraically closed field and a spherical semisimple linear
tensor category with finitely many simples, simple unit and nonzero
categorical dimension. It proves modularity of the ordinary centre,
dim Z(C)=dim(C)² and Δ₊(Z(C))=Δ₋(Z(C))=dim(C), without a
characteristic-zero assumption. Apply it to C_e after the identification
Z_e(C)≃Z(C_e); the averaging lemmas establish relative semisimplicity
rather than an inverse S-matrix. For the two Gauss sums, [III] §2.8
also invokes [TV] Theorem 5.4, which remains an indirectly cited book
locator. Construct the neutral-centre nondegeneracy and Gauss-sum proofs under this section's nonzero-D
hypothesis; neither follows from relative semisimplicity alone.
All cited supplier results retain their own field hypotheses;
the nonzero-D extension is an explicit target here.

### 2.2 Group-extension and infinite-grading examples

For an epimorphism H→G with finite kernel K construct the pushforward
grading on finite-support H-graded vector spaces. Each G-component has
|K| simple classes and the neutral category is Vec_K. Construct the
relative centre as the graded vector-space model with compatible right K-action,
its weak crossing from a chosen section and its section-change coherence.
Use σ_(k[k]) to extract the K-action for k∈K; the printed expression
σ_(k[s(g)]) in [GC] §5.6 does not have the neutral argument required for
that extraction. Prove the actual right-crossed tensor equivalence.
If char(k) does not divide |K|, compare the neutral component with
Rep(D(K)) and prove G-modularity. No condition on |G| is used.

At H=S₃→G=C₂, K=C₃, compute neutral dimensions 3 and 9, relative
centre total dimension 18, and equivariantized ordinary centre dimension
36 in characteristic zero. The whole ordinary centre is not the graded
neutral centre. In characteristic 3 the neutral dimension vanishes, so
the modularity premise fails. At H=G=ℤ, K={e}, obtain one simple per
component and infinitely many total. At G={e} recover the ordinary
centre and ungraded comparison, with its positive braiding.

*Needs:* §§0.1–0.2, 1.1–1.2 and 2.1;
ConcreteFusionCategories §§0.1–0.2;
TensorGroupActionsAndEquivariantization §§0.1, 1.1b, 3.1;
Mathlib group quotients, finite-support graded modules and representations.

Sources: [GC] §§3.5 and 5.6; [III] §2.8. The finite normal-extension
supplier gives section/coherence formulas, not the arbitrary-H relative
centre equivalence.

## Layer 3: graded graph evaluation and HQFTs

### 3.1 G-surfaces, graph tracks and colored ribbon evaluation

Construct pointed G-surfaces and G-cobordisms as oriented manifolds with
homotopy classes of maps to a pointed K(G,1), and their symmetric
monoidal cobordism category. Build the comparison with fundamental-group
homomorphisms, relative base points and conjugation. For a ribbon graph
use maps on its complement; meridians, longitudes and tracks are data.
Give arc/coupon colors for every track, their transport through φ,
coherence for loop multiplication and the induced Hom maps. A list of
edge colors without the track action is not a G-coloring.

Construct the colored G-ribbon graph category, stabilization of knots by
identity coupons, the functor to the right-crossed ribbon category, and
its full local colored Reidemeister/mirror/dual transport. Write each
local map using the native tensor, τ, twist and φ comparisons; prove
isotopy invariance, changes of track systems and conjugation of the
homomorphism to G. Extend to graph G-surfaces/cobordisms with compatible
boundary colors and prove the gluing and cylinder laws on the geometric
carrier. The group-valued enhancements are constructed here.

*Needs:* §§0.1–0.2 and 1.1;
DiagrammaticCoherence §§1.1–1.4, 6.1, 7.1, 8.1–8.2;
GeometricTopology §§1.1, 1.3, 1.5, 1.7, 5.1–5.2, 11.2–11.3;
ClassifyingSpaces §§1.1–1.2;
Mathlib fundamental groupoids, homotopy and native monoidal functors.

Sources: [II] §§3–10; [III] §§3–8. Graphical moves have algebraic
tensor-word targets and typed boundary data; no image-only axiom is used.

### 3.2 Surgery graph invariants and the anomaly-free HQFT

For G-modular B with specified invertible rank r, r²=dim(B_e), construct
the degree-g Kirby color ω_g=Σ_(J∈J_g)dim(J)J in the formal coloring
module. For a special G-link L presenting a closed connected G-manifold
M, prove its longitude condition, induced group homomorphism and
invariance under conjugation, orientation reversal and graded Kirby moves.
Define the invariant by

τ_B(M)=Δ₋^(signature L) r^(−signature L−n−1) F_B(L,ω),

where n is the number of surgery components. Prove independence of all
choices and multiplicativity for disjoint unions. Construct its version
with embedded colored G-graphs, all sums degree-matched.

Under Δ₊=Δ₋=r, construct the graph HQFT on 3.1's cobordisms.
Form the k-linear envelope of that graph-cobordism category with its
boundary-preserving homeomorphism, G-homotopy and colored-graph
relations. Extend disjoint union bilinearly to make the envelope
symmetric monoidal and k-linear. Put U=∅ and extend τ_B linearly to an
evaluation ev:End(U)→k. Verify ev(id_U)=1 and
ev(a ≫ b)=ev(a)ev(b) on endomorphisms of U, where composition
corresponds to disjoint union. These are the hypotheses for the
supplier's unit normalization and conditional strong monoidality.

Use the native universal construction on this envelope. For a colored
surface Σ the filling module is Hom(U,Σ) and the cap module is
Hom(Σ,U). The state module is the quotient of the filling module by
the submodule invisible to every cap, using
⟨P,N⟩=ev(N ≫ P). Its map for W:Σ→Σ′ sends [N] to [W∘N].
The native construction provides descent, the identity and composition
laws, cap separation on states, the identification of the state at U
with k, and the coherent lax unit and disjoint-union maps
[N]⊗[N′]↦[N⊔N′]. Identify these maps under the graph-cobordism
presentation. The cap quotient and perfect pairing with the
opposite-surface states are part of the geometric comparison below.

Prove finite projectivity, invertibility of the actual lax tensor maps
and the comparison with [III] formula (8). The native strong-monoidality
criterion applies if every object admits a finite identity resolution
∑ᵢ (bᵢ ≫ aᵢ)=id_Σ in the category where it is invoked, for fillings
aᵢ:U→Σ and caps bᵢ:Σ→U. Spanning of state vectors alone gives no such
identity in the linear envelope. Establish the resolution in an
appropriate quotient with compatible evaluation and states before
using that criterion there, or prove invertibility of the tensor maps
directly on states. Use relative G-surgery to reduce fillings to the
standard parameterized handlebodies, with their marked colors,
G-holonomies, right crossing and dual-tensor order. Prove the coupon
relations and both directions of the comparison.

More explicitly, fix the surface generators and signed marked-color word
of [III] §8.2, and set

    H_Σ = ⨁_(J_t∈J_(β_t)) Hom_B(1, W_(J_1,…,J_g)),
    W_J = ⨂_(t=1,…,g)((φ_(α_t)J_t)*⊗J_t)⊗U_Σ.

Each handle factor has degree α_t⁻¹β_t⁻¹α_tβ_t, so the surface
product relation puts W_J in B_e, as required for its unit-coupon Hom.
For each summand form a standard genus-g handlebody with a colored
ribbon spine and one coupon colored by f:1→W_J. Its t-th handle has
meridian color J_t, longitude α_t, and, after cutting at the coupon,
the ordered endpoints (φ_(α_t)J_t)* and J_t. Attach the signed marked
strands in the order of U_Σ. Construct the map of the graph complement
to K(G,1) from these meridians, longitudes and tracks; verify its boundary
restriction and the surface product relation before taking the filling
class. The prescribed surface G-map need not extend across an empty
handlebody. Denote the resulting linear filling map by h_Σ:H_Σ→τ_B(Σ).
Prove it is an isomorphism, using relative G-surgery to reduce arbitrary
fillings, finite simple-object resolutions at the cuts, and the
G-colored encircling identity to separate the resulting generators.
Both the reduction and the independence of these colored generators are
targets, not consequences assumed from formula (8).

Over the comparison field choose bases in the summands of H_Σ and the
corresponding dual coupon spaces. Let N_j:∅→Σ be the resulting
fillings and P_i:Σ→∅ the opposite-handlebody caps. Define the finite
matrix K_Σ by (K_Σ)_(i,j)=τ_B(P_i∘N_j). Prove K_Σ is square and
invertible from the colored resolution/encircling identities; do not
assume this from nondegeneracy of a categorical trace alone. For a
filling N, its coordinates are K_Σ⁻¹(τ_B(P_i∘N))_i. For
W:Σ→Σ′ define B_W by (B_W)_(i,j)=τ_B(P′_i∘W∘N_j). Its actual
matrix in these bases is K_Σ′⁻¹B_W. Prove the cut-and-glue identity
B_(V∘W)=B_V K_Σ′⁻¹ B_W and B_(id_Σ)=K_Σ; they give composition
and identity. Prove basis changes conjugate these matrices, and the
disjoint-union bases give K_(Σ⊔Σ′)=K_Σ⊗K_Σ′. This specifies the
operator, its comparison with the supplied postcomposition map,
and the invertibility of the tensorator on these state modules. Over a general coefficient
ring use the finite projective module and its dual pairing instead of
assuming a global basis or a free module.

Construct the boundary vector τ_B(M,Ω)∈τ_B(∂M) as the class of the
parameterized colored cobordism viewed as a filling. Construct the perfect cylinder pairing
d_Σ:τ_B(Σ)⊗τ_B(−Σ)→k and its induced identification
τ_B(−Σ)≃τ_B(Σ)*. For ∂M=(−Σ₋)⊔Σ₊, the boundary vector
then defines the actual operator τ_B(Σ₋)→τ_B(Σ₊), by contracting
its incoming factor with d_Σ₋. Prove that the cylinder vector gives
the identity operator, that gluing contracts the common boundary factors,
and that the operators are independent of parameterizations. Transport
the strict-source construction to the native non-strict monoidal and
crossing conventions with explicit associators, tensorators and duality
comparisons; a surface-space isomorphism alone supplies none of these maps.
Identify the contraction operators with the supplied state maps and
the unit and tensor maps with their native counterparts. Its closed
graph formula reduces to r^(−n−1)Σ_(J_i∈J_(g_i))
(∏_i dim J_i)F_B(L∪Ω;J_i). For general B retain the projective
gluing defect and its signature/cocycle calculation from the same
normalization. Do not call that projective assignment an honest functor;
the general Lagrangian/Maslov-enriched HQFT is outside this roadmap.
The strict-source gluing multiplier is (r·Δ₋⁻¹)^μ, with μ the
Maslov index of the three boundary Lagrangians. It is 1 in the
anomaly-free case. Prove that the latter operators descend to 3.1's
unenriched graph-cobordism category, rather than silently forgetting
the extra data in the projective case.

The state quotient is spanned by graph filling classes for every
surface, including disconnected surfaces. To obtain nondegeneracy in
the sense of [III] §8.1 for the handlebody model used in §4.2, identify
these classes with the graph-cobordism vectors of that model. Construct
the fillings realizing its prescribed Hom-space generators, including
their marked-point colors and degree constraints. Use the proved
invertibility of the tensorator for the tensor-product identification
on disconnected surfaces.

For Z_G(C) use 2.1's rank D and anomaly identities. This is the surgery
graph HQFT compared in Layer 4. The ungraded supplier is consumed for
its local Kirby identities, not to assert that G-colored tracks or
arbitrary-G surgery have already been constructed.

*Needs:* §§1.1, 2.1 and 3.1;
ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1–1.2, 2.1;
ModularFunctorsAndAnomalyReconstruction §§2.3, 3.1–3.4 for ordinary
relative surgery and handlebody maps;
BraidedFusionAndModularData §3.1; Tau Ceti
`CategoryTheory.Linear.UniversalConstruction`; Mathlib finite sums and
linear maps.

Sources: [UC] Proposition 3.5 and proof (printed I–5–I–6) start with a
diffeomorphism-invariant, disjoint-union-multiplicative ℂ-valued
function on closed ordinary cobordisms. They give the nondegenerate
lax monoidal quantization by pairing fillings with caps, without
a finite-dimensional or strong-monoidal conclusion. Theorem 7.1
(printed I–33) gives an infinite-dimensional torus quotient for the
ordinary RT invariant at r≥3. Section 7.2 (from printed I–34) changes
the cobordism data, and Theorem 7.9 (printed I–35) gives the TQFT for
the extended SU(2) invariant on that modified category. For the
k-linear construction on graph cobordisms use the native API.
[II] §§11–13, Theorem 13.1 and formula (63);
[III] §§8.1–8.2 and formulas (8)–(9); [TU00] §§10.2–10.4 for boundary
vectors, cylinder pairings, contraction operators and the Maslov multiplier.
For the local colored reduction, [TU00] Lemmas 6.4–6.5, printed
pp. 29–30, give the trace pairing and invertible simple dimensions, and
Lemma 10.5 and its proof, printed pp. 54–55, give the canonical-color
encircling identity: a neutral simple V survives with factor r² only
when V≅1 and otherwise gives zero. Its crossing is the left convention
of that paper. Translate its tangles, track action and meridian labels
through §1.1's explicit adapter before using it with our right crossing;
it is not an already proved non-strict G-handlebody comparison.
The latter preprint outlines the parameterized construction and explicitly
omits its details. The full surgery-HQFT construction is
located by [II] §13.3 in [HQFT] Chapter VII, for its strict crossing
convention. Formula (63) specifies only the surface module up to
isomorphism. Construct the parameterized surface modules, cobordism
maps and non-strict native coherence explicitly before using them. General projective gluing and honest
anomaly-free gluing have different conclusions.

### 3.3 Graded graph state sums and cylinder-image spaces

Over a field, consume only the χ-core closed contraction, outgoing
normalization and cylinder-image HQFT of CrossedModuleHomotopyStateSums
§§1.2, 2.2, specialized to χ=(1→G) for an arbitrary discrete group G.
The finite color sets in each fixed component and invertible neutral D
remain hypotheses; no finiteness of G or sum over all G is introduced.

This section owns the entire χ-specialization/K(G,1) comparison.
Use the supplied classifying-space model B(1→G)=BG and compare the
filtered χ-homotopy relation with pointed homotopy: for a pointed surface
Σ and a dual graph σ whose vertices are its basepoints, construct
[Σ,B(1→G)]_σ≅[Σ,BG]_* and the compatible bordism-category equivalence.
Identify the χ-fusion input with the spherical G-fusion input, preserving
the neutral component and D. Match region G-labels, degree-one vertex
Hom tensors, boundary-color words, flags and outgoing normalization.
The induced raw boundary-space isomorphisms intertwine the cylinder
projectors and bordism block maps; restrict them to the projector images
and prove naturality, identity, composition, unit and tensor diagrams.
Thus the χ-core HQFT pulled back along the bordism equivalence is
symmetrically monoidally isomorphic to its K(G,1)-presentation theory,
with equal closed scalars. Use this identification rather than building
a second χ-core state sum. This comparison takes its inputs directly
from §§1.2 and 2.2 of the χ-core. No section of that roadmap supplies or
consumes this specialization: its §3.1 is limited to constant maps,
push-forwards and phantom-map controls.
For arbitrary discrete G over the stated coefficient ring, extend these
interfaces using finite color sets in each fixed component. Construct G-skeletons,
region labels, branch order/signs, finite colorings in each fixed C_g,
vertex Hom tensors and contractions. Define the state sum with region
weights (dim i)^χ and D^(−b), where b is the number of complementary
balls. Prove the G-label/product condition and all four [I] T₁–T₄ moves
and their inverses, including the allowed small-region labels. Supply
move connectivity for the fixed homotopy class and representative changes.
This extends the ordinary skeleton supplier to arbitrary G without
performing an infinite sum over G.

Build boundary Hom spaces, the outgoing factor D^(|A_out|)/dim(A_out),
and the gluing sum over boundary colorings. Use the actual two glued
cobordisms M₀ and M₁ in that identity. Construct the raw cylinder
projector and its image; prove p(A₁,A₂)p(A₀,A₁)=p(A₀,A₂), the
image isomorphisms and choice-independent surface module. Work in native
ModuleCat with finitely generated projective modules over a ring; over
the comparison field these are finite-dimensional vector spaces.

For embedded Z_G(C)-colored graphs construct the source knotted
G-nets/plexuses, their linear invariant, compatibility with relative
σ/crossing/twist, and the additional local moves. Prove the graph
state-sum invariant and its cylinder-image graph HQFT. Retain the exact
boundary normalization, and prove on S³ that
|S³,Ω|_C=D⁻¹F_(Z_G(C))(Ω). Empty graphs recover the ordinary
G-state-sum HQFT; G={e} recovers the supplier comparison.

*Needs:* §§0.1–0.2, 1.1–1.2, 2.1 and 3.1;
TuraevViroStateSum §§0.1–0.2, 1.1–1.2, 2.1–2.3;
CrossedModuleHomotopyStateSums §§1.2, 2.2;
Mathlib finite biproducts, `ModuleCat`, linear maps and projective modules.

Sources: [I] Theorems 7.1/8.4 and §§7–8;
[III] §§9–10, Theorems 8.1/10.1 and formulas (11)–(13).
For χ=(1→G), [SV] Remark 4.11 and the remark after Theorem 7.1
identify the categorical input and closed state sum; §8.8 identifies
the pointed bordism categories, and §9.7 constructs the HQFT.
The χ-core supplier owns the construction for arbitrary E and H over
a field. This section alone owns its χ=(1→G)/K(G,1) comparison,
including the coherent cylinder-image identification, then the
arbitrary-G/ring extension and the Z_G(C)-colored graph enhancement.
The general crossed-module construction retains its supplier owner.

## Layer 4: surface spaces and natural graph-HQFT comparison

### 4.1 Graded handle objects and torus vectors

For each α,β∈G construct the relative-central handle object with
underlying finite sum Σ_(i∈I_α,j∈I_β)i*⊗j*⊗i⊗j, its actual
half-braiding and its crossed transport. Its degree is
α⁻¹β⁻¹αβ. For a genus-g G-surface require the product of the
handle commutators and marked-point meridians to be 1. Prove the source
surface-space Hom formula with the handle objects and boundary color
word, including the dependence on track conventions and its invariance.
A dimension equality alone is not an isomorphism of surface modules.
Identify the handle object with the coend
∫^(J∈Z_β(C))(φ_αJ)*⊗J, constructing its dinatural maps and
the lift through the Hopf-monad/relative-centre equivalence. Its finite
simple-object sum is therefore Σ_(J∈J_β)(φ_αJ)*⊗J. Prove this
coend comparison, rather than assuming two equal underlying sums have
the same half-braiding.

For the G-torus T_α with loop values (α,1), construct the two solid
tori, their oriented boundary maps and the vectors [J] for J∈Z_α(C).
For J in the representative simple family J_α, prove these form a
basis of the state-sum torus space and the filling
vector is w_α=D⁻¹Σ_(J∈J_α)dim(J)[J]. Prove the two torus gluing
identities of [III] Lemmas 11.1–11.2 with the actual cobordism functor,
its unit/tensorators and link boundary map. No diagrammatic equality is
substituted for the torus-module equality.

*Needs:* §§1.1–1.2, 2.1 and 3.1–3.3;
Mathlib finite sums, linear bases and native monoidal natural isomorphisms.

Sources: [GC] Appendix A; [III] formulas (13)–(16), §§10.4–11
and the handle-object discussion of §8.2.

### 4.2 Graph-HQFT equivalence and its restrictions

Use the torus filling vector and the S³ graph formula to prove the
state-sum surgery expansion with D^(−n−1) and every dim(J_i) factor.
Identify it with 3.2's centre surgery invariant for every closed colored
G-graph. Construct the surface isomorphisms, then prove their naturality
for every graph G-cobordism, compatibility with tensor/disjoint union,
empty surface and duality. Use the source nondegenerate graph-cobordism
pairings and the surface-space comparison, including the spanning and
independence arguments; scalar equality on closed manifolds alone is
not the natural equivalence. Construct the comparison lemma on the
native rigid graph-cobordism category: a nondegenerate functor's surface
spaces are spanned by bordisms from the empty object, pairings are
determined by closed composites, and equality of surface dimensions plus
these pairings gives the unique linear isomorphisms taking corresponding
bordism vectors to one another. Prove well-definedness, spanning,
invertibility, naturality and the monoidal diagrams. The comparison lemma is [TV] Lemma 17.2, invoked in [III] §12.
Construct its stated spanning/pairing argument on this native
graph-cobordism category; no unprovided universal-construction lemma
is assumed from *Monoidal Categories and Topological Field Theory*.

The comparison has the following direct linear argument over the stated
field. Let F_Σ be the free vector space on colored fillings, with maps
a_Σ:F_Σ→|Σ|_C and b_Σ:F_Σ→τ_(Z_G(C))(Σ) sending each filling to
its vector. The latter is surjective by 3.2's filling-span theorem.
If a_Σ(v)=0, pair with the vector of every cap. The scalar equalities
on closed colored composites imply that b_Σ(v) pairs to zero with
every surgery cap vector. Those vectors span the opposite surface
space, and its perfect cylinder pairing gives b_Σ(v)=0. Hence b_Σ
descends to a surjection im(a_Σ)→τ_(Z_G(C))(Σ). The surface-space
dimension equality of 4.1 forces im(a_Σ)=|Σ|_C and makes this map an
isomorphism. Thus both kernels coincide, and the comparison is the
unique map taking every state-sum filling vector to its surgery vector.
Naturality follows by composing each filling with a colored cobordism;
the disjoint-union and unit diagrams follow on filling generators.
This also proves state-sum filling-span nondegeneracy, rather than
assuming it to define the comparison. Perfect pairings used here come
from the separately constructed finite duality and strong monoidality;
the ordinary radical quotient alone does not supply them.

This gives |·|_C≅τ_(Z_G(C)) as graph HQFTs, with its actual monoidal
natural isomorphism. Restrict to empty graphs to obtain the ordinary
HQFT isomorphism and the closed G-manifold equality. At G={e} compare
with TuraevViroCentreComparison through its native centre/rank
conventions. Prove the cylinder images and induced mapping-class-group
actions of G-surfaces are intertwined, retaining the homomorphism to G
and the requirement that each mapping class preserves its G-map.

*Needs:* §§0.1–0.2, 1.1–1.2, 2.1, 3.1–3.3 and 4.1;
TuraevViroCentreComparison §3.1; Mathlib linear equivalences,
`Functor.Monoidal`, `NatTrans.IsMonoidal` and nondegenerate pairings.

Sources: [III] Theorems 1.1–1.2/8.1–8.2, Corollaries 8.3–8.5 and §12.
The ungraded supplier is compared at its characteristic-zero endpoint;
the arbitrary-G algebraically closed-field theorem is proved here.

## Scope and ownership

This roadmap owns relative/graded centres, the nonsingular pivotal
crossing construction, the arbitrary-G finite-component coends and
modularity theorem, graded graph evaluation, anomaly-free surgery graph
HQFT, arbitrary-G graph state sums and their full centre comparison.
It also owns the general closed surgery invariant and records its
projective gluing defect. General Lagrangian/Maslov-enriched modular
functors, fully extended theories, infinite-component state sums and
classification of all HQFTs are outside this scope.

CrossedModuleHomotopyStateSums owns the χ-core state-sum/HQFT for
arbitrary E and H over a field, with its lower algebraic layer over a
ring. Section 3.3 here consumes only that core at χ=(1→G) and owns the
full specialization/K(G,1)-presentation comparison, arbitrary-G/ring
extension and relative-centre-colored graph enhancement. No second
χ-core closed contraction or cylinder theory is built here, and no
section of the χ-core roadmap depends on this roadmap.

The existing finite-group equivariantization, ordinary centres, ungraded
RT surgery and TV skeleton/cylinder theory retain their owners. No
finite-group theorem is silently applied to arbitrary G and no
char-zero-only supplier endpoint proves the D≠0 field statement.

[Suggested.lean](Suggested.lean) retains `relativeCentreHom_comp`
as an illustrative tensor-morphism square on bare component families.
Its composition law is already supplied by the category instance on
the native relative centre. The construction targets are this README's
G-graded monoidal carrier with its crossing, π/Γ/δ and coends, and the
G-surface and graph-cobordism category with both HQFT comparisons.

## Exact supplier contracts

### From tensor and pivotal roadmaps

TensorGroupActionsAndEquivariantization §§0.1/3.1 supplies the left
crossing convention, action coherence and finite homogeneous extension;
§1.1b supplies normal-extension section formulas. Sections 0.1 and 1.1
here construct the arbitrary-G carrier and explicit right/left/reversal
adapters. TensorMoritaAndCentres §3.1 supplies the ordinary native centre.
PivotalSpherical supplies native traces,
partitions, ordinary induction and averaging. Its char-zero finite-centre
theorems keep those hypotheses. BraidedFusionAndModularData supplies
ordinary S/Gauss-sum interfaces; §2.1 here constructs their nonzero-D
extension and identifies them only on the neutral centre.

### From OcneanuRigidity and the native relative centre

OcneanuRigidity §§1.1–1.2 supply the basic centre of a monoidal functor
and the identity-functor comparison. Its §1.9 supplies the left and
right duals objectwise for a monoidal functor with rigid source,
with evaluation and coevaluation preserved by forgetting. For the neutral
inclusion C_e → C, §0.1 supplies the rigid source, and the rigid ambient
category supplies both underlying duals. This is the rigid-inclusion
specialization; no full-subcategory condition is added to the general
supplier statement. Section 0.2 uses these pairings for the pivotal and trace
comparison and for the neutral-component identification. At the
Tau Ceti pin use
`Functor.RelativeHalfBraiding`, `Functor.RelativeCenter`,
`RelativeCenter.ext`, `RelativeCenter.forget`,
`RelativeHalfBraiding.tensor`, `RelativeHalfBraiding.tensorUnit`, and
`RelativeCenter.centerEquiv` (or its inverse for Z(id)→Center).
The carrier accepts a lax monoidal functor. In §0.2 it is instantiated
at the monoidal inclusion. The ambient category supplies
monoidal preadditivity, linearity and finite biproducts for the
corresponding centre instances.

### From the native universal construction

In Tau Ceti's `TauCeti.UniversalConstruction` namespace, `radical`,
`State`, `stateMap_mk`, `stateMap_id`, `stateMap_comp`, `stateFunctor`
and `statePairing_injective` take a k-linear category, an object U,
and a linear evaluation of End(U). The last gives injectivity into
the dual of the outgoing test module. With U the monoidal unit and
monoidal linearity, `stateFunctorLaxMonoidal` and
`stateFunctorLaxBraided` supply the coherent tensor and unit maps in
the symmetric case. Multiplicativity under composition and unit
normalization give `unitEquiv`. The conditional
`stateFunctorMonoidalOfIdEqSum` additionally requires finite
identity resolutions through U. Section 3.2 supplies the geometric
envelope, the evaluation laws, and the finite, strongly monoidal
handlebody comparison on the resulting states.

### From geometric and TQFT roadmaps

DiagrammaticCoherence supplies ordinary typed ribbon words and local
evaluation. GeometricTopology supplies collars, link exteriors, Dehn
fillings, surfaces and triangulations. Section 3.1 here builds G-maps,
tracks, meridians and their colored coherence. ReshetikhinTuraevSurgeryInvariants
supplies ordinary Kirby identities and normalizations;
ModularFunctorsAndAnomalyReconstruction §§2.3, 3.1–3.4 supplies the
ordinary surgery functor, handlebody maps and anomaly-free descent.
Section 3.2 builds the G-enhancement and identifies its handlebody
model with the native filling states. TuraevViroStateSum supplies ordinary skeleton moves,
boundary normalization and cylinder images; section 3.3 builds the
arbitrary-G and graph enhancement. TuraevViroCentreComparison supplies
the characteristic-zero G={e} comparison for the explicit specialization
in 4.2, not the graded theorem.

### From CrossedModuleHomotopyStateSums

Sections 1.2 and 2.2 supply the χ-core closed contraction, outgoing
boundary normalization and cylinder-image HQFT for arbitrary E and H
over a field, using finite simple sets per fixed H-component and
invertible neutral dimension. Section 3.3 here specializes that core to
χ=(1→G) and owns the complete comparison with spherical G-fusion input,
pointed K(G,1) surfaces/bordisms, closed scalars and cylinder-image
HQFTs. Only the core §§1.2, 2.2 is an input. Its §3.1 is limited to
constant maps, push-forwards and phantom-map controls and neither
supplies nor consumes this specialization. The core theory, shared
surgery and classifying-space nerve retain their respective supplier
owners; this roadmap adds the arbitrary-G/ring extension and
relative-centre-colored graph enhancement.

## References

The book locators [HQFT] and [TV] below are indirect citations from
[II] and [III]; the books have not been independently read. The stated
construction targets do not claim that these locators verify the full
arbitrary-G/ring or graph comparison.

- [GC] V. Turaev and A. Virelizier, *On the graded center of graded
  categories*, [arXiv:1208.5696v1](https://arxiv.org/html/1208.5696v1),
  §§3–10 and Appendix A. Displayed morphism types control the δ direction;
  graded free-functor degrees follow the actual coend.
- [I] V. Turaev and A. Virelizier, *On 3-dimensional Homotopy Quantum
  Field Theory, I*, [arXiv:1202.6292v2](https://arxiv.org/html/1202.6292v2),
  §§3–8, Theorems 7.1/8.4 and the boundary gluing/projector construction.
- [II] V. Turaev and A. Virelizier, *Surgery HQFT*,
  [arXiv:1303.1331v1](https://arxiv.org/html/1303.1331v1),
  §§3–13, especially colored evaluation, Theorem 13.1 and §13.3.
- [III] V. Turaev and A. Virelizier, *On 3-dimensional homotopy quantum
  field theory III: comparison of two approaches*,
  [arXiv:1911.10257v1](https://arxiv.org/html/1911.10257v1),
  §§2–12 and Appendix A, Theorems 1.1–1.2/8.1–8.2.
- [HQFT] V. Turaev, *Homotopy Quantum Field Theory*, EMS Tracts in
  Mathematics 10, European Mathematical Society, 2010, Chapter VII
  (the surgery construction locator given in [II] §13.3).
- [TU00] V. Turaev, *Homotopy field theory in dimension 3 and
  crossed group-categories*, [arXiv:math/0005291v1](https://arxiv.org/html/math/0005291v1),
  Lemmas 6.4–6.5 (printed pp. 29–30), §§10.2–10.4, including
  (10.2.a)–(10.2.b) and the operator reformulation, and Lemma 10.5
  with its proof (printed pp. 54–55).
- [TV] V. Turaev and A. Virelizier, *Monoidal Categories and Topological
  Field Theory*, Progress in Mathematics 322, Birkhäuser, 2017.
  The locators used by [III] are Theorem 5.4 for the Gauss sums,
  §15.7 and Theorems 16.1–16.2 for state-sum/graph constructions,
  §17.4 for the surface comparison and Lemma 17.2 for the
  nondegenerate-functor comparison.
- [UC] F. Costantino, *Notes on Topological Quantum Field Theories*,
  Winter Braids Lecture Notes 2 (2015), Course I, 1–45,
  [publisher PDF](https://proceedings.centre-mersenne.org/item/10.5802/wbln.7.pdf),
  Proposition 3.5 and proof, printed I–5–I–6; §7.1, Theorem 7.1,
  printed I–33; §7.2, printed I–34 onward; Theorem 7.9, printed I–35.
  These sections concern ordinary ℂ-linear quantization and the
  change of cobordism data for the extended SU(2) invariant.
- [Mü] M. Müger, *From subfactors to categories and topology. II.
  The quantum double of tensor categories and subfactors*,
  Journal of Pure and Applied Algebra 180 (2003), 159–219,
  Theorem 1.2, printed pp. 160–161,
  [author PDF](https://www.math.ru.nl/~mueger/PDF/10.pdf)
  (the modularity result invoked in [GC] §5.5).
- [SV] K. Sözer and A. Virelizier, *Monoidal categories graded by crossed
  modules and 3-dimensional HQFTs*,
  [arXiv:2207.06534v3](https://arxiv.org/html/2207.06534v3),
  Remark 4.11, the remark after Theorem 7.1, §8.8 and Theorem 9.5
  (§9.7), for the χ=(1→G) categorical, closed-state-sum and HQFT
  comparisons used in §3.3.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
