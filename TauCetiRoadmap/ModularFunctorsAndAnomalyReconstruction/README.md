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
rays are different notions. Boundary-based Lego markings and Walker point
markings are also different structures; their adapters are constructions.

For the axiomatic theory use a commutative coefficient ring K and finite
projective K-modules, with tensor unit K. The category construction uses an
actual split finite K-linear ribbon category C: simple representatives X_i,
End(X_i)≅K, zero off-diagonal Hom, complete finite decompositions and finite
projective Hom spaces. Require the ribbon fusion input to be modular:
its categorical S matrix is invertible, equivalently its Müger centre is
trivial. Require invertible simple dimensions d_i, a chosen unit D with D²=Σ_i d_i², and the
units Δ±=Σ_i d_i²θ_i^±1 with Δ+Δ−=D². These inputs are proved for ribbon
fusion categories over an algebraically closed characteristic-zero field
only under that nondegeneracy hypothesis, using the cited suppliers. They
are not asserted for every commutative K or every ribbon fusion category:
Rep(ℤ/2) and sVec are degenerate controls and are excluded.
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
convention. Prove the rational-to-real scalar-extension comparison needed
for integral surface homology, invariance under symplectic isomorphisms,
direct-sum additivity and reversal

    τ_(−ω)(λ₁,λ₂,λ₃)=−τ_ω(λ₁,λ₂,λ₃),

and consume the supplier's alternating, equal-entry vanishing and four-term
identity. For a symplectic action and fixed L, define
c(f,g)=τ(L,fL,fgL); derive the normalized cocycle law, the associated
central extension and change-of-base-Lagrangian isomorphisms. The equality
with the W-model convention used below is proved here; no second generic
Maslov carrier is introduced. The four-term theorem remains explicitly
dependent on WrappedFukayaCategoriesDictionary §9.4's recorded
Kashiwara–Schapira source boundary.

For compact oriented smooth three-manifolds with parametrized closed
boundary, specify a componentwise rational boundary Lagrangian and an
integer weight. Construct boundary-preserving diffeomorphisms, collars,
gluing, cylinders and disjoint union. Use AlgebraicTopology §6.4 to prove
that ker(H₁(∂M;ℚ)→H₁(M;ℚ)) is Lagrangian; distinguish this induced
kernel from the chosen boundary Lagrangian. Prove the homological-relation
composition formula by Mayer–Vietoris and the four-term identity, and define

    w(M∪_ΣN)=w(M)+w(N)−τ_Σ(λ_M(Σ),λ(Σ),λ_N(−Σ)).

Prove independence of collars and representatives, associativity,
orientation reversal and disjoint-union additivity. For mapping cylinders
pin the same convention by

    C(g,n)∘C(f,m)=C(gf,n+m+τ(L,g*L,(gf)*L)).

Construct the central weight-one cylinder and the framed-surgery adapter.
For handlebodies H₁,H₂,H₃ with common oriented boundary Σ and
λ_i=ker(H₁(Σ;ℚ)→H₁(H_i;ℚ)), construct the four-manifold W by
attaching the three I×H_i cyclically to D²×Σ and prove the exact comparison
signature(W)=τ_Σ(λ₁,λ₂,λ₃), with no extra minus sign. State more
general Wall nonadditivity only for an explicit four-manifold decomposition
with its boundary-intersection orientation; do not infer a free-standing
signature-additivity rule.

*Needs:* TauCetiRoadmap.WrappedFukayaCategoriesDictionary §9.4;
TauCetiRoadmap.SymplecticGeometry.CotangentLagrangian §2.3;
TauCetiRoadmap.AlgebraicTopology §§6.3–6.4;
TauCetiRoadmap.GeometricTopology §§1.1, 1.7, 5.2;
Tau Ceti's native symplectic tangent-image/Lagrangian predicates and Mathlib
quadratic forms, sigPos/sigNeg, homology and groupCohomology.IsCocycle₂.

**Checks.** Repeated equal Lagrangians give zero. Replacing ω by −ω
negates the correction. Weight-zero surgery on a +1-framed unknot has
weight +1 in the displayed convention. The central cocycle is normalized:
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

Source: Andersen–Ueno §2, Definitions 2.1–2.4 and Remark 2.3;
Gilmer–Masbaum §3 equation (2).

### 0.2 Ordered sewing and factorization surfaces

For two distinct points, retain their order, dual labels i,i*, and an
orientation-reversing projective-linear gluing map between their tangent
circles. Use GeometricTopology §1.7.3's actual blow-up and sewing surface.
For the collapsed nodal surface Σ′, with n:Σ→Σ′ and q:Σ_sewn→Σ′, the new
Lagrangian is q*⁻¹(n*L). Construct the inverse cut operation when the seam's
homology class lies in L; prove their comparisons, including separating and
nonseparating cuts, disconnected sources, and commuting disjoint sewings.
Prove naturality for morphisms, disjoint union, gluing-map isotopy and the
integer correction. The seam class is retained when a handle is created.

*Needs:* §0.1; TauCetiRoadmap.GeometricTopology §1.7.3;
Mathlib finite sets, submodule images and preimages.

**Check.** Blowing up two points of S² gives an annulus, whose first homology
has rank one; capping it gives rank zero. The capping map is not an
isomorphism of their unquotiented first homology groups.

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

Source: Andersen–Petersen Theorem 5.3.1; Andersen–Ueno §2,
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

*Needs:* §§1.1–1.2; TauCetiRoadmap.GeometricTopology §9.3.1;
Mathlib bases, finite direct sums and linear equivalences.

Source: Andersen–Ueno Theorem 1.2 and Lemma 3.1;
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

Source: Andersen–Petersen Definitions 1.0.1–1.0.2, Definition 4.1.1 and
Theorem 5.3.1.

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
TauCetiRoadmap.GeometricTopology §§9.1; GeometricTopology §1.1 supplies collars;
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

*Needs:* §§0.0, 0.2, 2.1–2.3; TauCetiRoadmap.GeometricTopology §§1.7.3, 9.3.1;
Mathlib linear equivalences and finite direct sums.

Source: Andersen–Petersen Definition 5.1.1, Lemmas 5.1.1–5.1.2 and
Theorem 5.3.1.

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

Source: Andersen–Petersen Theorem 5.3.1.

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

Source: Andersen–Petersen Definition 9.0.1 and Theorem 9.0.1.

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
the ordinary oriented ribbon-graph bordism category. The comparison with
an independently supplied centre functor is the downstream target of §3.5.

*Needs:* §§1.2, 2.5, 3.3;
Mathlib natural isomorphisms and quotient categories.

**Check.** A semion category has D=√2 and κ=(1+i)/√2, so forgetting the
integer extension is not justified by categorical modularity alone.

### 3.5 Comparison with the anomaly-free centre functor

For a modular centre with κ=1, construct a monoidal natural isomorphism
between the descended functor
of §3.3 and the anomaly-free centre surgery functor of
TuraevViroCentreComparison §0.2, compatible with every labeled surface,
sewing map and coupon-decorated graph-bordism map. Equality of closed
invariants alone is not a TQFT equivalence. TuraevViroCentreComparison owns
the special centre functor and its TV comparison; this roadmap owns only
the displayed comparison from its general construction. The graded HQFT
equivalence retains its existing owner.

The centre supplier specializes §§3.1–3.4. This comparison follows that
specialization and adds no reverse dependency to those sections.

*Needs:* §3.4; TauCetiRoadmap.TuraevViroCentreComparison §0.2;
Mathlib natural isomorphisms.

## Layer 4: duality, unitary structures and normalization

### 4.1 Perfect duality with its source compatibility factors

For the constructed functor build the orientation-reversal adapter using
q_i, the dual-to-negative annulus coupon and the consistently chosen
half-twist. Define the pairing Z(Σ)⊗Z(−Σ)→K by the categorical cylinder
pairing after that adapter. Prove perfection, naturality for weighted
morphisms, multiplicativity, orthogonality of different sewing summands,
the precise invertible diagonal sewing factors and the source's orientation-
reversal factor. State these equations explicitly rather than assuming
strict sewing/self-duality. Include both same-component and different-
component sewing. The axiomatic duality structure is not used in Layer 5.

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

Source: Andersen–Petersen Theorem 5.3.1 and its scalar-root proof.

### 4.3 Unitary modular functors and sewing norms

For an actual unitary C over ℂ, construct positive-definite Hermitian forms
on the handle states, descend them to coherent states and prove invariance
under weighted surface morphisms and multiplicativity. Prove κ has modulus
one. Define a unitary modular-functor structure with positive sewing weights
and its explicit duality/Hermitian compatibility factor. If
q_i†q_i=λ_i id, retain the source's sewing weights: D d_i⁻¹λ_i when the two
points are on the same component, and d_i⁻¹λ_i when they are on different
components, with the source's positive rank convention. Prove positivity
and all diagrams before applying any normalization. A dagger alone without
positivity is not this structure.

*Needs:* §§2.1–2.5, 4.1; Mathlib complex inner products, adjoint linear maps,
finite-dimensional positivity and norms.

Source: Andersen–Petersen Definition 12.0.1 and Theorem 13.0.1.

### 4.4 Genus-normalized pairings and symplectic multiplicity

Over an integral domain normalize q on non-self-dual pairs, with compatible
specified roots. Scale sewing and duality by dual-invariant units u,w;
normalize the pairing on connected genus g by D^(−g), multiplicatively on
components. Define s_i=√(w_iw_(i*))√d_i/√(u_i u_(i*)) using the declared
roots, not a choice-free square-root operation. Under u_i=s_i w_i prove
strict sewing compatibility and reversal sign (−1)^ν, where ν counts
marked points carrying a self-dual label whose duality sign is −1, with
multiplicity. Construct pairing-preserving
natural equivalences between solutions under the needed roots. Over ℂ with
unitary q and |w_i|=1 prove the corresponding Hermitian compatibility and
isometries. Give the exact equations, including the root hypotheses for a
self-dual ratio; dual-invariance alone does not supply a square root in K.

*Needs:* §§4.1–4.3; Mathlib units, integral domains, integer powers and complex norms.

Source: Andersen–Petersen Definition 14.0.2, Theorem 15.0.1 and
Definition 15.0.2. In arXiv:1602.04907v2, Theorem 13.0.1 formula (37)
gives the same-component Hermitian sewing factor D·d_i⁻¹λ_i, whereas
Proposition 11.4.4, formula (28), Definition 14.0.2 and formulas (44),
(49), (51) and (53) retain the internally inconsistent D⁴/D^(−4g)
branch. This roadmap follows formula (37) and hence uses D^(−g).

**Check.** Before genus normalization, same-component sewing in label i
multiplies the pairing by D·d_i⁻¹. The sphere dual-pair state has pairing
D⁻¹d_i, while its sewn torus basis state has pairing 1. Thus D^(−g),
not the source's inconsistent D^(−4g), cancels one factor D per created
handle. For the semion D=√2; D^(−4g) would leave 2^(−3/2) per handle.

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
GeometricTopology §9.3.1's marked complex and its full relation list,
adding the weight correction for a move changing L. Prove all-genus
basic-data reconstruction: genus-zero spaces/actions, F moves and
punctured-torus S maps determine the functor and its natural sewing maps.
The proof uses connectedness and simple connectedness, not only the
connected pants graph. Prove the actual relation diagrams and descent.

*Needs:* §§0.0–0.2, 1.1–1.3; TauCetiRoadmap.GeometricTopology §§1.7.3, 9.3.1;
Mathlib fundamental groupoids, finite direct sums and natural isomorphisms.

Source: Andersen–Ueno Theorems 1.1–1.2; Bakalov–Kirillov Main Theorem 4.24,
Theorem 5.1 and Lemma 5.2.

### 5.2 Curve operators from creation, motion and annihilation

For an oriented simple curve γ and label i, create a dual-labeled pair
using the normalized two-point sphere, transport one point around γ with
its projective tangent data, and annihilate the pair by inverse sewing.
Normalize the annihilating form exactly as Andersen–Ueno do before
Definition 4.1:
α_i(Z(B)ζ₁(i*,i,0))=S_(0,i)/S_(0,0). Carry this scalar through the
annulus matrix C and the coefficients c_i below; “inverse sewing” does not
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

Source: Andersen–Ueno Definition 4.1 and the explicit composite preceding it.

### 5.3 Annulus invertibility and Dehn-twist reconstruction

Construct the source annulus matrix C from the curve operators on its
factorization sectors and prove C invertible using the source's local
sewing argument. Obtain universal coefficients c_i from the annulus twist
and C⁻¹, and prove V(T_γ)=Σ_i c_i Z(γ,i) on every surface with the stated
framing and lift. Prove that C and all c_i are determined by genus-zero
data; include curve orientation, vacuum and boundary-twist comparisons.
The coefficients are not postulated from a preselected numerical S matrix.

*Needs:* §§1.3, 5.2; TauCetiRoadmap.GeometricTopology §1.7.2;
Mathlib finite matrices and linear equivalences.

Source: Andersen–Ueno Propositions 5.1–5.2.

### 5.4 Punctured-torus S maps and the ordered coordinate formula

On every punctured-torus sector construct the actual extended mapping-
class lifts S,T,T′ and prove S=T⁻¹(T′)⁻¹T⁻¹ with T′=STS⁻¹ in the source's
convention. Recover each S(λ) from §5.3's twists and sewing. Prove the
ordered F/R coordinate expression of Andersen–Ueno Theorem 3.1. Write t_i for
its source Dehn-twist scalar, which the source calls d_i: it is not the
categorical dimension d_i of Conventions. With all multiplicity spaces
and bases as in the source, prove

    S(λ)_(μ,a)^(ν,b)=Σ_(κ,m,r) t_κ⁻¹ t_μ S_(κ*,0)
      F̃_(μ*,ν)[[κ,μ*],[ν*,λ]]_(r,a)^(b,m) R_(m,r).

Define F̃ as the source ordered composite (BR²⊗id) F (id⊗BR), with each
intermediate label space explicit. Derive S_(κ*,0) from the already
reconstructed S, rather than using the formula circularly. Compare t_i
with the categorical twist through the actual surface/ribbon adapter.
Retain the central extension and boundary twist: in the boundary-based
marking groupoid S⁴=T_boundary⁻¹, not the closed-torus relation S⁴=1;
compare its lifts and integer corrections in the weighted point model.

*Needs:* §§1.3, 5.2–5.3; TauCetiRoadmap.GeometricTopology §9.3.1;
Mathlib finite sums, matrix entries and equality of linear maps.

Source: Andersen–Ueno Theorems 3.1 and 6.1;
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
one-holed torus test the boundary-twist relation, and verify the rebuilt S
agrees with the categorical normalized S in the chosen convention.
Use the braided pointed category of the metric group (ℤ/2,q), q(s)=i,
constructed in ConcreteFusionCategories §§2.1–2.2. From its supplied
dimensions (1,1), twist (1,i) and S matrix [[1,1],[1,−1]], compute D,
Δ± and κ here. Do not reconstruct its abelian cocycle, pentagon, hexagon
or ribbon structure in this roadmap. These checks use the supplied actual
category and maps, not arbitrary matrices that happen to satisfy a modular relation.

*Needs:* §§2.5, 3.3–3.4, 4.3, 5.4–5.5;
TauCetiRoadmap.BraidedFusionAndModularData §2.2;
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
the native symplectic tangent-image predicates belong to Tau Ceti and are
catalogued by CotangentLagrangian §2.3.

ReshetikhinTuraevSurgeryInvariants retains closed-link Kirby calculus and
the weight-zero invariant. TuraevViroCentreComparison retains its specific
TV/centre equivalence and GradedCentresAndHQFTComparison its graded HQFT
comparison. This roadmap provides a general comparison interface without
restating those equivalences. Numerical modular-data classification,
nonsemisimple invariants, extended higher-categorical TQFTs, conformal-block
construction from VOAs and existence of a fundamental symplectic character
for every modular category are outside scope. The last is a source question,
not an admitted theorem.

## Exact supplier contracts

### From GeometricTopology

Use §1.7.3 for actual marked/rayed surfaces, capped homology and
topological sewing, and §9.3.1 for the full Lego–Teichmüller marking
complex. Use §1.1 for collars and §9.1 for handlebodies. The existing boundary-pointwise Mod(F)
and connected pants graph are not aliases for the new groupoid and its
simply-connected marked complex.

### From linear symplectic suppliers

Use WrappedFukayaCategoriesDictionary §9.4 for the actual inertia form,
signature, alternating and four-term laws. Use CotangentLagrangian §2.3
and Tau Ceti's native declarations for symplectic orthogonals, Lagrangian
subspaces and transport. Section 0.0 owns only the comparison, rational
extension, normalized group cocycle and weighted-cobordism specialization.

### From PivotalSpherical and BraidedFusionAndModularData

Use PivotalSpherical §§2.1, 3.1–3.4, 8.2–8.3, 10.1 for scalar traces,
perfect split pairings and ribbon/pivotal structures. Use
BraidedFusionAndModularData §§1.1, 2.1–2.2, 3.3 for categorical modularity,
nonzero dimensions, Verlinde and Gauss identities at the stated field
generality. The general-ring split projective input is explicit data of
this roadmap, not inferred from a characteristic-zero field theorem. Use
ConcreteFusionCategories §§2.1–2.2 for the semion's pointed braided
category, ribbon twist and S matrix; only its anomaly computation is owned here.

### From DiagrammaticCoherence and ReshetikhinTuraevSurgeryInvariants

Use DiagrammaticCoherence §§7.1, 8.1–8.2 for actual ribbon diagrams,
evaluation, closure and mirror/dual comparisons. Use the RT surgery
roadmap §§0.1–0.2, 1.1, 2.1 for finite Kirby colors, sliding, the geometric
surgery bridge and the relative weight-zero link invariant. Coupon graphs
and boundary-handlebody relative surgery are constructed here.

### From TuraevViroCentreComparison

Section 3.5 compares §3.4's general descended functor with the supplied
anomaly-free centre functor of §0.2. The supplier consumes §§3.1–3.4;
none of those sections depends on this comparison or on the centre supplier.

### From Mathlib and Tau Ceti

Reuse finite direct sums, ModuleCat, finite projective modules, categorical
Hom spaces, units, quadratic forms and their sigPos/sigNeg, fundamental
groupoids, smooth manifolds and actual homology. GeometricTopology §1.1
supplies smooth collars. For Maslov signatures
use the pinned Mathlib quadratic-form API rather than redefining inertia.
The low-degree groupCohomology.IsCocycle₂ convention supplies comparison
of the resulting central extension with cohomology, not a new assigned
cocycle substituted for the geometric Maslov form.

## References

- Andersen and Ueno, [Modular functors are determined by their genus zero
  data](https://arxiv.org/abs/math/0611087v1), §2 Definitions 2.3–2.11,
  Theorems 1.1–1.2, Lemma 3.1, Theorem 3.1, Definition 4.1,
  Propositions 5.1–5.2 and Theorem 6.1. This axiom system is not asserted
  equivalent to every convention called a modular functor.
- Andersen and Petersen, [Construction of modular functors from modular
  tensor categories](https://arxiv.org/abs/1602.04907v2), Definitions
  1.0.1–1.0.2, 4.1.1, 5.1.1, 9.0.1, 11.0.2, 12.0.1 and 14.0.2;
  Lemmas 5.1.1–5.1.2; Theorems 5.3.1, 9.0.1, 11.2.1, 13.0.1,
  15.0.1, 15.1.1 and 16.0.2; §§7.2–7.3. The construction review cites Turaev's
  extended TQFT; the boundary and anomaly maps remain explicit construction
  targets here. Scalar extensions used in its root arguments remain hypotheses.
- Bakalov and Kirillov, [On the Lego–Teichmüller game](https://arxiv.org/abs/math/9809057v1),
  Definitions 2.1, 2.5 and 3.3, Proposition 3.4, §§4.1, 4.7, 4.19 and
  4.22, relations (4.14)–(4.16), Example 4.23, Main Theorems 4.9 and
  4.24, Theorem 5.1 and Lemma 5.2.
  Figures are replaced by typed move descriptions and verification of their
  endpoints, not taken as a proof of a relation.
- Gilmer and Masbaum, [Maslov index, Lagrangians, Mapping Class Groups and
  TQFT](https://arxiv.org/abs/0912.4706v3), §2 equation (1), Lemmas 2.1–2.2,
  §3 equation (2) and §8 equation (15).
  Its SO(3)-specific applications are not used as general MTC theorems.
- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS 2015,
  §8.27.9, for the tensor-category/TQFT survey motivation. This locator is
  not an exact numbered-node completeness or proof claim.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
