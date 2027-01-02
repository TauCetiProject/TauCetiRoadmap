# Roadmap: modular functors and anomaly reconstruction

**Summary.** Construct the modular functor and the weighted three-dimensional
ribbon-graph TQFT of a modular tensor category, on labeled surfaces of every
genus. The construction includes sewing, mapping-class actions, perfect
duality and, for a unitary category, positive Hermitian forms. Over ℂ, prove that a
modular functor is determined up to natural equivalence by its genus-zero
data, without assuming duality or unitarity. Keep the genuine scalar and
symplectic-character hypotheses of stricter normalization theorems.

PivotalSpherical supplies categorical traces and split simple decompositions;
BraidedFusionAndModularData supplies nondegenerate categorical modular data;
DiagrammaticCoherence supplies ribbon-graph evaluation;
ReshetikhinTuraevSurgeryInvariants supplies surgery and its weight-zero scalar
invariant; and GeometricTopology supplies actual marked surfaces, the
topological sewing carrier and marking complex. WrappedFukayaCategoriesDictionary
supplies the canonical inertia index of three Lagrangians. Layers 0–1 construct the surface
category and its modular-functor axioms. Layer 2 constructs the functor from
a category, Layer 3 extends it to weighted cobordisms, Layer 4 develops
duality and normalization, and Layer 5 reconstructs it from genus zero.
Layer 6 checks the resulting surface and anomaly conventions concretely.

## Conventions

Use Mathlib categories, functors, natural isomorphisms, linear maps, tensor
products, finite direct sums and modules. A manifold remains a type with its
native topology and manifold instances; points, orientations and Lagrangians
are extra data on it. Only the category of such decorated manifolds is
bundled. State equivalences of actual categories or linear maps, rather than
existence of an unspecified object satisfying an unexpanded property.

A label set I is finite, with involution i ↦ i* and fixed vacuum 0=0*.
A Walker marked surface is a closed compact oriented smooth surface, a
finite set of points, a positive projective tangent ray and a label at each
point, and a componentwise Lagrangian in integral first homology. Use the
realified intersection form for the Wall correction. The rational extension
in weighted cobordisms is compared with this lattice convention. Pointed
isotopies preserving first jets and marked isotopies preserving projective
rays are different notions, related by the isotopy-class bijection that
GeometricTopology §1.7.3 proves; use that comparison explicitly.
Boundary-based Lego markings and Walker point markings are also different
structures; their adapters are constructions.

For the axiomatic theory use a commutative coefficient ring K and finite
projective K-modules, with tensor unit K. The category construction uses an
actual split finite K-linear ribbon category C: simple representatives X_i,
End(X_i)≅K, zero off-diagonal Hom, complete finite decompositions and finite
projective Hom spaces. Require the ribbon fusion input to be modular:
its categorical S matrix is invertible. Require invertible simple
dimensions d_i, a chosen unit D with D²=Σ_i d_i², and the units
Δ±=Σ_i d_i²θ_i^±1 with Δ+Δ−=D². For ribbon fusion categories over an
algebraically closed field of characteristic zero, §2.1 identifies S
invertibility with triviality of the Müger centre. In that field case it
derives the scalar identities under nondegeneracy and the stated choice of
D, using the cited suppliers. Rep(ℤ/2) and sVec are degenerate controls
and are excluded.
A unitary specialization has K=ℂ and a compatible categorical dagger.

Use the forward ribbon twist θ_i. Put κ=Δ+/D=D/Δ−. Thus κ is the anomaly
scalar and τ(S³)=D⁻¹. An integer weight n acts by κ^n. This agrees with the
weight-zero surgery convention; it is not the normalization WRT(S³)=1.
Keep D as data. Orientation reversal changes the weight's sign and labels
to their duals; complex conjugation requires the compatible unitary input.

A source locator below refers to the exact arXiv version in References.
A source display involving a diagram is implemented by a typed coupon/
evaluation composite, with its boundary words and framing specified. The
source's type or index mistakes are not mathematical conventions.

## Layer 0: marked surfaces and the central extension

### 0.0 Maslov correction and weighted geometric carriers

Use WrappedFukayaCategoriesDictionary §9.4's inertia index
τ(λ₁,λ₂,λ₃) for three Lagrangians in a finite-dimensional real
symplectic vector space. Retain its actual quadratic form, radical and sign
convention. Consume the supplier's symplectic-isomorphism invariance, direct-sum
additivity, sign reversal τ_(−ω)=−τ_ω, alternation, equal-entry vanishing
and four-term identity. Prove the rational-to-real scalar-extension
comparison needed for integral surface homology. For a symplectic action and fixed L, define
c(f,g)=τ(L,fL,fgL); derive the normalized cocycle law, the associated
central extension and change-of-base-Lagrangian isomorphisms. For the Gilmer–Masbaum convention, put W=(λ₁+λ₂)∩λ₃ and
define B(a,b)=ω(a₂,b₁), where a=a₁+a₂ and b=b₁+b₂ with a_j,b_j∈λ_j.
Prove this symmetric form well-defined, including its radical, and prove
μ:=signature(B)=τ(λ₁,λ₂,λ₃). This compares the two actual forms;
no second generic Maslov carrier is introduced. The four-term theorem remains explicitly
dependent on WrappedFukayaCategoriesDictionary §9.4's recorded
Kashiwara–Schapira source boundary.

For compact oriented smooth three-manifolds with parametrized closed
boundary, specify a componentwise rational boundary Lagrangian and an
integer weight. Construct boundary-preserving diffeomorphisms, collars,
gluing, cylinders and disjoint union. Use AlgebraicTopology §6.4 to prove
that ker(H₁(∂M;ℚ)→H₁(M;ℚ)) is Lagrangian. For a union Σ of boundary
components let Σᶜ=∂M∖Σ and write i_Σ and i_Σᶜ for the inclusion-induced
maps to H₁(M;ℚ). Transport the chosen Lagrangian λ(Σᶜ) across M by
setting λ_M(Σ)=i_Σ⁻¹(i_Σᶜ(λ(Σᶜ))). Prove this image under the
homological relation is Lagrangian. When Σ=∂M it is the full-boundary
kernel. On an end of Σ×I it is the chosen Lagrangian transported from
the other end. Prove composition of these relations by Mayer–Vietoris
and use the four-term identity for the correction, with

    w(M∪_ΣN)=w(M)+w(N)−τ_Σ(λ_M(Σ),λ(Σ),λ_N(−Σ)).

Prove independence of collars and representatives, associativity,
orientation reversal and disjoint-union additivity. For mapping cylinders
pin the same convention by

    C(g,n)∘C(f,m)=C(gf,n+m+τ(L,g*L,(gf)*L)).

Construct the central weight-one cylinder and the framed-surgery adapter.
For handlebodies H₁,H₂,H₃ with common oriented boundary Σ and
λ_i=ker(H₁(Σ;ℚ)→H₁(H_i;ℚ)), construct the four-manifold W by
attaching the three I×H_i in the cyclic order of Gilmer–Masbaum's
Figure 4 to the product-oriented D²×Σ, with D² given its standard
orientation. Define signature(W) on the compact oriented W with boundary
using the intersection form on H₂(W;ℝ). For x,y in that group, take the
Poincaré–Lefschetz duals in H²(W,∂W;ℝ), cup the dual of x with the image
of the dual of y in H²(W;ℝ), and evaluate on [W,∂W]. Take the signature
on the quotient by the radical. Prove the exact comparison
signature(W)=τ_Σ(λ₁,λ₂,λ₃). State more
general Wall nonadditivity only for an explicit four-manifold decomposition
with its boundary-intersection orientation; do not infer a free-standing
signature-additivity rule.

*Needs:* TauCetiRoadmap.WrappedFukayaCategoriesDictionary §9.4;
TauCetiRoadmap.AlgebraicTopology §§6.3–6.4;
TauCetiRoadmap.GeometricTopology §§1.1, 1.7, 5.2, 9.1;
Tau Ceti's canonical TauCeti.SymplecticForm.IsLagrangian and Mathlib
quadratic forms, sigPos/sigNeg, homology and groupCohomology.IsCocycle₂.

**Checks.** Repeated equal Lagrangians give zero. Replacing ω by −ω
negates the correction. Extended surgery on a +1-framed unknot in weight-zero S³ has
weight signature([1])=+1 (Gilmer–Masbaum Lemma 2.2). For a·b=1 on a torus,
the ordered meridians a,b,a+b give q(s,t,u)=st−tu−us, with eigenvalues
1,−½,−½ and signature −1. The W-form is −u² and also has signature −1.
For the order a,a+b,b both indices are +1. Specify the three attaching
arcs counterclockwise in the oriented D², with the source's boundary
identifications, before comparing the four-manifold signature. The central cocycle is normalized:
c(1,g)=c(g,1)=0.

Source boundary: Gilmer–Masbaum, arXiv:0912.4706v3, §2 equation (1),
§3 equation (2) and §8 equation (15), as recorded by the canonical
supplier. Kashiwara–Schapira Theorem A.3.2 remains uncertified in that
supplier; it is not newly claimed verified here.

### 0.1 Weighted marked-surface category

Consume GeometricTopology §1.7.3's marked-surface groupoid and homology
transport. A morphism Σ₁→Σ₂ is ([f],s) with orientation-preserving marked
isotopy class [f] and s∈ℤ. Define

    (g,t) ∘ (f,s) = (gf, t+s−μ((gf)*L₁,g*L₂,L₃)).

Construct identities, inverse morphisms, disjoint union and its symmetric
monoidal coherence. Prove associativity using the four-term Maslov relation,
not an assigned group law. Identify the central integer-weight morphisms,
orientation reversal ([f],s)↦([f],−s), and the forgetful central extension of
marked mapping-class groups. Compare mapping cylinders with the generic
weighted-cobordism category, including the order of the three Lagrangians.

*Needs:* §0.0; TauCetiRoadmap.GeometricTopology §1.7.3;
Mathlib categories, isotopy quotients, integer addition and monoidal functors.

**Check.** When all three transported Lagrangians coincide, composition adds
weights. Reversing the surface orientation negates μ, as the displayed
orientation-reversal rule requires.

Source: Andersen–Ueno §2, Definitions 2.2, 2.4–2.5 and Remark 2.1 (p. 6);
Gilmer–Masbaum §3 equation (2).

### 0.2 Ordered sewing and factorization surfaces

For two distinct points, retain their order, dual labels i,i*, and an
orientation-reversing projective-linear gluing map c between their tangent
circles with c(v₋)=v₊, so the blown-up boundary base points are identified. Use GeometricTopology §1.7.3's actual blow-up and sewing surface.
For the collapsed nodal surface Σ′, with n:Σ→Σ′ and q:Σ_sewn→Σ′, the new
Lagrangian is L_sewn=q*⁻¹(n*L). Prove L_sewn is Lagrangian for the
integral intersection pairing, componentwise: use the nodal homology exact
comparisons and surface Poincaré duality to prove isotropy and maximality,
then compare its rational and real extensions. For a same-component sewing,
identify ker q* with the new seam generator and include it in L_sewn; for
a different-component sewing give the direct-sum comparison. Construct the inverse cut operation when the seam's
homology class lies in L; prove their comparisons, including separating and
nonseparating cuts, disconnected sources, and commuting disjoint sewings.
Prove naturality for morphisms, disjoint union, gluing-map isotopy and the
integer correction. The seam class is retained when a handle is created.

*Needs:* §0.1; TauCetiRoadmap.GeometricTopology §1.7.3;
TauCetiRoadmap.AlgebraicTopology §§6.3–6.4;
Mathlib finite sets, submodule images and preimages.

**Check.** Blowing up two points of S² gives an annulus, whose first homology
has rank one; capping it gives rank zero. The capping map is not an
isomorphism of their unquotiented first homology groups. Sewing the two points of S² produces T²;
L_sewn is the rank-one seam lattice, although H₁(S²)=0.

Source: Andersen–Ueno §2, gluing construction immediately before Remark 2.3,
Remark 2.3, Definition 2.8 and Remark 2.4; Andersen–Petersen Proposition 5.1.1.

## Layer 1: the modular-functor specification

### 1.1 Walker axioms and their usable API

Define a symmetric strong monoidal functor V from §0.1 to finite projective
K-modules and sewing isomorphisms

    ⊕_(i∈I) V(Σ with the two points labeled i,i*) ≅ V(Σ_sewn).

State the source axioms separately: disjoint-union compatibility;
associativity of sewing disjoint pairs; naturality under marked morphisms;
independence of the gluing-map choice; V(∅)≅K; the one-point sphere is K
exactly for vacuum and zero otherwise; and the two-point sphere is K
exactly for dual labels and zero otherwise. The sphere requirements assert
isomorphisms, not preferred basis vectors. Develop block inclusions and
projections, inverse factorization, permutation and repeated-sewing formulas,
zero-summand elimination and vacuum insertion/removal. Give the explicit
comparison with Andersen–Ueno MF1–MF5, whose sewing axiom groups several
of these diagrams together. Duality and unitarity are separate structures.

*Needs:* §§0.1–0.2; Mathlib finite projective modules, finite direct sums,
linear equivalences and symmetric monoidal categories.

Source: Andersen–Ueno §2, Definitions 2.3–2.11 and axioms MF1–MF5;
Andersen–Petersen Definition 4.1.1.

### 1.2 Morphisms, equivalences and convention adapters

Define a morphism of modular functors as a monoidal natural transformation
commuting with every sewing block. Define natural equivalence using an
invertible transformation; prove identity, composition, inverse and change
of label/coefficient identifications. Define a sewing quasi-isomorphism with
specified label units γ_i, γ_iγ_(i*)=1, multiplying its i block. Distinguish
it from strict natural equivalence. Construct the boundary/point and
Turaev/Walker adapters, carrying their actual sewing and weight diagrams;
do not identify the axioms merely because the theories have the same name.

*Needs:* §1.1; TauCetiRoadmap.GeometricTopology §1.7.3;
Mathlib natural transformations, units and equivalences.

Source: Andersen–Petersen Definition 9.0.1; Andersen–Ueno §2,
Definitions 2.3–2.11.

### 1.3 Genus-zero data and choices of vectors

Construct standard zero-, one-, two- and three-point spheres, their marked
mapping-class groupoid actions, and chosen nonzero vacuum and dual-pair
vectors with their normalization equations. Define the actual ordered
three-point spaces and F, rotation, braiding and twist maps from sewing and
surface morphisms. State tensor/factorization formulas, pentagon and hexagon
with boundary labels and source/target spaces explicit. Keep genus-zero
groupoid actions as part of the data; dimensions and fusion coefficients
alone do not determine these maps. Prove transport under changes of chosen
vectors and bases, including multiplicities greater than one.

*Needs:* §§1.1–1.2; TauCetiRoadmap.GeometricTopology §9.3.8;
Mathlib bases, finite direct sums and linear equivalences.

Source: Andersen–Ueno Definition 3.1 (A and B), the normalization of
ζ₀ and ζ(λ), and equation (3) in §3 (pp. 11–12);
Bakalov–Kirillov §4.7 and Main Theorem 4.9.

## Layer 2: construction from a modular tensor category

### 2.1 Categorical inputs and their scalar identifications

Construct the split finite ribbon input of Conventions from a ribbon fusion
category over an algebraically closed characteristic-zero field whose
categorical S matrix is nondegenerate, equivalently whose transparent
centre is trivial. Use actual
categorical dimensions, Hom spaces, duals, traces and the categorical S
matrix. Establish the specified units and choose D; never replace d_i by
Frobenius–Perron dimensions. Over general K, prove change of scalars whenever
the chosen scalar extension preserves the stated projective decompositions
and units. Choose isomorphisms q_i:X_(i*)≅(X_i)*, including the self-dual case,
and prove the typed coupon transport identities used for sewing.

*Needs:* TauCetiRoadmap.PivotalSpherical §§2.1, 3.1–3.4, 8.2–8.3, 10.1;
TauCetiRoadmap.BraidedFusionAndModularData §§1.1, 2.1, 3.3;
TauCetiRoadmap.DiagrammaticCoherence §§7.1, 8.1–8.2;
Mathlib units, scalar extension, finite-dimensional linear algebra and algebraic closure.

**Negative controls.** Rep(ℤ/2) has singular S matrix [[1,1],[1,1]],
and sVec has Δ±=0; neither satisfies this input contract.

Source: Andersen–Petersen §2 (referring to Turaev Chapter II),
equation (1) for q_i, and Theorem 5.3.1 for the construction.
Definitions 1.0.1–1.0.2 concern label characters, used in §4.5.

### 2.2 Parametrized handle states

For a connected decorated type t=(g;(W_j,ε_j)), form the actual module

    Ψ(t)=⊕_(a∈I^g) Hom_C(𝟙,(⊗_j W_j^ε_j)⊗(⊗_(h∈Fin g)(X_(a_h)⊗X_(a_h)*))).

Specify all tensor parenthesizations, positive/negative boundary labels and
associator/unit comparisons. Prove finite projectivity from the split input,
construct disconnected states by unordered tensor products with their
coherence, and give changes of simple representatives and type order.
Construct standard parametrized surfaces and handlebodies realizing these
boundary words. State genus-zero and torus identifications and their
factorization bases. These are modules of categorical morphisms, not
abstract vector spaces of the expected dimension.

*Needs:* §2.1; TauCetiRoadmap.GeometricTopology §§1.7.3, 9.1;
TauCetiRoadmap.PivotalSpherical §3.3;
Mathlib finite direct sums, tensor products and finite projective modules.

Source: Andersen–Petersen §§7.2–7.3.

### 2.3 Relative ribbon-graph surgery calculus

Extend the relative decorated-pair surgery bridge from closed links to
finite embedded colored ribbon graphs with coupons representing actual
morphisms of C, fixed boundary words and parametrized boundary handlebodies.
Prove relative presentation and relative Kirby equivalence for this model,
including slides past coupons and changes of collars. Evaluate by the
DiagrammaticCoherence ribbon functor, extend the Kirby color by finite sums,
and prove the sliding and orientation/dual formulas with coupon types
preserved. Closing by handlebodies recovers the weight-zero τ invariant;
no arbitrary graph functional replaces the surgery construction.

*Needs:* §2.2; TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1, 2.1;
TauCetiRoadmap.DiagrammaticCoherence §§7.1, 8.1–8.2;
TauCetiRoadmap.GeometricTopology §§1.1, 9.1;
Mathlib finite sums and categorical composition.

Source: Andersen–Petersen §§7.2–7.3; RT surgery's relative-pair contract.

### 2.4 Coupon-level sewing and change of parametrization

Construct the annulus coupon map that replaces a dual object by the
negative boundary label, and the coupon map induced by q_i. Define the
Walker sewing block as the Turaev sewing map composed with h∘dot(q_i), in
that order. Prove naturality, independence of annulus choices and both
separating and handle-creating sewing identities by typed ribbon
composites. Construct weak boundary-parametrization maps H(f) with their
Maslov projective composition law, using §2.3 and the marking moves. Record
precisely the scalar when a Lagrangian changes. The boundary radical is
quotiented before comparing with capped closed homology.

*Needs:* §§0.0, 0.2, 2.1–2.3; TauCetiRoadmap.GeometricTopology §§1.7.3, 9.3.8;
Mathlib linear equivalences and finite direct sums.

Source: Andersen–Petersen Definition 5.2.1 (p. 14) for the sewing
block, Definition 5.1.1 (p. 12) for the weighted functor, and
Theorem 5.3.1 (p. 14) for Walker's axioms.

### 2.5 Coherent states and the full Walker construction

For parametrizations f,g of a surface with Lagrangian L, construct the
transition map from the standard modules using
κ^(−μ(f*L_std,L,g*L_std)) times the weak parametrization map for g⁻¹f.
Prove the transition cocycle and realize the state module as coherent
families, or the equivalent quotient of pairs (x,f). Prove its canonical
identification with each parametrized Ψ(t), finite projectivity, independence
of all parametrization choices and natural transport. Define
Z([f],s)=κ^s H(G[f]) through the blow-up adapter, and prove every separate
axiom of §1.1, including the sphere and commuting-sewing axioms. Construct
monoidal natural transport under ribbon equivalences and compatible scalar
extension. This target is the full modular functor, not only its torus matrices.

*Needs:* §§0.1–0.2, 1.1–1.2, 2.2–2.4;
Mathlib quotients, linear equivalences and monoidal natural isomorphisms.

Source: Andersen–Petersen §7.3.1 (p. 19) for the transition map and
coherent families, Definition 5.1.1 (p. 12) for the integer-weight
factor, and Theorem 5.3.1 (p. 14) for Walker's axioms.

## Layer 3: the general anomalous TQFT

### 3.1 Decorated weighted cobordisms and their geometric comparison

Use §0.0's actual compact oriented weighted cobordisms with parametrized
boundary and componentwise boundary Lagrangians. Add the
embedded C-colored ribbon graph and coupons of §2.3. Construct the bordism
category modulo boundary-preserving diffeomorphism and graph isotopy;
prove associativity, mapping-cylinder comparison, disjoint-union symmetric
monoidal coherence, orientation reversal and independence of collar choices.
Retain the induced boundary-kernel Lagrangian as distinct from the chosen
one. An integer weight is geometric anomaly data, not a label erased before
composition.

*Needs:* §§0.0–0.1, 2.3;
TauCetiRoadmap.DiagrammaticCoherence §7.1;
Mathlib categories and monoidal categories.

Source: Gilmer–Masbaum §2 equation (1) and §3 equation (2);
Andersen–Petersen §§7.2–7.3.

### 3.2 Actual cobordism maps and the outgoing handle factor

Cap a parametrized ribbon-graph cobordism by the standard handlebodies and
apply the relative τ invariant to the resulting closed graph. Use the
perfect categorical handle pairing to define the linear map j between
§2.2's modules, proving finite-projective representability rather than
assuming a nondegenerate pairing. Compose j on its outgoing summand indexed
by a∈I^g with the diagonal factor

    D^(1−g) ∏_(h∈Fin g) d_(a_h).

Prove relative-presentation independence, the identity-cylinder calculation,
disjoint-union compatibility and the raw composition formula with its
explicit Maslov scalar. Carry the incoming/outgoing orientations through
the pairing; the handle factor is not inserted on both boundaries.

*Needs:* §§2.1–2.4, 3.1; TauCetiRoadmap.PivotalSpherical §§3.1–3.3;
TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants §2.1;
Mathlib finite projective duality and linear maps.

Source: Andersen–Petersen §7.2.2, the pairing, j and η construction.

### 3.3 Weight correction and symmetric monoidal functoriality

Derive the exact scalar correcting §3.2's raw map from the weight-zero
surgery formula and §3.1's gluing weight. Define the map of a weighted
cobordism using κ to that integer correction, and transport it to the
coherent states of §2.5. Prove actual composition, identity, tensor and
mapping-cylinder laws, obtaining a symmetric monoidal functor to finite
projective K-modules. For a closed weighted graph manifold prove

    Z(M,n,Γ)=κ^n τ(M,Γ).

The scalar for a parametrized boundary is calculated from the actual
boundary Lagrangians and signature, not left as an unspecified λ(M).
Prove all changes of boundary parametrization using the transition maps.
For a zero-weight S³ recover D⁻¹; a closed surgery presentation has coefficient
D^(−m−1)κ^(−signature(B_L)).

*Needs:* §§0.0, 2.5, 3.1–3.2; TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants §2.1;
Mathlib integer powers of units and symmetric monoidal functors.

Source: Andersen–Petersen §§7.2–7.3; Gilmer–Masbaum §2 equation (1),
§3 equation (2) and §8 equation (15).

### 3.4 Choices and anomaly-free descent

Prove natural transport of the weighted TQFT under compatible ribbon
category equivalences, simple-representative changes and rank choices,
recording the induced change of κ and all maps. When κ=1, prove descent to
the ordinary oriented ribbon-graph bordism category. Section 3.5 records the resulting ordinary graph-bordism interface,
including sewing and closed values, for downstream specializations.

*Needs:* §§1.2, 2.5, 3.3;
Mathlib natural isomorphisms and quotient categories.

**Check.** A semion category has D=√2 and κ=(1+i)/√2, so forgetting the
integer extension is not justified by categorical modularity alone.

### 3.5 Ordinary graph-bordism interface

For a modular input with κ=1, expose §3.4's descended symmetric monoidal
functor on ordinary coupon-decorated ribbon-graph bordisms. Identify its
boundary modules with §2.5's coherent states, and prove compatibility of
the boundary sewing maps with this descent and graph-bordism composition.
For closed graph manifolds retain Z(M,Γ)=τ(M,Γ), including Z(S³)=D⁻¹.
Give the natural transport of this interface under the choices already
compared in §3.4, so a downstream specialization consumes the same functor
and sewing maps. There is no comparison with a separately constructed
centre functor here.

*Needs:* §§0.2, 2.5, 3.3–3.4; Mathlib symmetric monoidal functors,
natural isomorphisms and linear maps.

## Layer 4: duality, unitary structures and normalization

### 4.1 Perfect duality with its source compatibility factors

For the constructed functor build the orientation-reversal adapter using
q_i, the dual-to-negative annulus coupon and the consistently chosen
half-twist. Construct the perfect pairing Z(Σ)⊗Z(−Σ)→K using the
categorical cylinder and compare its conventions with the modular-functor
surface pairing. Fix the twist units of the comparison on the two-point
sphere, using the paired orientation adapters on the sewing maps as well.
In the twist-free comparison, for the matched sewing maps g_i and
g_i^opp on opposite orientations, prove

    P_Σ(g_i x,g_i^opp y)=D^ε d_i⁻¹ P_(Σ(i))(x,y),

where ε=0 for different components and ε=1 for a single component.
Compare the paired ribbon composites, including the Dehn-twist transition
of the opposite parametrization in Andersen–Petersen (27) and in the
proof of Proposition 11.4.5. Track this twist in other ray conventions. Prove naturality for weighted morphisms,
multiplicativity, orthogonality of different sewing summands and the
orientation-reversal factor. The closed RT evaluations on the cylinder
coevaluation states use the convention compared in §4.4. The axiomatic
duality structure is not used in Layer 5.

*Needs:* §§2.4–2.5, 3.2–3.3; TauCetiRoadmap.PivotalSpherical §§3.1–3.3;
Mathlib perfect bilinear pairings and dual modules.

Source: Andersen–Petersen Definition 11.0.2 and Theorem 11.2.1.

### 4.2 Gauge changes with honest coefficient-ring hypotheses

For q′_i=f_i q_i, f_i∈Kˣ, construct labelwise maps
Φ(Σ)=(∏_(p∈P) α_(label(p))) id and the sewing correction γ_i.
Prove the quasi-isomorphism equations under the actual root condition

    (α_i α_(i*))² f_i f_(i*)=1,
    γ_i=(α_i α_(i*) f_i)⁻¹.

Prove strict equivalence when the chosen coefficients make γ_i=1, including
f_i=f_(i*) and α_iα_(i*)=f_i⁻¹. Treat self-dual labels separately: a needed
square or fourth root must be chosen, or the result stated after a
specified scalar extension containing it. Prove composition/inverse and
pairing transport. Do not claim all such roots exist over arbitrary K.

*Needs:* §§1.2, 2.5, 4.1; Mathlib units, scalar extension and linear equivalences.

Source: Andersen–Petersen Definition 9.0.1 and the proof of Theorem 9.0.1.

### 4.3 Unitary modular functors and sewing norms

For an actual unitary C over ℂ, construct positive-definite Hermitian forms
on the handle states, descend them to coherent states and prove invariance
under weighted surface morphisms and multiplicativity. Prove κ has modulus
one. Define a unitary modular-functor structure with positive sewing weights
and its explicit duality/Hermitian compatibility factor. If
q_i†q_i=λ_i id, retain the source's sewing weights: D d_i⁻¹λ_i when the two
points are on the same component, and d_i⁻¹λ_i when they are on different
components, with the source's positive rank convention. Prove positivity
and all diagrams before applying any normalization. In the convention of
Andersen–Petersen (32), (35) and (39), the comparison scalar is the product
of (λ_(i*) μ_i)⁻¹ over marks, where μ_i is the label reversal scalar from
duality. A dagger alone without positivity is not this structure.

*Needs:* §§2.1–2.5, 4.1; Mathlib complex inner products, adjoint linear maps,
finite-dimensional positivity and norms.

Source: Andersen–Petersen Definition 12.0.1 and Theorem 13.0.1,
especially equations (36)–(39) (p. 38). Equations (37) and (38) are
Hermitian identities, with the factor λ_i from q_i†q_i.

**Check.** In the unitary pointed category on ℤ/3 with
q(a)=exp(2πia²/3), begin with unitary dual identifications and reversal
scalars 1, then replace q_1 by 2q_1 while leaving q_2 unchanged. Since
1*=2, equations (36) and (46) give λ_1=4, λ_2=1, μ_1=2 and
μ_2=1/2. On the one-dimensional sphere state with labels (1,1,1),
(39) gives (λ_2μ_1)⁻³=1/8. Using the norm at the same label would
instead give (λ_1μ_1)⁻³=1/512. This distinguishes the dual-label
factor without requiring λ_i=λ_(i*); the definition is recalled again
on p. 44.

### 4.4 Genus-normalized pairings and symplectic multiplicity

Over an integral domain choose q with reversal scalar μ_i=1 on
non-self-dual pairs and use compatible specified roots. Use §4.1's surface pairing and scale it by D^(−g) on
each connected genus-g component. Sewing between different components
preserves the sum of their genera and introduces no rank factor. Sewing
within one component increases the genus by one, so D^(−g) cancels the
factor D there. This leaves d_i⁻¹ in both cases.

If q(u)_i=u_i q_i is used for sewing and q(w)_i=w_i q_i for duality,
with dual-invariant units u and w, the remaining factor is
u_i u_(i*)/(d_i w_i w_(i*)). Multiply the pairing based on q(w) by
s_i⁻¹ at each mark of label i, with compatible choices satisfying

    s_i s_(i*) = d_i w_i w_(i*)/(u_i u_(i*)).

Indeed the input has the two extra marks, so the ratio of the output
scale to the input scale contributes s_i s_(i*). For a self-dual label
specify the required square root in K or in a stated extension.
With dual-invariant label scalings, prove the reversal sign (−1)^ν,
where ν counts the marks with a self-dual label of duality sign −1.
Construct pairing-preserving natural equivalences between solutions
under the required roots. In the unitary setting use the positive
Hermitian scale D^(−g)∏_p h_(label(p)). Choose q and u so that
λ_i |u_i|² is invariant under i ↦ i*, and take positive h_i satisfying
h_i h_(i*)=λ_i |u_i|²/d_i. For unitary q and dual-invariant u take
h_i=|u_i|/√d_i. Prove the resulting compatibility between the two
structures and the corresponding isometries.

*Needs:* §§4.1–4.3; Mathlib units, integral domains, integer powers and complex norms.

Source: Andersen–Petersen arXiv:1602.04907v2, Proposition 11.4.4
(p. 30), equations (37)–(38) (p. 38), and §§14–15. At u=1, (37)
gives D·d_i⁻¹λ_i, whereas (49) gives D⁴·d_i⁻¹λ_i for the same
Hermitian sewing calculation. Use (37)–(38) for the rank convention.
Definition 14.0.2 and (44), (49), (51) and (53) record the D⁴/D^(−4g)
branch. The mark factors above follow from cancelling the sewing
weights, including their direction: with the roots named in (52), the
bilinear scale uses the inverse root product of (51).

**Check.** Use the sewing-normalized dual-pair vector of §1.3
(Andersen–Ueno §3, pp. 11–12). In the unit gauge of §4.1 the nonzero
sphere pairing p satisfies p=d_i⁻¹p², since separating sewing of two
such spheres returns the same vector. Thus p=d_i. The twist in
Andersen–Petersen (42), p. 39, gives k_i⁻¹d_i on their marked pair,
where k_i is the ribbon twist scalar. Keep that factor when using
those marking conventions. Handle-creating
sewing has weight D·d_i⁻¹ in the twist-free comparison and gives
torus pairing D. Applying just the genus factor gives d_i on the
sphere and 1 on the torus and leaves separating sewing unchanged.

The closed RT controls are τ(S³, unknot coloured i)=D⁻¹d_i and
τ(S²×S¹, two fibres coloured i and i*)=1. On these connected controls
the closed evaluations are D⁻¹ times the corresponding surface
pairings. Sewing two sphere controls in the closed convention therefore
has factor D·d_i⁻¹. Compare Andersen–Petersen §7.2 (p. 19), which
separates the closed evaluation from the operator adapter. For the semion D=√2 and d_i=1,
the surface pairings are 1 and √2. A factor D^(−4g) would give
2^(−3/2) on the torus.

### 4.5 Fundamental symplectic characters and strict normalization

Define a label character χ:I→Kˣ by χ_iχ_(i*)=1 and
χ_iχ_jχ_k=1 whenever Hom(𝟙,X_i⊗X_j⊗X_k) is nonzero. Develop its group API,
transport and the implications for every nonzero sewn state space. A
fundamental symplectic character additionally has value −1 on symplectic
self-dual labels and +1 on the other self-dual labels. Given such a
character and the roots required by §4.4, construct strictly self-dual,
strictly sewing-compatible genus-normalized pairings; when the character
has unit-modulus values in the unitary case, prove strict Hermitian
compatibility. Prove this by factorizing into one-, two- and three-point
spheres and retaining the zero-state case. Do not assert the existence of
a fundamental symplectic character for every modular category: the source
poses that as a question. The theorem here is the conditional construction.

*Needs:* §§1.3, 4.2–4.4; Mathlib groups of units and finite tensor products.

Source: Andersen–Petersen Theorems 15.0.1, 15.1.1 and 16.0.2, with
Definitions 1.0.1–1.0.2 and the question in the Introduction.

## Layer 5: reconstruction from genus-zero data

For this layer set K=ℂ, as in Andersen–Ueno. The general-ring category
construction above is not used to claim the determination theorem over
every commutative ring.

### 5.1 Lagrangian-compatible decompositions and basic-data coherence

For an arbitrary modular functor as in §1.1, construct surface
decompositions whose cut curves generate the specified Lagrangian,
including low-complexity components not covered by negative-Euler-
characteristic pants decompositions. Construct the factorization maps and
the A, D, F, S transition moves. Compare them with
GeometricTopology §9.3.8's marked complex and its full relation list,
adding the weight correction for a move changing L. Prove all-genus
basic-data reconstruction: genus-zero spaces/actions, F moves and
punctured-torus S maps determine the functor and its natural sewing maps.
The proof uses connectedness and simple connectedness, not only the
connected pants graph. Prove the actual relation diagrams and descent.

*Needs:* §§0.0–0.2, 1.1–1.3; TauCetiRoadmap.GeometricTopology §§1.7.3, 9.3.8;
Mathlib fundamental groupoids, finite direct sums and natural isomorphisms.

Source: Andersen–Ueno Definition 3.1 and Lemma 3.1 for full basic-data
determination. Its lemma cites the unpublished Walker (1991) §5 proof;
the independent Lego–Teichmüller proof above is this roadmap's target,
not a claim that Andersen–Ueno supplies that proof. Bakalov–Kirillov Main Theorem 4.24,
Theorem 5.1 and Lemma 5.2.

### 5.2 Curve operators from creation, motion and annihilation

For an oriented simple curve γ and label i, create a dual-labeled pair
using the normalized two-point sphere, transport one point around γ with
its projective tangent data, and annihilate the pair by inverse sewing.
Define E_i as the vacuum F coefficient
F_(0,0)[[i,i*],[i*,i]] of the genus-zero data and normalize
α_i(Z(B)ζ₁(i*,i,0))=E_(i*). Prove E_(i*)≠0 by the source's pentagon
calculation. This uses genus-zero data only. Derive
S_(0,0)E_(i*)=S_(0,i) as a later compatibility identity, reproducing
Andersen–Ueno's normalization without assuming a torus S row as input.
Carry this scalar through the annulus matrix C and the coefficients c_i below; “inverse sewing” does not
mean an unnormalized inverse chosen independently in each label sector.
Define the resulting actual endomorphism of V(Σ); prove independence of
creation location and permitted curve isotopy, free-homotopy invariance in
the source's setting, mapping-class naturality and the required local
fusion identities. No categorical trace or unassumed duality structure
replaces this construction. Translate the original COF composite as a
chain of typed maps, resolving its inconsistent printed output indices
through the domain/codomain of that composite before writing coordinates.

*Needs:* §§0.2, 1.1, 1.3; TauCetiRoadmap.GeometricTopology §§1.7.3, 1.7.2;
Mathlib linear endomorphisms, finite sums and bases.

Source: Andersen–Ueno Definition 4.1 and the composite preceding it;
§7's definition of E, Lemma 7.2 and the pentagon calculation proving E≠0.
The source's displayed coordinate composite has inconsistent output
indices; the typed maps above determine the intended spaces. On p. 14 the
tangent-direction set of the second factorization component Σ̃″ is
printed Ṽ′=V∪{v″}; it is Ṽ″, as used in Σ̃″=(Σ̃″,P̃″,Ṽ″).

### 5.3 Annulus invertibility and Dehn-twist reconstruction

Construct the source annulus matrix C from the curve operators on its
factorization sectors and prove C invertible using the source's local
sewing argument. Obtain universal coefficients c_i from the annulus twist
and C⁻¹, and prove V(T_γ)=Σ_i c_i Z(γ,i) on every surface with the stated
framing and lift. Prove that C and all c_i are determined by genus-zero
data; include curve orientation, vacuum and boundary-twist comparisons.
For label units u_i rescaling α_i, prove C′_(i,j)=u_i C_(i,j),
c′_i=u_i⁻¹c_i and Z′(γ,i)=u_i Z(γ,i), so the twist sum is invariant.
The chosen E normalization fixes this gauge from genus zero; the coefficients
are not postulated from a preselected numerical S matrix.

*Needs:* §§1.3, 5.2; TauCetiRoadmap.GeometricTopology §1.7.2;
Mathlib finite matrices and linear equivalences.

Source: Andersen–Ueno Propositions 5.1–5.2.

### 5.4 Punctured-torus S maps and the ordered coordinate formula

Use the underlying mapping-class identities S=T⁻¹(T′)⁻¹T⁻¹ and T′=STS⁻¹
in Andersen–Ueno's convention. Construct their lifts and recover each S(λ)
from §5.3's twists and sewing. Prove the ordered F/R coordinate expression
of Andersen–Ueno Theorem 1.2. Write t_i for
its source Dehn-twist scalar, which the source calls d_i: it is not the
categorical dimension d_i of Conventions. With all multiplicity spaces
and bases as in the source, prove

    S(λ)_(μ,a)^(ν,b)=Σ_(j,m,r) t_j⁻¹ t_μ S_(j*,0)
      F̃_(μ*,ν)[[j,μ*],[ν*,λ]]_(r,a)^(b,m) R_(m,r).

Define F̃ as the source ordered composite (BR²⊗id) F (id⊗BR), with each
intermediate label space explicit. Derive S_(j*,0) from the already
reconstructed S, rather than using the formula circularly. Compare t_i
with the categorical twist through the actual surface/ribbon adapter.
Retain the central extension and boundary twist: in the boundary-based
marking groupoid S⁴=T_boundary⁻¹, not the closed-torus relation S⁴=1;
compare its lifts and integer corrections in the weighted point model.

Fix L=⟨α⟩, α·β=1, S(α)=β, S(β)=−α and T(β)=β+α, and let c be
the central weight-one identity. Write T̂=([T],0), T̂′=([T′],0) and
Ŝ=([S],0) for the endomorphisms at L. In the product below the Maslov
terms vanish because T fixes L, so

    Ŝ_AU=T̂⁻¹(T̂′)⁻¹T̂⁻¹=Ŝ.

In the conjugation ŜT̂Ŝ⁻¹, the last term is
−μ(⟨α−β⟩,⟨β⟩,⟨α⟩)=+1 in §0.0's convention. Prove

    ŜT̂Ŝ⁻¹=c∘T̂′,
    Z(T̂′)=κ⁻¹ Z(Ŝ) Z(T̂) Z(Ŝ)⁻¹.

Also compute (ŜT̂)³=c∘Ŝ² from §0.1. On the vacuum torus let e_i be the
solid torus whose meridian is α and whose core, oriented along β,
carries the label i. The
boundary parametrization of the outgoing solid torus reverses its
orientation, so its label enters the Hopf-link pairing dualized. With
BraidedFusionAndModularData's unnormalized S̃_ij, the trace of the double
braiding, and H=S̃/D, prove

    Z(Ŝ_AU)_(i,j)=S̃_(i*,j)/D,    that is,    Z(Ŝ_AU)=H⁻¹.

Since S̃_(i*,j*)=S̃_(i,j), dualizing the other label gives the same
matrix; H⁻¹=H only when every label is self-dual. The forward twist forces
the inverse: Z(T̂)=T=diag(θ_i) and (ŜT̂)³=c∘Ŝ² give
(Z(Ŝ_AU)T)³=κZ(Ŝ_AU)², while BraidedFusionAndModularData §3.2's
(S̃T⁻¹)³=Δ−S̃², stated with the inverse twist, is equivalent to
(H⁻¹T)³=κH⁻². No central scalar turns H into H⁻¹. Row 0 and column 0 of
H and H⁻¹ agree, equal to d_i/D, so the vacuum normalization S_0i=d_i/D
and the entries S_(j*,0) of the coordinate formula do not depend on
this choice.

Keep the endomorphism at L distinct from the changes of Lagrangian in the
source's sewing comparison. Follow Andersen–Ueno's proof of Theorem 1.1:
transport the weight-zero endomorphism at Θ^α by the cut identification
f_α to obtain S(λ)⁻¹. The composition identity displayed on p. 19 has a
map (Θ^α,λ)→(Θ^β,λ) on its left and a composite with domain (Θ^β,λ) on
its right; read it as the endomorphism of (Θ^α,λ) given by
Id:(Θ^β,λ)→(Θ^α,λ) after S:(Θ^α,λ)→(Θ^β,λ), which is what p. 20
transports. Use that inverse identification in deriving the
ordered formula for S(λ) above. When expressing the second twist by
conjugation in this derivation, use the displayed κ⁻¹ factor in Z(T̂′).

*Needs:* §§0.1, 1.3, 3.3–3.4, 5.2–5.3;
TauCetiRoadmap.GeometricTopology §9.3.8;
TauCetiRoadmap.BraidedFusionAndModularData §3.2;
Mathlib finite sums, matrix entries and equality of linear maps.

Source: Andersen–Ueno, arXiv:math/0611087v1, Remark 2.2 and
Definition 2.5 (p. 6), Theorem 6.1 and its proof (p. 17), the proof of
Theorem 1.1 (pp. 19–20), and Theorem 1.2 (coordinate formula);
Theorem 3.1 (genus-zero determination).
Bakalov–Kirillov §4.19 and §4.22, relations (4.14)–(4.16).

### 5.5 Full natural-equivalence determination

Given an isomorphism of genus-zero data preserving its groupoid actions,
chosen normalization equations and ordered sewing/F maps, use §5.4 to
identify the punctured-torus S maps. Extend it through §5.1's decomposition
and transition maps to a monoidal natural equivalence of modular functors,
commuting with all sewing. Prove its restriction is the given genus-zero
isomorphism and the full basic-data comparison, including disconnected
surfaces and integer-weight morphisms. State the determination theorem
with no duality or unitarity hypothesis. Do not infer uniqueness of every
automorphism or an equivalence of all axiom systems without a separate
proof: the theorem is determination up to the specified natural equivalence.

*Needs:* §§1.2–1.3, 5.1, 5.4;
Mathlib monoidal natural isomorphisms and linear equivalences.

Source: Andersen–Ueno Theorems 1.1–1.2 and 6.1.

## Layer 6: concrete convention and reconstruction controls

### 6.1 Vacuum, handles, semion anomaly and sewing checks

For Vec_K at rank D=1 identify every vacuum-only connected state with K,
sewing with the canonical tensor/unit maps, and weighted morphisms with the
identity. Compute the torus state dimension |I| and the genus-zero
three-point dimensions from actual Hom spaces for the categorical
construction. Over an algebraically closed characteristic-zero field,
derive the vacuum-labeled genus-g dimension from repeated factorization
and categorical Verlinde:

    dim Z(Σ_g)=Σ_i (d_i/D)^(2−2g).

Retain the normalization of S_0i=d_i/D. Compute the semion rank and anomaly
of §3.4, the effect of increasing weight by one, and both separating and
nonseparating sewing with the respective factors of §4.3. On the
one-holed torus test the boundary-twist relation and the lifts of §5.4.
Write X=Z(Ŝ_AU)=H⁻¹ as in §5.4. For the semion, put

    H=(1/√2) [[1,1],[1,−1]],    T=diag(1,i),    κ=(1+i)/√2.

Here H⁻¹=H. On the vacuum torus check

    Z(T̂′)=κ⁻¹XTX⁻¹,    T⁻¹(κ⁻¹XTX⁻¹)⁻¹T⁻¹=X,
    (XT)³=κX².

Here the factor κ in the cubic relation comes from the central
weight in (ŜT̂)³=c∘Ŝ². Equivalently, the conjugate of T̂ differs
from the weight-zero second twist by c. The semion cannot distinguish H
from H⁻¹, so also check a non-self-dual case. For the pointed category of
(ℤ/3,q), q(a)=ω^(a²) with ω=exp(2πi/3), the supplied dimensions are 1,
the twist is T=diag(1,ω,ω) and the unnormalized S matrix is
b_q(a,b)=ω^(2ab). Thus D=√3, Δ±=±i√3, κ=i and H_(a,b)=ω^(2ab)/√3,
with H²=C for the charge conjugation C(a)=−a. Check

    (HT)³=iI≠iC=κH²,    (H⁻¹T)³=iC=κH⁻²,
    T⁻¹(κ⁻¹HTH⁻¹)⁻¹T⁻¹=H⁻¹≠H,

so X=H⁻¹, whose (1,1) entry is ω/√3, whereas H has ω²/√3.
Use the braided pointed categories of the metric groups (ℤ/2,q), q(s)=i,
and (ℤ/3,q) above, constructed in ConcreteFusionCategories §§2.1–2.2.
From the supplied dimensions, twists and S matrices, such as (1,1),
(1,i) and [[1,1],[1,−1]] for the semion, compute D, Δ± and κ here.
Do not reconstruct their abelian cocycles, pentagons, hexagons or ribbon
structures in this roadmap. These checks use the supplied actual
categories and maps, not arbitrary matrices that happen to satisfy a modular relation.

*Needs:* §§2.5, 3.3–3.4, 4.3, 5.4–5.5;
TauCetiRoadmap.BraidedFusionAndModularData §§2.2, 3.2;
TauCetiRoadmap.ConcreteFusionCategories §§2.1–2.2;
TauCetiRoadmap.PivotalSpherical §8.1;
Mathlib finite-dimensional linear algebra and complex arithmetic.

## Scope and ownership

This roadmap owns the general Walker modular-functor API, the actual
modular-category construction, relative ribbon-graph extension, general
weighted RT TQFT, duality/unitarity with normalization hypotheses, the
Maslov-to-W-model comparison and weighted geometric cobordisms needed by
that construction, and full genus-zero determination. Generic surface
topology and marking-complex coherence belong to GeometricTopology. The
generic inertia index belongs to WrappedFukayaCategoriesDictionary §9.4;
linear Lagrangian subspaces use Tau Ceti's canonical
TauCeti.SymplecticForm.IsLagrangian in Geometry/Symplectic/Lagrangian/Basic.lean.

ReshetikhinTuraevSurgeryInvariants retains closed-link Kirby calculus and
the weight-zero invariant. TuraevViroCentreComparison retains its specific
TV/centre equivalence and GradedCentresAndHQFTComparison its graded HQFT
comparison. TuraevViroCentreComparison consumes and specializes §§2.2–2.3 and 3.1–3.4
to the centre; it is a downstream consumer, with no reverse dependency
here. This roadmap supplies the ordinary interface of §3.5 without
restating the TV/centre or graded equivalences. Numerical modular-data classification,
nonsemisimple invariants, extended higher-categorical TQFTs, conformal-block
construction from VOAs and existence of a fundamental symplectic character
for every modular category are outside scope. The last is a source question,
not an admitted theorem.

## Exact supplier contracts

### From GeometricTopology

Use §1.7.3 for actual marked/rayed surfaces, capped homology and
topological sewing, and §9.3.8 for the full Lego–Teichmüller marking
complex. Use §1.1 for collars, §1.7 for compact smooth surfaces, §1.7.2
for mapping class groups and Dehn twists, §5.2 for Dehn filling and
framed surgery, and §9.1 for handlebodies. The existing boundary-pointwise Mod(F)
and connected pants graph are not aliases for the new groupoid and its
simply-connected marked complex; they are related only through the
comparisons proved in §§1.7.3 and 9.3.8.

### From AlgebraicTopology

Use AlgebraicTopology §§6.3–6.4 for fundamental classes and
Poincaré–Lefschetz duality: the intersection form in Section 0.0's
signature comparison and the surface Poincaré duality of Section 0.2.

### From linear symplectic suppliers

Use WrappedFukayaCategoriesDictionary §9.4 for the actual inertia form,
signature, symplectic-isomorphism invariance, direct sums, sign reversal,
alternation, equal-entry vanishing and four-term laws. Use Tau Ceti's
canonical SymplecticForm.IsLagrangian, orthogonal and transport API;
Section 0.0 owns only the comparison, rational
extension, normalized group cocycle and weighted-cobordism specialization.

### From PivotalSpherical, BraidedFusionAndModularData and ConcreteFusionCategories

Use PivotalSpherical §§2.1, 3.1–3.4, 8.1–8.3, 10.1 for scalar traces,
perfect split pairings, twisted pointed categories and ribbon/pivotal
structures. Use
BraidedFusionAndModularData §§1.1, 2.1–2.2, 3.2–3.3 for categorical modularity,
the cubic modular relation, nonzero dimensions, Verlinde and Gauss
identities at the stated field generality. The general-ring split
projective input is explicit data of this roadmap, not inferred from a
characteristic-zero field theorem. Use
ConcreteFusionCategories §§2.1–2.2 for the semion and ℤ/3 pointed braided
categories, their ribbon twists and S matrices; only their anomaly computations
are owned here.

### From DiagrammaticCoherence and ReshetikhinTuraevSurgeryInvariants

Use DiagrammaticCoherence §§7.1, 8.1–8.2 for actual ribbon diagrams,
evaluation, closure and mirror/dual comparisons. Use the RT surgery
roadmap §§0.1–0.2, 1.1, 2.1 for finite Kirby colors, sliding, the geometric
surgery bridge and the relative weight-zero link invariant. Coupon graphs
and boundary-handlebody relative surgery are constructed here.

### From Mathlib and Tau Ceti

Reuse finite direct sums, ModuleCat, finite projective modules, categorical
Hom spaces, units, quadratic forms and their sigPos/sigNeg, fundamental
groupoids, smooth manifolds and actual homology. GeometricTopology §1.1
supplies smooth collars. For Maslov signatures
use the pinned Mathlib quadratic-form API rather than redefining inertia.
The low-degree groupCohomology.IsCocycle₂ convention supplies comparison
of the resulting central extension with cohomology, not a new assigned
cocycle substituted for the geometric Maslov form.

## Statements in `Suggested.lean`

`Suggested.lean` proves only the following statable scalar and character API:
`signedSignature` and `signedSignature_neg` (§0.0); `weightedScalar` and
`weightedScalar_add` (§3.3); `handleFactor` and `handleFactor_zero` (§3.2);
`sewingGauge`, `sewingGauge_dual` and `sewingGauge_strict` (§4.2);
`FusionLabelCharacter` and `FusionLabelCharacter.mul` (§4.5).
These eleven names are sanity checks on actual forms, units and categorical
Hom spaces. They supply neither the missing geometric carriers nor proofs
of the modular-functor, weighted-TQFT or reconstruction targets.

## References

- Andersen and Ueno, [Modular functors are determined by their genus zero
  data](https://arxiv.org/abs/math/0611087v1), §2 Definitions 2.3–2.11 (composition in Definition 2.5),
  Theorems 1.1–1.2, Lemma 3.1, Theorem 3.1, Definition 4.1,
  Propositions 5.1–5.2 and Theorem 6.1. This axiom system is not asserted
  equivalent to every convention called a modular functor.
- Andersen and Petersen, [Construction of modular functors from modular
  tensor categories](https://arxiv.org/abs/1602.04907v2), Definitions
  1.0.1–1.0.2, 4.1.1, 5.1.1, 9.0.1, 11.0.2, 12.0.1 and 14.0.2;
  Lemmas 5.1.1–5.1.2; Theorems 5.3.1, 9.0.1, 11.2.1, 13.0.1,
  15.0.1, 15.1.1 and 16.0.2; §7.2.2 (pairing, j and η), §§7.2–7.3. The construction review cites Turaev's
  extended TQFT; the boundary and anomaly maps remain explicit construction
  targets here. Scalar extensions used in its root arguments remain hypotheses.
- Bakalov and Kirillov, [On the Lego–Teichmüller game](https://arxiv.org/abs/math/9809057v1),
  Definitions 2.1, 2.5, 3.1 and 3.3, Proposition 3.4, §§4.1, 4.7, 4.19 and
  4.22, relations (4.14)–(4.16), Example 4.23, Main Theorems 4.9 and
  4.24, Theorem 5.1 and Lemma 5.2.
  Figures are replaced by typed move descriptions and verification of their
  endpoints, not taken as a proof of a relation.
- Gilmer and Masbaum, [Maslov index, Lagrangians, Mapping Class Groups and
  TQFT](https://arxiv.org/abs/0912.4706v3), §2 equation (1), Lemmas 2.1–2.2,
  §3 equation (2), §8 equation (15) and §8's cyclic handlebody
  four-manifold comparison. Its SO(3)-specific applications are not used as general MTC theorems.
- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS 2015,
  §8.27.9, for the tensor-category/TQFT survey motivation. This locator is
  not an exact numbered-node completeness or proof claim.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
