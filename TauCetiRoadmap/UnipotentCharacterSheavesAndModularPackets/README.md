# Roadmap: unipotent character sheaves and modular packets

**Summary.** Minimal idempotents in equivariant convolution categories of
unipotent groups produce modular fusion categories. This roadmap constructs
the geometric categories and their convolution, closed idempotents and Hecke
subcategories, admissible pairs and geometric induction, and the shifted
perverse packets with their actual braiding, ribbon twist and duals. It proves
the packet theorem and its Gauss-sum consequence, the application described
in EGNO §8.27.12. A perverse packet is not itself the convolution category:
the unique shift that puts the idempotent in degree zero is indispensable.

EnhancedDerivedSheaves and EtaleCohomologyFoundations supply derived
constructible sheaves and the six operations. EtaleDualityAndPerverseSheaves
supplies the perverse calculus; TensorGroupActionsAndEquivariantization
supplies the finite component-action machinery. The build starts with
convolution and Hecke units, constructs admissible pairs and induction,
proves the Heisenberg and general packet theorems, then computes duality
and Gauss sums.

## Conventions

Let k be algebraically closed of characteristic p>0 and let ℓ be a different
prime. Coefficients are Q̄ℓ, realized through finite extensions of Qℓ and the
constructible adic systems of EtaleCohomologyFoundations. The geometric field
k and the coefficient field are different fields. Groups are unipotent,
possibly disconnected. Ordinary algebraic groups mean smooth group schemes
of finite type; perfect quasi-algebraic groups mean their perfections, with
group laws and morphisms retained. Transport étale constructions through
perfection, and retain the intrinsic dualizing complexes. Do not assign a
canonical trivialization to the dualizing complex of an arbitrary perfect
group.

Write D(X)=Dᵇ_c(X,Q̄ℓ), and D_G(X) for its equivariant category under the
specified G-action. Complexes use cohomological shifts: A[1] has degree −1
when A is a sheaf. Convolution is M*N=μ!(M⊠N), where μ is multiplication,
and its unit is the delta sheaf at 1. It is not μ*. Ordinary tensor products
of coefficient complexes are denoted ⊗, separately from convolution.
All isomorphisms, equivalences and adjunctions below are actual maps and
functors, with their coherence; equality of dimensions does not supply them.

Use Mathlib's categories, linearity, full subcategories, monoidal structures,
braidings, natural isomorphisms, adjunctions and shifts. EnhancedDerivedSheaves
and EtaleCohomologyFoundations own derived sheaves and six operations;
EtaleDualityAndPerverseSheaves owns the perverse calculus. This roadmap adds
the algebraic-action descent comparison and its convolution-specific
constructions, not a second general theory of derived sheaves. Generic finite
tensor, ribbon, modular and finite-group equivariantization interfaces retain
their suppliers' ownership. None of their existing fusion hypotheses proves
that the geometric packet is fusion: that is a theorem here.

## Layer 0: geometric convolution and closed idempotents

### 0.1 Equivariant complexes, convolution and the canonical twist

Use SchemeAndStackFoundations §0.24's native perfect schemes and
perfection functor to construct the group-object and ordinary-model
comparisons for perfect quasi-algebraic groups, with model-independent
pullback, compact-support pushforward, shifts, Tate
twists and dualizing complexes. Specify conjugation and translation actions
as group actions on schemes, not just actions on k-points. For an action
α:G×X→X, an equivariant object has M∈D(X) and φ:α*M≅pr₂*M with the action
cocycle on G×G×X, including its unit compatibility. A morphism
ν:(M,φ)→(N,ψ) satisfies

ψ ∘ α*ν = pr₂*ν ∘ φ.

This is the type-correct square; the printed morphism equation in [BD]
Definition 1.3 reverses φ and ψ. Build the category with those actual
objects and maps. Compare it with homotopy-coherent quotient-stack descent
on [G\X] when G⁰ is unipotent ([BD] Proposition C.1), using
SchemeAndStackFoundations §1.21's action quotient, its scheme atlas and
the enhanced sheaf category on its Čech nerve. This comparison is a theorem
in this domain, not the
general assertion that fixed objects in a homotopy category equal derived
equivariant sheaves. Prove full faithfulness of the forgetful functor for
connected unipotent G; do not assert it for disconnected G.

Construct μ!(M⊠N), the associator, delta unit and unitors from the supplied
base change, projection and Künneth maps, and prove their coherence. On
D_G(G), construct the braiding from equivariance using
ξ(g,h)=(g,g⁻¹hg) and τ(g,h)=(h,g), with μξ=μτ. Construct the canonical twist
by restricting equivariance along the diagonal. Prove its balancing identity
and compatibility with Verdier duality composed with inversion. The ambient
category has the Grothendieck–Verdier duality D_G⁻=D_G∘inv*, with its Hom
representability and biduality; ambient rigidity is not an assumption or a
conclusion of this section. Supply the natural maps needed for restrictions
to Hecke categories.

*Needs:* EnhancedDerivedSheaves §§0.1–0.4 and E1.3–E1.4;
EtaleCohomologyFoundations §§F.0.4, F.2.4, F.2.7, F.4.5, F.5–F.6;
EtaleDualityAndPerverseSheaves §§2.1, 2.7–2.8;
GroupSchemesOverABase §§4.1, 4.5–4.6;
SchemeAndStackFoundations §§0.24, 1.21;
SheafTheoreticSmithTheory §7.3; Mathlib monoidal, braided and shift APIs.

Sources: [BD] Definitions 1.3, 1.6–1.7, Remark 1.4, Appendix A §§A.1–A.5,
Lemma A.10, Example A.11 and Remarks A.12,
Definitions A.43/A.45, Proposition A.46 and Appendix C.

### 0.2 Closed idempotents and Hecke units

For a monoidal category define a weak idempotent by e⊗e≅e. An idempotent
arrow is π:1→e for which both π⊗idₑ and idₑ⊗π are isomorphisms; a closed
idempotent is an object admitting such an arrow. Keep the two conditions,
and prove that the resulting maps e→e⊗e agree after the native unitors.
Construct its idempotent unital algebra and compare the two descriptions.

Build the full Hecke subcategory eCe with objects e⊗X⊗e≅X. Prove its
description as eC∩Ce, the criterion that tensoring π with id_X is invertible,
and retract closure. For closed e construct the actual unit object e and its
unitors and triangle identity. For braided C identify eC=Ce=eCe. A weak
idempotent alone does not supply these unitors. With zero objects and zero
preserving tensor, define minimality against every weak, respectively closed,
idempotent e′ by e≠0 and e⊗e′ either zero or isomorphic to e. Do not equate
these notions in an arbitrary monoidal category.

In D_G(G) retain the original equivariant Hom spaces in the full Hecke
subcategory. Restrict the braiding and twist of 0.1, with the unit changed
from the delta sheaf to e. Supply the restricted Grothendieck–Verdier duality
and its representing isomorphisms; rigidity remains a later target.

*Needs:* §0.1; Mathlib full-subcategory, monoidal, zero-object, retract and
reflective-adjunction APIs (`CategoryTheory.Reflective`).

Sources: [BD] Definitions 1.11 and 2.8, Lemma 2.10, Proposition 2.12,
Lemmas 2.14–2.15, Corollary 2.16, Definition 2.17, Lemma 2.18,
Remark 2.19, Proposition 2.36, Corollary 2.40 and Appendix A §A.6.

## Layer 1: admissible pairs and geometric induction

### 1.1 Multiplicative local systems and admissibility

For a connected perfect unipotent H construct rank-one multiplicative local
systems and their families on H×S, with unit normalization and associative
multiplication. Prove independence of multiplication structure up to canonical
isomorphism, and construct the Serre dual H* with its universal family:
morphisms S→H* correspond naturally to isomorphism classes of these families.
H* is commutative but may be disconnected when H is noncommutative. For
commutative connected H prove biduality, exactness and preservation of
dimension. Use the universal family to construct commutator-induced morphisms
and their kernels, not a vector-space dual in place of Serre duality.

An admissible pair (H,L) for G consists of a connected closed subgroup H and
a multiplicative local system L. Construct its normalizer G′, which preserves
the isomorphism class of L, and verify all three conditions: G′⁰/H is
commutative; the induced morphism G′⁰/H→(G′⁰/H)* is an isogeny; and for
g∉G′(k), L and its conjugate have nonisomorphic restrictions to
(H∩Hᵍ)⁰. Use Hᵍ=g⁻¹Hg and specify the conjugation transport of L. The
connected intersection in the third condition cannot be replaced by the
whole intersection without proof.

Reuse FourierDeligneTransform §§1.1–1.2's kernel-transform and composition
interfaces for the universal local system E on H×H*, with source H* and
target H. Retain the intrinsic normalization
F′(M)=K_H⊗pr_H!(E⊗pr_{H*}^*M) of [BD] (3.2), and construct its
semigroupal comparison as in [BD] §3.5. For a perfect vector group, transport
FourierDeligneTransform §2.5's Artin–Schreier pairing kernel and §§3.2,
3.4, 3.6's transform, inversion and convolution comparison through
perfection and the coefficient realization; match its rank shift to this
dualizing-complex normalization. Do not rebuild those vector-group results.
The additional targets here are Serre duals that need not be vector groups,
noncommutative H, and the image subcategory e₀D(H) of [BD] Theorem 3.16(b),
with its monoidal equivalence from D(H*), not an equivalence on all of D(H).
Construct its quasi-inverse on e₀D(H); for general commutative Serre duals
prove the inversion and convolution comparisons by biduality and kernel
composition, using the supplied comparisons in the vector-group case.
Prove the closed idempotent and detection consequences needed in the reduction of 2.2. Build
the relevant quotient schemes and stabilizers through native group-scheme
interfaces, transporting them to perfect models.

*Needs:* §§0.1–0.2; GroupSchemesOverABase §§4.1, 4.5–4.6;
EtaleCohomologyFoundations §§F.0.2–F.0.4, F.4.5, F.5–F.6;
FourierDeligneTransform §§1.1–1.2, 2.5, 3.2, 3.4, 3.6–3.7.

Sources: [BD] Definitions 1.28/1.30, Proposition 3.3, Remarks 3.2/3.6,
§§3.2, 3.4–3.5, Proposition 3.15 and Theorem 3.16.
The noncommutative Serre-dual proof is [Bo10] §A.18, Proposition A.30,
in the explicitly linked arXiv v3 (whose §A.12 concerns biextensions).

### 1.2 Averaging, unshifted induction and geometric Mackey

For a closed subgroup G′⊂G acting on X, construct the equivalence
D_G((G/G′)×X)≃D_G′(X). Define Av by pr₂_* under its inverse, and av by pr₂!.
For d=dim(G/G′), Av is right adjoint to restriction of equivariance;
av[2d](d) is left adjoint. Construct the canonical av→Av. For the closed
inclusion i:G′→G set ind_G′^G=av∘i_* and Ind_G′^G=Av∘i_*.
These names denote the unshifted functors. State their adjunctions with
restriction using i! and i* respectively, with the [2d](d) normalization
on the appropriate restriction for the left adjunction, not silently on ind.

For a closed idempotent e in D_G′(G′), define the geometric Mackey condition
by bar(e)*δ_x*bar(e)=0 for every x∉G′(k), where bar(e) is extension by zero.
Prove it for the Heisenberg idempotent of an admissible pair. Under minimal
closedness and Mackey prove that f=ind(e) is minimal closed and that ind
restricts to a monoidal equivalence of the two Hecke categories, compatible
with their braidings and canonical twists. Construct the inverse and tensor
comparison, and prove that ind→Ind is invertible on this Hecke category.
Do not assert monoidality or invertibility on arbitrary complexes.

Prove the shifted perversity statement: if M is perverse in the source Hecke
category, ind(M)[d] is perverse. In the packet applications prove
n_f=nₑ−d and d_f=dₑ+d. This shift transport is used by 2.2, not an assumption
that a perverse category is already closed under convolution.

*Needs:* §§0.1–0.2 and 1.1; EtaleCohomologyFoundations §§F.2.4, F.2.7,
F.4.5, F.5–F.6; EtaleDualityAndPerverseSheaves §§2.7–2.8.

Sources: [BD] Lemma 1.35, Definitions 1.36, 1.38 and 1.51,
Theorem 1.52 and §§5–6. For the weak-idempotent and Hecke-equivalence
steps quoted in [BD] Lemmas 5.1–5.2, use the proofs in [Bo10]
Proposition 5.11, Theorem 5.12 and Corollary 5.13, retaining the geometric
Mackey hypothesis and the identity-functor hypotheses of Theorem 5.12(b)–(c).
The minimal-closed induction, twist compatibility and perversity statements
remain the stronger [BD] Theorem 1.52 targets.

## Layer 2: the packet theorem

### 2.1 Heisenberg packets, their metric kernel and component action

For an admissible pair and its normalizer G′, construct
e′_L=extension by zero of L⊗K_H on G′, with its actual equivariance and
idempotent arrow. Prove closedness and minimal weakness. On the connected
normalizer G′⁰ put A=G′⁰/H and K=ker(φ_L:A→A*). Construct the finite
metric p-group (K,q) from the commutator biextension and its diagonal
trivialization. Relate q to the actual sheaf twist, retaining its coefficient
character when passing from additive Q_p/Z_p values to Q̄ℓ×. Prove
nondegeneracy and the pointed ribbon equivalence of the connected shifted
packet with the category attached to (K,q).

For Γ=π₀(G′), construct the Γ-graded category of shifted G′⁰-equivariant
complexes on G′, its coherent Γ-action and crossed braiding. Choice of coset
representatives includes its comparison maps and does not turn it into a
strict action by decree. Construct the equivariantization comparison with
the G′-equivariant shifted packet. Prove semisimplicity with finitely many
simples, closure under convolution, unit e′_L, rigidity and nondegeneracy.
These are geometric theorems, not inputs supplied by the generic
equivariantization API. Give the quasi-equivariant orbit description,
finite closed-orbit support, stabilizer local-system description and
convolution estimates used in [De] §§3–6 to prove them. The shift here is
dim H, so n_e′=dim H.

Provide the canonical equivalence from the bounded derived category of the
unshifted perverse packet to its Hecke category. The connected metric model
is only the neutral component of the crossed category, not a claim that the
whole disconnected packet is pointed. To deduce modularity use the faithful
grading and neutral nondegeneracy, with the marked component action.

*Needs:* §§0.1–0.2 and 1.1; TensorGroupActionsAndEquivariantization §§1.1,
3.1–3.2; ConcreteFusionCategories §§2.1–2.2;
BraidedFusionAndModularData §§0.1–0.2, 1.2;
EtaleDualityAndPerverseSheaves §§2.7–2.8, 2.10.

Sources: [BD] Lemma 1.32, Theorem 1.33 and §7.10;
[Bo10] §§8.1–8.4 and Proposition 8.1(a)–(b) for the actual Heisenberg
idempotent arrow, its closedness and minimal weakness;
[De] Theorems 1.1–1.5, Lemma 1.4, §§3–7;
[Da] §§2.1–2.3 and Appendix B.

### 2.2 Exhaustion by admissible pairs and shifted modular packets

Prove that every minimal closed idempotent f in D_G(G) is induced from
e′_L for an admissible pair, and that these induced objects are minimal
closed. The pair need not be unique. Prove that every minimal weak
idempotent is closed, and that every nonzero N∈D(G) is detected by some
minimal closed f with f*N≠0. Supply the central-subgroup reductions,
Fourier idempotents and minimality induction of [BD] §4 and Proposition
7.14; the Heisenberg theorem alone does not establish exhaustion.

Define M_f^perv as the full subcategory of perverse complexes in fD_G(G),
using the underlying complex on G. Prove it is semisimple abelian with
finitely many simple isomorphism classes. Prove the existence and uniqueness
of an integer n_f with f[−n_f] perverse, and 0≤n_f≤dim G. Put
M_f=M_f^perv[n_f]. Prove that this shifted category is closed under *, has
unit f, is rigid fusion, and inherits the actual ribbon structure and
nondegenerate braiding from 0.1. Supply the evaluations and coevaluations
and their triangle identities; a weak Hom duality alone is insufficient.
Prove the induced perverse t-structure on the Hecke category and the
canonical equivalence Dᵇ(M_f^perv)≃fD_G(G).

Define character sheaves as indecomposable objects in these perverse
packets, with isomorphism classes as packet elements. Prove packets are
nonempty and mutually disjoint, and f[−n_f] is a character sheaf. Transport
all of these assertions through 1.2's actual induction equivalence and
perversity comparison. For the chosen admissible pair compute
n_f=dim H−dim(G/G′), hence dim H≥dim(G/G′).

*Needs:* §§0.1–0.2, 1.1–1.2 and 2.1;
EtaleDualityAndPerverseSheaves §§2.1, 2.10;
FiniteTensorAndExactModuleCategories §§0.1–0.2;
PivotalSpherical Layer 10; BraidedFusionAndModularData §§0.1, 1.2.

Sources: [BD] Theorem 1.15, Remarks 1.16, Theorems 1.41/1.49,
Corollary 1.42, §4 and Proposition 7.14.

## Layer 3: duality, functional dimension and Gauss sums

### 3.1 The duality line and the signed p-power Gauss sum

For a minimal closed e retain the one-dimensional coefficient space Lₑ in
the canonical comparison

D_G⁻e ≅ e[−2nₑ](−nₑ)⊗Lₑ.

For an idempotent arrow identify the Hecke rigid dual with
M↦(D_G⁻M)[2nₑ](nₑ)⊗Lₑ⁻¹, with naturality and the actual evaluation
maps. Do not discard the line by asserting a canonical trivialization.
For ordinary algebraic groups and a chosen admissible pair construct the
choice-dependent trivialization in [BD] Proposition 1.46; no independence
claim is part of the target.

Define dₑ=(dim G−nₑ)/2 in the rational numbers and prove the bounds
0≤dₑ≤dim G/2 and its induction law. Prove that the unnormalized Gauss sum
τ⁺(Mₑ)=∑_X θ_X dim(X)² equals εpᵐ for some integer m≥0, with
ε=1 when dₑ is integral and ε=−1 otherwise. Use the canonical ribbon
dimensions, not an unspecified choice of pivotal structure or FP dimensions.
The exponent m is not identified with dₑ. Construct the metric group's
quadratic form and prove [Da] Theorem 1's parity and Witt-class theorem:
the anisotropic subquotient I^⊥/I for a maximal isotropic subgroup I is
trivial in even image dimension and is the anisotropic norm form on F_(p²)
in odd image dimension. Supply its Gauss-sum
calculation, including p=2. In the disconnected Heisenberg case identify
the support-on-H subcategory with Rep(Γ), with its trivial twist, identify
the neutral de-equivariantization, and prove
τ⁺(M)=|Γ|τ⁺(M₁). Then transport the result through 1.2.

*Needs:* §§0.1–0.2, 1.1–1.2 and 2.1–2.2;
BraidedFusionAndModularData §§3.1, 3.3;
ConcreteFusionCategories §§2.1–2.2;
TensorGroupActionsAndEquivariantization §3.2;
EtaleCohomologyFoundations §§F.2.7, F.4.5, F.5–F.6;
FourierDeligneTransform §2.5.

**Checks.**

- For ordinary G=H=G_a and a multiplicative Artin–Schreier line L supplied by
  FourierDeligneTransform §2.5,
  e=L⊗K_G=L[2](1), e[−1] is perverse, nₑ=1 and dₑ=0. The shifted
  packet is Vec and its Gauss sum is 1. Compact-support fibre integration
  gives L*L=L[−2](−1); replacing e by the unshifted perverse L[1] loses
  convolution closure. This computation uses the ordinary smooth group,
  not a canonical dualizing trivialization on arbitrary perfections.
- For G the constant group C₃ over characteristic 3 and ℓ≠3, the delta
  unit is minimal closed, nₑ=dₑ=0 and the packet is Z(Vec_(C₃)). It has
  nine dimension-one simples indexed by (a,b)∈C₃² with twists ζ^(ab).
  Their Gauss sum is 3, so m=1 while dₑ=0. Construct the group-sheaf/graded
  vector-space and centre equivalences to justify this example.
- A fake Heisenberg group has packets with dₑ=1/2; reproduce the geometric
  example cited in [BD] Remark 1.23, its admissible pair and negative Gauss
  sign. The finite norm-form calculation alone does not construct the group.
- The anisotropic norm form on F₉ takes values 0, 1, 2 with multiplicities
  1, 4, 4, so τ=1+4ζ+4ζ²=−3. On F₄ its values 0, 1 have multiplicities
  1, 3, giving τ=1−3=−2. These are the odd-dimensional sign −p of
  [Da] Theorem 1 and Proposition 5, including p=2; they are finite
  norm-form checks, not a construction of the fake Heisenberg group.

Sources: [BD] Proposition 1.19, Remarks 1.20/1.23/1.47,
Definition 1.21, Theorem 1.24, Proposition 1.46 and §§7.10–7.13;
[Da] Theorem 1, §2.4, §§4–6 and Appendix B.

## Scope and ownership

The seven sections specify native carriers and source-located comparison
maps in dependency order. The final result concerns the geometrically
constructed shifted packets. It is not a realization theorem for every modular fusion
category. Finite-field Frobenius structures, irreducible characters of G(F_q),
reductive-group character sheaves, arithmetic descent, higher-genus TQFTs
and classification of all packets across all groups are outside this charter.
Their motivation does not authorize adding unspecified final-layer targets.

[Suggested.lean](Suggested.lean) gives the generic idempotent-arrow interface
already expressible on native monoidal categories. The geometric equivariant
categories, Serre duals, induction functors, perverse packet carriers and
metric comparison functors are the named construction targets above. This
interface is `TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets`:
`ClosedIdempotentArrow` retains both tensor-invertibility conditions;
`expansion_eq` states [BD] Lemma 2.10; `comultiplication` is the specified
native isomorphism, and `comultiplication_hom` records its underlying map
as a definitional sanity check. The packet, exhaustion and Gauss-sum
statements require the geometric D_G(G) carrier with convolution, which is
a construction target and has no interface at the pinned libraries.

## Exact supplier contracts

### From EnhancedDerivedSheaves and EtaleCohomologyFoundations

Use EnhancedDerivedSheaves §§0.1–0.4, E1.3–E1.4 for the derived
enhancement, tensor–Hom and coherent descent. Use
EtaleCohomologyFoundations §F.0.4 for étale invariance under perfection,
§§F.2.4/F.2.7 for compact-support base change and projection/Künneth,
§F.4.5 for Q̄ℓ realization through finite coefficient extensions, and
§§F.5–F.6 for exceptional pullback, intrinsic dualizing complexes and
smooth purity. The quotient-stack/action comparison and convolution
coherence in 0.1 are constructions here on these carriers.

### From GroupSchemesOverABase and SheafTheoreticSmithTheory

GroupSchemesOverABase §§4.1, 4.5–4.6 supplies quotients, reduced smooth
groups and components; 0.1 here constructs their perfect models and
transports the group operations. SheafTheoreticSmithTheory §7.3 supplies
the coherent equivariant-object and intertwiner interfaces; its caution
about fixed objects in a homotopy category is retained. It does not supply
the unipotent algebraic-action comparison of [BD] Proposition C.1.

SchemeAndStackFoundations §0.24 supplies native perfect schemes and the
perfection functor, and §1.21 supplies the action quotient stack and its
atlas. Do not duplicate these carriers in order to construct the derived
action-descent comparison.

### From FourierDeligneTransform

Sections 1.1–1.2 supply kernel transforms and composition, §2.5 the
multiplicative Artin–Schreier sheaf, §3.2 the vector-bundle transform,
§3.4 inversion, §3.6 the convolution comparison with its rank shift,
and §3.7 coefficient realization. Section 1.1 here specializes the kernel
interface to the universal local system on H×H*, matches the intrinsic
K_H normalization, and constructs the Serre-dual/noncommutative image
comparison. Section 3.1 reuses the Artin–Schreier line in its G_a check.
No additional vector-group Fourier-transform theorem belongs here.

### From EtaleDualityAndPerverseSheaves

Sections 2.1, 2.7–2.8 and 2.10 supply the native heart, smooth-pullback
normalization, exact external products and finite length/simple perverse
objects with their rational coefficient extensions. Packet semisimplicity,
convolution closure and the canonical derived equivalence are proved here,
not consequences of the general finite-length statement alone.

### From the tensor-category roadmaps

FiniteTensorAndExactModuleCategories §0.1 supplies finite linear abelian
categories and finite algebra models, and §0.2 supplies rigid tensor
adjunctions, tensor exactness and contravariant duality. These are the
interfaces used in 2.2; its §§1.1–1.2 concern module categories and are
not the tensor-category supplier for this packet theorem.
TensorGroupActionsAndEquivariantization §§1.1, 3.1–3.2 supplies
coherent finite actions, crossed braiding and the nondegeneracy comparison.
ConcreteFusionCategories §§2.1–2.2 supplies pointed/pre-metric categories
and their canonical dimension-one ribbon structure.
BraidedFusionAndModularData §§0.1–0.2, 1.2 and 3.1/3.3 supplies
centralizers, modularity and unnormalized Gauss sums; PivotalSpherical
Layer 10 supplies ribbon interfaces. This roadmap constructs the actual
geometric comparisons, including the component-action neutral packet and
its metric kernel. The finite C₃ fixture uses its own specified
group-sheaf/graded-vector-space/centre equivalence in 3.1.

## References

- [BD] M. Boyarchenko and V. Drinfeld, *Character sheaves on unipotent groups
  in positive characteristic: foundations*, arXiv:0810.0794v3 (7 January 2013),
  [HTML](https://arxiv.org/html/0810.0794v3). Primary specification; locators
  are supplied in each section. The morphism-square correction is stated in
  0.1. Its Theorem 1.15 fixes the packet shift convention.
- [Bo10] M. Boyarchenko, *Characters of unipotent groups over finite fields*,
  Selecta Math. 16 (2010), no. 4, 857–933;
  [arXiv:0712.2614v3](https://arxiv.org/html/0712.2614v3).
  Locators here refer to that explicitly fixed arXiv version:
  Proposition 5.11, Theorem 5.12, Corollary 5.13, §§8.1–8.4 and
  Proposition 8.1(a)–(b), and §A.18, Proposition A.30. In this fixed version
  noncommutative Serre duality is §A.18; §A.12 concerns biextensions.
- [De] T. Deshpande, *Heisenberg idempotents on unipotent groups*,
  arXiv:0907.3344v2, [HTML](https://arxiv.org/html/0907.3344v2),
  Theorems 1.1–1.5 and §§2–7. This supplies the Heisenberg proof route.
- [Da] S. Datta, *Metric groups attached to skew-symmetric biextensions*,
  arXiv:0809.5082v2, [HTML](https://arxiv.org/html/0809.5082v2),
  Theorem 1, §2.4 and §§4–6. Its introductory displayed packet shift is
  inconsistent with e[−nₑ] perverse; use [BD] and [De]'s positive packet
  shift. The exponent bound is m≥0 as in [BD], including the Vec example.
- [DGNO] V. Drinfeld, S. Gelaki, D. Nikshych and V. Ostrik, *On braided
  fusion categories I*, arXiv:0906.0620v3, §4.4 (Proposition 4.56),
  §6.2 and Theorem 6.16 (p. 68), Proposition A.3 (p. 72).
  [PDF](https://arxiv.org/pdf/0906.0620v3). Consumed through
  the generic supplier contracts above; the geometric comparisons are new.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik,
  *Tensor Categories*, AMS 2015, §8.27.12.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
